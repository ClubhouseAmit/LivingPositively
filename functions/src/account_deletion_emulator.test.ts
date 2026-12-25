import assert from "node:assert/strict";
import { after, it } from "node:test";
import { deleteApp, getApp } from "firebase-admin/app";
import { getAuth, type UserRecord } from "firebase-admin/auth";
import { getFirestore, Timestamp } from "firebase-admin/firestore";
import {
  acceptAccountDeletion, deletionRef, digest,
} from "./account_deletion.js";
import {
  expireDeletionRecords, expirePage, reconcileDueDeletions, resumeDeletion,
} from "./account_deletion_worker.js";
import { notificationScheduleId } from "./notification_mutation.js";
import {
  cancelNotification, registerNotification, requestAccountDeletion,
} from "./index.js";

assert.match(process.env.FIRESTORE_EMULATOR_HOST ?? "", /^(127\.0\.0\.1|localhost):\d+$/);
const authHost = process.env.FIREBASE_AUTH_EMULATOR_HOST;
assert.match(authHost ?? "", /^(127\.0\.0\.1|localhost):\d+$/);
const app = getApp();
const db = getFirestore(app);
after(async () => {
  await db.terminate();
  await deleteApp(app);
});

async function post(handler: typeof requestAccountDeletion, body: object, token?: string,
  onResponse?: (data: unknown) => void) {
  const request = {
    method: "POST", headers: token ? { authorization: "Bearer " + token } : {},
    body, rawBody: Buffer.from(JSON.stringify(body)), is: () => "application/json",
  };
  let statusCode = 200;
  let data: unknown;
  const response = {
    status(code: number) { statusCode = code; return this; },
    end() {}, set() {}, send(value: unknown) { data = value; },
    json(value: unknown) { data = value; onResponse?.(value); },
  };
  await handler(
    request as unknown as Parameters<typeof handler>[0],
    response as unknown as Parameters<typeof handler>[1],
  );
  return { statusCode, data };
}

async function signupUser(email: string) {
  const signup = await fetch(`http://${authHost}/identitytoolkit.googleapis.com/v1/accounts:signUp?key=test`, {
    method: "POST", headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ email, password: "emulator-only", returnSecureToken: true }),
  });
  assert.equal(signup.status, 200);
  return await signup.json() as { idToken: string; localId: string };
}

it("returns acceptance before completing the first authenticated deletion", async () => {
  const { idToken, localId } = await signupUser("test@example.org");
  const confirm = { confirm: true };
  assert.equal((await post(requestAccountDeletion, confirm)).statusCode, 401);
  assert.equal((await post(requestAccountDeletion, { ...confirm, uid: "other" }, idToken)).statusCode, 400);
  assert.equal((await post(requestAccountDeletion, { ...confirm, receipt: "a".repeat(64) }, idToken)).statusCode, 400);
  assert.equal((await post(requestAccountDeletion, { ...confirm, appleRevoked: true }, idToken)).statusCode, 400);
  assert.equal((await post(requestAccountDeletion, { ...confirm, appleCode: "one-use" }, idToken)).statusCode, 400);
  const reminder = {
    typeId: "quick_water", hour: 10, minute: 0, locale: "en", staticTitle: "Water", staticBody: "Drink",
  };
  assert.equal((await post(registerNotification, reminder, idToken)).statusCode, 200);
  const results = await Promise.all([
    post(registerNotification, reminder, idToken),
    post(requestAccountDeletion, confirm, idToken),
  ]);
  assert.deepEqual(results[1], { statusCode: 200, data: { status: "pending" } });
  assert.equal((await deletionRef(db, localId).get()).get("status"), "complete");
  await assert.rejects(getAuth().getUser(localId), { code: "auth/user-not-found" });
  assert.equal((await db.collection("scheduled_notifications").where("uid", "==", localId).get()).empty, true);
});

it("sends durable acceptance while the inline worker is still blocked", async (t) => {
  const { idToken, localId } = await signupUser("slow-worker@example.org");
  const auth = getAuth();
  const update = auth.updateUser.bind(auth);
  let release!: () => void;
  const blocked = new Promise<void>((resolve) => { release = resolve; });
  let received!: (data: unknown) => void;
  const response = new Promise<unknown>((resolve) => { received = resolve; });
  t.mock.method(auth, "updateUser", async (...[uid, properties]: Parameters<typeof auth.updateUser>) => {
    await blocked;
    return update(uid, properties);
  });
  const request = post(requestAccountDeletion, { confirm: true }, idToken, received);
  try {
    assert.deepEqual(await response, { status: "pending" });
    assert.equal((await deletionRef(db, localId).get()).get("status"), "pending");
  } finally {
    release();
    await request;
  }
  assert.equal((await deletionRef(db, localId).get()).get("status"), "complete");
});

