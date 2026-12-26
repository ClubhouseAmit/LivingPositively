import { createHash, randomUUID } from "node:crypto";
import * as logger from "firebase-functions/logger";
import { Timestamp, type Firestore } from "firebase-admin/firestore";
import { isValidNotificationUid } from "./notification_validation.js";

const day = 86_400_000;
export function retentionDays(setting?: string) {
  const days = Number(setting ?? 30);
  if (Number.isSafeInteger(days) && days >= 1 && days <= 365) return days;
  logger.error("Invalid deletion retention setting, using 30 days", {
    failureKind: "retention_config",
  });
  return 30;
}
export const retentionMillis = retentionDays(process.env.DELETION_RETENTION_DAYS) * day;

export type DeletionStatus = "pending" | "complete" | "none";

export class DeletionRejected extends Error {
  constructor(readonly status: 400 | 401 | 403 | 429) {
    super("Invalid deletion request");
  }
}

export function deletionRef(db: Firestore, uid: string) {
  if (!isValidNotificationUid(uid)) throw new DeletionRejected(400);
  return db.collection("account_deletions").doc(uid);
}

export function digest(value: string) {
  return createHash("sha256").update(value).digest("hex");
}

// The authenticated UID is the deletion job identity.
export async function acceptAccountDeletion(
  db: Firestore,
  uid: string,
  appleProviderUid?: string,
  existingOnly = false,
  requestId?: string,
): Promise<"pending" | "complete"> {
  const job = deletionRef(db, uid);
  const jobId = randomUUID();
  const result = await db.runTransaction(async (tx) => {
    const current = await tx.get(job);
    if (!current.exists) {
      if (existingOnly) throw new DeletionRejected(401);
      const now = Timestamp.now();
      tx.create(job, {
        jobId, status: "pending", phase: "provider", attempts: 0,
        acceptedAt: now, nextAttemptAt: now,
        appleRevocationAttestation: appleProviderUid ? digest(appleProviderUid) : null,
      });
    }
    return {
      status: current.get("status") === "complete" ? "complete" as const : "pending" as const,
      jobId: current.exists ? current.get("jobId") : jobId,
    };
  });
  if (requestId) logger.info("Account deletion job identified", { requestId, jobId: result.jobId });
  return result.status;
}
