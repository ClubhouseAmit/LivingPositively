import { randomUUID } from "node:crypto";
import { getAuth, type Auth } from "firebase-admin/auth";
import {
  FieldValue, getFirestore, GrpcStatus, Timestamp, type Firestore,
  type QueryDocumentSnapshot,
} from "firebase-admin/firestore";
import { onDocumentCreated } from "firebase-functions/firestore";
import * as logger from "firebase-functions/logger";
import { onSchedule } from "firebase-functions/scheduler";
import { deletionRef, digest, retentionMillis } from "./account_deletion.js";
import { failureKind } from "./deletion_diagnostics.js";
import { hasActiveDeliveryPermit, notificationMutationStatePath } from "./notification_mutation.js";

type Identity = Pick<Auth, "getUser" | "updateUser" | "deleteUser">;
const minute = 60_000;
const attentionThreshold = 5;

class DeletionIssue extends Error {
  constructor(readonly kind: string, readonly permanent = false) {
    super(kind);
  }
}

export function retryDisposition(error: unknown, attempts: number) {
  const permanent = error instanceof DeletionIssue && error.permanent;
  const kind = error instanceof DeletionIssue ? error.kind : failureKind(error);
  return {
    kind, attention: permanent || attempts >= attentionThreshold,
    delay: permanent ? null : Math.min(60, 2 ** (attempts - 1)) * minute,
  };
}

function inventory(db: Firestore, uid: string) {
  return {
    roots: [
      db.doc(`users/${uid}`),
      db.collection("devices").doc(uid),
      db.collection("notification_registration_locks").doc(uid),
      db.collection("notification_mutation_state").doc(uid),
    ],
    // Both legacy and encoded schedule IDs are opaque. Never delete by prefix.
    owned: [
      db.collection("scheduled_notifications").where("uid", "==", uid),
      db.collection("notification_deliveries").where("uid", "==", uid),
    ],
  };
}

async function purge(db: Firestore, uid: string) {
  const types = db.doc(notificationMutationStatePath(uid, "default")).parent;
  const permits = await types.where("deliveryPermitExpiresAtMillis", ">", Date.now()).get();
  if (permits.docs.some((doc) => hasActiveDeliveryPermit(doc.data()))) {
    throw new DeletionIssue("active_delivery_permit");
  }
  const { roots, owned } = inventory(db, uid);
  for (const records of owned) {
    // Re-read ownership under the same locks used to delete the page. A
    // colliding legacy ID can be replaced between the scan and a retry.
    while (await db.runTransaction(async (tx) => {
      const page = await tx.get(records.limit(200));
      for (const doc of page.docs) tx.delete(doc.ref);
      return page.size === 200;
    })) { /* continue until the final page */ }
  }
  for (const ref of roots) {
    // Firestore parent deletes leave subcollections behind, including orphan
    // mutation types and the retired users/{uid}/fcmTokens collection.
    if ((await ref.listCollections()).length) await db.recursiveDelete(ref);
    else await ref.delete();
  }
}

async function verifyAbsence(db: Firestore, uid: string) {
  const { roots, owned } = inventory(db, uid);
  const snapshots = await db.getAll(...roots);
  if (snapshots.some((snap) => snap.exists)) throw new DeletionIssue("owner_document_remains");
  for (const ref of roots) {
    if ((await ref.listCollections()).length) throw new DeletionIssue("nested_documents_remain");
  }
  for (const query of owned) {
    if (!(await query.limit(1).get()).empty) throw new DeletionIssue("reminders_remain");
  }
}

async function findUser(auth: Identity, uid: string) {
  try {
    return await auth.getUser(uid);
  } catch (error) {
    if ((error as { code?: string })?.code === "auth/user-not-found") return null;
    throw error;
  }
}