it("returns pending during dispatch and lets the scheduler finish without another request", async () => {
  const { idToken, localId } = await signupUser("dispatch@example.org");
  const permit = db.doc(`notification_mutation_state/${localId}/types/default`);
  await permit.set({ deliveryPermitKey: "claimed", deliveryPermitExpiresAtMillis: Date.now() + 60_000 });
  const result = await post(requestAccountDeletion, { confirm: true }, idToken);
  assert.deepEqual(result, { statusCode: 200, data: { status: "pending" } });
  const job = deletionRef(db, localId);
  assert.equal((await job.get()).get("failureKind"), "active_delivery_permit");
  await permit.delete();
  await job.update({ nextAttemptAt: Timestamp.now() });
  await reconcileDueDeletions(db, getAuth());
  assert.equal((await job.get()).get("status"), "complete");
  await assert.rejects(getAuth().getUser(localId), { code: "auth/user-not-found" });
});

it("reads an accepted job when another confirmation disables the user", async (t) => {
  const uid = "concurrent-disabled";
  const auth = getAuth();
  t.mock.method(auth, "verifyIdToken", async () => ({
    uid, firebase: { sign_in_provider: "password" },
  }));
  t.mock.method(auth, "getUser", async () => {
    await acceptAccountDeletion(db, uid);
    return { uid, disabled: true } as UserRecord;
  });
  assert.deepEqual(await post(requestAccountDeletion, { confirm: true }, "test-token"), {
    statusCode: 200, data: { status: "pending" },
  });
  assert.equal((await deletionRef(db, uid).get()).get("attempts"), 0);
  await deletionRef(db, uid).delete();
});

it("returns pending when the worker cannot claim an accepted job", async (t) => {
  const { idToken, localId } = await signupUser("claim-failure@example.org");
  const transact = db.runTransaction.bind(db);
  let calls = 0;
  t.mock.method(db, "runTransaction", ((...args: Parameters<typeof db.runTransaction>) => {
    if (++calls === 2) throw new Error("claim unavailable");
    return transact(...args);
  }) as typeof db.runTransaction);
  assert.deepEqual(await post(requestAccountDeletion, { confirm: true }, idToken), {
    statusCode: 200, data: { status: "pending" },
  });
  assert.equal((await deletionRef(db, localId).get()).get("status"), "pending");
  await deletionRef(db, localId).delete();
});

it("keeps retries read-only and fences writes before a worker claims the job", async () => {
  const { idToken, localId } = await signupUser("retry@example.org");
  const confirm = { confirm: true };
  const reminder = {
    typeId: "quick_water", hour: 10, minute: 0, locale: "en", staticTitle: "Water", staticBody: "Drink",
  };
  await acceptAccountDeletion(db, localId);
  assert.deepEqual(await post(requestAccountDeletion, confirm, idToken), {
    statusCode: 200, data: { status: "pending" },
  });
  assert.equal((await post(registerNotification, reminder, idToken)).statusCode, 409);
  assert.equal((await post(cancelNotification, { typeId: reminder.typeId }, idToken)).statusCode, 409);
  await resumeDeletion(db, getAuth(), localId);
  await assert.rejects(getAuth().getUser(localId), { code: "auth/user-not-found" });
  // The Auth emulator always checks revocation, even for verifyIdToken(jwt).
  assert.equal((await post(requestAccountDeletion, confirm, idToken)).statusCode, 401);
  assert.equal((await post(registerNotification, reminder, idToken)).statusCode, 401);
  assert.equal((await db.collection("scheduled_notifications").where("uid", "==", localId).get()).empty, true);
});

it("limits the signed-token fallback to removed users with an existing job", async (t) => {
  const uid = "removed-retry";
  let code = "auth/user-not-found";
  // Model production behavior because the emulator always checks revocation.
  t.mock.method(getAuth(), "verifyIdToken", async (_jwt: string, check?: boolean) => {
    if (check) throw Object.assign(new Error(), { code });
    return { uid, firebase: { sign_in_provider: "password" } };
  });
  const retry = () => post(requestAccountDeletion, { confirm: true }, "test-token");
  assert.equal((await retry()).statusCode, 401);
  assert.equal((await deletionRef(db, uid).get()).exists, false);
  await acceptAccountDeletion(db, uid);
  assert.deepEqual(await retry(), { statusCode: 200, data: { status: "pending" } });
  for (code of ["auth/id-token-revoked", "auth/user-disabled", "auth/id-token-expired"]) {
    assert.deepEqual(await retry(), { statusCode: 401, data: undefined });
  }
  await deletionRef(db, uid).delete();
});

function identityFor(uid: string) {
  let disabled = false;
  let removed = false;
  return {
    async getUser(id: string) {
      assert.equal(id, uid);
      if (removed) throw Object.assign(new Error(), { code: "auth/user-not-found" });
      return { uid, disabled, providerData: [] } as unknown as UserRecord;
    },
    async updateUser(id: string) {
      disabled = true;
      return this.getUser(id);
    },
    async deleteUser(id: string) {
      assert.equal(id, uid);
      assert.equal(disabled, true);
      removed = true;
    },
  };
}

it("coalesces concurrent confirmations by UID and never creates on existing-only retry", async () => {
  const uid = "concurrent";
  await assert.rejects(acceptAccountDeletion(db, "missing", undefined, true), { status: 401 });
  const results = await Promise.all(Array.from({length: 3}, () => acceptAccountDeletion(db, uid)));
  assert.deepEqual(results, ["pending", "pending", "pending"]);
  const job = await deletionRef(db, uid).get();
  assert.ok(job.get("jobId"));
  assert.equal(await acceptAccountDeletion(db, uid, undefined, true), "pending");
  assert.equal((await deletionRef(db, uid).get()).get("jobId"), job.get("jobId"));
});

it("waits for dispatch and purges only the exact UID including orphaned nested documents", async () => {
  const uid = "a_b";
  const auth = identityFor(uid);
  const job = deletionRef(db, uid);
  const owned = [
    "users/a_b", "users/a_b/fcmTokens/retired", "devices/a_b",
    "notification_registration_locks/a_b", "notification_mutation_state/a_b/types/alpha",
    "scheduled_notifications/a_b_legacy", "notification_deliveries/claimed",
    "scheduled_notifications/" + notificationScheduleId(uid, "alpha"),
  ];
  const keep = [
    "users/a", "devices/a", "notification_mutation_state/a/types/b_c",
    "scheduled_notifications/a_b_c", "notification_deliveries/other",
    "quotes_en/example", "notification_types/default", "notification_scheduler_state/primary",
  ];
  const batch = db.batch();
  for (const path of owned) batch.set(db.doc(path), { uid });
  for (const path of keep) batch.set(db.doc(path), { uid: "a", typeId: "b_c" });
  const permit = db.doc("notification_mutation_state/a_b/types/default");
  batch.set(permit, { deliveryPermitKey: "claimed", deliveryPermitExpiresAtMillis: Date.now() + 60_000 });
  await batch.commit();
  await acceptAccountDeletion(db, uid);
  await resumeDeletion(db, auth, uid);
  assert.equal((await job.get()).get("phase"), "records");
  assert.equal((await db.doc("devices/a_b").get()).exists, true);
  await permit.delete();
  await job.update({ nextAttemptAt: Timestamp.now() });
  await Promise.all([resumeDeletion(db, auth, uid), resumeDeletion(db, auth, uid)]);
  assert.equal(await acceptAccountDeletion(db, uid), "complete");
  for (const path of owned) assert.equal((await db.doc(path).get()).exists, false, path);
  for (const path of keep) assert.equal((await db.doc(path).get()).exists, true, path);
  await job.update({ expiresAt: Timestamp.now() });
  await expireDeletionRecords(db);
  assert.equal((await job.get()).exists, false);
});

it("resumes after Auth deletion succeeds but its acknowledgement is lost", async () => {
  const uid = "interrupted";
  const auth = identityFor(uid);
  await acceptAccountDeletion(db, uid);
  const remove = auth.deleteUser;
  auth.deleteUser = async (id) => {
    await remove(id);
    throw new Error("Lost acknowledgement");
  };
  await resumeDeletion(db, auth, uid);
  const job = deletionRef(db, uid);
  assert.equal((await job.get()).get("phase"), "identity");
  await job.update({ nextAttemptAt: Timestamp.now() });
  await resumeDeletion(db, auth, uid);
  assert.equal((await job.get()).get("status"), "complete");
});