export async function disableAndCheckProvider(auth: Identity, uid: string, attestation: unknown) {
  let user = await findUser(auth, uid);
  // Even if the linked subject changed, the accepted account must stay closed.
  if (user && !user.disabled) user = await auth.updateUser(uid, { disabled: true });
  const apple = user?.providerData.find((provider) => provider.providerId === "apple.com");
  // A new Apple link is outside the original revocation report.
  if (apple && (!apple.uid || digest(apple.uid) !== attestation)) {
    throw new DeletionIssue("apple_subject_changed", true);
  }
  return user;
}

async function claim(db: Firestore, uid: string) {
  const ref = deletionRef(db, uid);
  const fallbackId = randomUUID();
  return db.runTransaction(async (tx) => {
    const job = await tx.get(ref);
    const due = job.get("nextAttemptAt");
    if (job.get("status") !== "pending" || !due || due.toMillis() > Date.now()) return null;
    const attempts = job.get("attempts") + 1;
    const jobId = job.get("jobId") ?? fallbackId;
    const phase = job.get("phase");
    // Outlast both 300-second handlers. Escalate repeated timeouts even
    // when the invocation dies without executing the failure handler.
    const timedOut = attempts > attentionThreshold && job.get("attentionRequired") !== true;
    tx.update(ref, {
      attempts, jobId, nextAttemptAt: Timestamp.fromMillis(Date.now() + 6 * minute),
      ...(timedOut ? { attentionRequired: true, attentionAt: Timestamp.now(), failureKind: "timeout" } : {}),
    });
    return {
      attempts, jobId, timedOut,
      phase: ["provider", "records", "identity"].includes(phase) ? phase : "invalid",
      apple: job.get("appleRevocationAttestation"),
    };
  });
}

export async function resumeDeletion(db: Firestore, auth: Identity, uid: string) {
  const ref = deletionRef(db, uid);
  const lease = await claim(db, uid);
  if (!lease) return;
  const { attempts, jobId } = lease;
  const started = Date.now();
  let phase = lease.phase;
  if (lease.timedOut) {
    logger.error("Account deletion requires attention", { jobId, phase, attempts, failureKind: "timeout" });
  }
  try {
    await disableAndCheckProvider(auth, uid, lease.apple);
    if (phase === "provider") {
      await ref.update({ phase: "records" });
      phase = "records";
    }
    if (phase === "records") {
      await purge(db, uid);
      await verifyAbsence(db, uid);
      await ref.update({ phase: "identity" });
      phase = "identity";
    }
    if (phase !== "identity") throw new DeletionIssue("invalid_phase", true);
    if (await disableAndCheckProvider(auth, uid, lease.apple)) await auth.deleteUser(uid);
    if (await findUser(auth, uid)) throw new DeletionIssue("identity_remains");
    try {
      await verifyAbsence(db, uid);
    } catch (error) {
      // Re-run the inventory if an old privileged writer raced finalization.
      await ref.update({ phase: "records" });
      phase = "records";
      throw error;
    }
    await ref.set({
      jobId, status: "complete", expiresAt: Timestamp.fromMillis(Date.now() + retentionMillis),
    });
    logger.info("Account deletion completed", { jobId, attempts, durationMs: Date.now() - started });
  } catch (error) {
    const { kind, attention, delay } = retryDisposition(error, attempts);
    const details = { jobId, phase, attempts, failureKind: kind, durationMs: Date.now() - started };
    if (attention) logger.error("Account deletion requires attention", details);
    else logger.warn("Account deletion retry scheduled", details);
    await db.runTransaction(async (tx) => {
      const job = await tx.get(ref);
      if (job.get("status") !== "pending" || job.get("attempts") !== attempts) return;
      tx.update(ref, {
        failureKind: kind,
        nextAttemptAt: delay == null ? FieldValue.delete() : Timestamp.fromMillis(Date.now() + delay),
        ...(attention ? {
          attentionRequired: true,
          attentionAt: job.get("attentionAt") ?? Timestamp.now(),
        } : {}),
      });
    });
  }
}

// A stale precondition affects only the renewed or concurrently deleted
// document. BulkWriter issues independent writes, unlike an atomic batch.
export async function expirePage(db: Firestore, docs: QueryDocumentSnapshot[]) {
  const writer = db.bulkWriter();
  const results = Promise.allSettled(docs.map((doc) =>
    writer.delete(doc.ref, { lastUpdateTime: doc.updateTime })));
  await writer.close();
  for (const result of await results) {
    if (result.status === "fulfilled") continue;
    const code = result.reason?.code;
    if (code !== GrpcStatus.NOT_FOUND && code !== GrpcStatus.FAILED_PRECONDITION) {
      logger.error("Deletion expiry write failed", { failureKind: failureKind(result.reason) });
    }
  }
}

async function expireReceipts(db: Firestore) {
  const query = db.collection("account_deletion_receipts")
    .where("expiresAt", "<=", Timestamp.now()).limit(400);
  let cursor: QueryDocumentSnapshot | undefined;
  for (let page = 0; page < 10; page++) {
    const snapshot = await (cursor ? query.startAfter(cursor) : query).get();
    if (snapshot.empty) break;
    await expirePage(db, snapshot.docs);
    if (snapshot.size < 400) break;
    cursor = snapshot.docs[snapshot.size - 1];
  }
}

async function expireJobs(db: Firestore) {
  const now = Timestamp.now();
  const capabilities = db.collection("account_deletion_receipts");
  const jobs = await db.collection("account_deletions")
    .where("expiresAt", "<=", now).limit(25).get();
  await Promise.all(jobs.docs.map(async (job) => {
    try {
      await db.runTransaction(async (tx) => {
        const current = await tx.get(job.ref);
        if (current.get("status") !== "complete" || current.get("expiresAt").toMillis() > now.toMillis()) return;
        const proofs = await tx.get(capabilities.where("uid", "==", job.id));
        for (const proof of proofs.docs) tx.delete(proof.ref);
        tx.delete(job.ref);
      });
    } catch (error) {
      logger.error("Deletion job expiry failed", { jobId: job.get("jobId"), failureKind: failureKind(error) });
    }
  }));
}

export async function expireDeletionRecords(db: Firestore) {
  const results = await Promise.allSettled([
    expireReceipts(db), expireJobs(db),
  ]);
  for (const result of results) {
    if (result.status === "rejected") {
      logger.error("Deletion expiry scan failed", { failureKind: failureKind(result.reason) });
    }
  }
}

export async function reconcileDueDeletions(db: Firestore, auth: Identity) {
  const deadline = Date.now() + 4 * minute;
  const due = await db.collection("account_deletions")
    .where("nextAttemptAt", "<=", Timestamp.now()).limit(20).get();
  const queue = due.docs.values();
  await Promise.all(Array.from({ length: 4 }, async () => {
    while (Date.now() < deadline) {
      const job = queue.next().value;
      if (!job) return;
      try {
        await resumeDeletion(db, auth, job.id);
      } catch (error) {
        // Claim and retry transactions can fail independently of the work.
        logger.error("Deletion reconciliation failed", {
          jobId: job.get("jobId"), failureKind: failureKind(error),
        });
      }
    }
  }));
}

export const startAccountDeletion = onDocumentCreated(
  { document: "account_deletions/{uid}", timeoutSeconds: 300 },
  async (event) => {
    try {
      await resumeDeletion(getFirestore(), getAuth(), event.params.uid);
    } catch (error) {
      logger.error("Deletion trigger failed", {
        jobId: event.data?.get("jobId"), failureKind: failureKind(error),
      });
    }
  },
);

export const reconcileAccountDeletions = onSchedule(
  { schedule: "every 1 minutes", timeoutSeconds: 300 },
  async () => {
    try {
      await reconcileDueDeletions(getFirestore(), getAuth());
    } catch (error) {
      logger.error("Deletion reconciliation scan failed", { failureKind: failureKind(error) });
      throw new Error("Deletion reconciliation scan failed");
    }
  },
);

export const expireAccountDeletionRecords = onSchedule(
  { schedule: "every 1 minutes", timeoutSeconds: 300 },
  async () => expireDeletionRecords(getFirestore()),
);