it("escalates a changed Apple link after disabling the user and stops automated retries", async () => {
  const uid = "changedApple";
  const auth = identityFor(uid);
  const get = auth.getUser;
  auth.getUser = async (id) => ({
    ...await get(id), providerData: [{ providerId: "apple.com", uid: "added" }],
  } as UserRecord);
  await acceptAccountDeletion(db, uid);
  await resumeDeletion(db, auth, uid);
  const ref = deletionRef(db, uid);
  const paused = await ref.get();
  assert.equal((await auth.getUser(uid)).disabled, true);
  assert.equal(paused.get("attentionRequired"), true);
  assert.equal(paused.get("failureKind"), "apple_subject_changed");
  assert.equal(paused.get("nextAttemptAt"), undefined);
  assert.ok(paused.get("attentionAt") instanceof Timestamp);
  assert.ok(paused.get("jobId"));
  await resumeDeletion(db, auth, uid);
  assert.equal((await ref.get()).get("attempts"), 1);
});

it("keeps only the Apple subject hash across retries and drops it on completion", async () => {
  const uid = "appleResume";
  const auth = identityFor(uid);
  const ref = deletionRef(db, uid);
  const permit = db.doc("notification_mutation_state/appleResume/types/default");
  await acceptAccountDeletion(db, uid, "original-subject");
  await permit.set({ deliveryPermitKey: "claimed", deliveryPermitExpiresAtMillis: Date.now() + 60_000 });
  await ref.update({ attempts: 4 });
  await Promise.all([resumeDeletion(db, auth, uid), resumeDeletion(db, auth, uid)]);
  const delayed = await ref.get();
  assert.equal(delayed.get("attempts"), 5);
  assert.equal(delayed.get("attentionRequired"), true);
  assert.ok(delayed.get("nextAttemptAt").toMillis() > Date.now());
  assert.equal(delayed.get("appleRevocationAttestation"), digest("original-subject"));
  assert.equal(delayed.get("appleGrant"), undefined);
  assert.equal(delayed.get("phase"), "records");
  assert.equal(delayed.get("failureKind"), "active_delivery_permit");
  assert.equal((await auth.getUser(uid)).disabled, true);
  await permit.delete();
  await ref.update({ nextAttemptAt: Timestamp.now() });
  await resumeDeletion(db, auth, uid);
  const completed = await ref.get();
  assert.equal(completed.get("status"), "complete");
  assert.equal(completed.get("appleRevocationAttestation"), undefined);
  assert.equal(completed.get("attentionRequired"), undefined);
});

it("does not lose other expiry writes when a document is renewed or concurrently swept", async () => {
  const queue = db.collection("account_deletion_receipts");
  const expired = Timestamp.fromMillis(0);
  const renewed = Timestamp.fromMillis(Date.now() + 60_000);
  const refs = ["refresh", "gone", "remove"].map((id) => queue.doc(id));
  await Promise.all(refs.map((ref) => ref.set({ expiresAt: expired })));
  const page = await queue.where("expiresAt", "==", expired).get();
  await refs[0].update({ expiresAt: renewed });
  await refs[1].delete();
  await Promise.all([expirePage(db, page.docs), expirePage(db, page.docs)]);
  assert.equal((await refs[0].get()).get("expiresAt").toMillis(), renewed.toMillis());
  assert.equal((await refs[1].get()).exists, false);
  assert.equal((await refs[2].get()).exists, false);
});

it("continues reconciling later jobs after an independent lease transaction fails", async (t) => {
  const first = "failedLease";
  const second = "healthyLease";
  await acceptAccountDeletion(db, first);
  await acceptAccountDeletion(db, second);
  await deletionRef(db, first).update({ nextAttemptAt: Timestamp.fromMillis(0) });
  await deletionRef(db, second).update({ nextAttemptAt: Timestamp.fromMillis(1) });
  t.mock.method(db, "runTransaction", async () => { throw new Error("lease unavailable"); }, { times: 1 });
  await reconcileDueDeletions(db, identityFor(second));
  assert.equal((await deletionRef(db, first).get()).get("attempts"), 0);
  assert.equal((await deletionRef(db, second).get()).get("status"), "complete");
});
