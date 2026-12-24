import assert from "node:assert/strict";
import { describe, it } from "node:test";
import type { UserRecord } from "firebase-admin/auth";
import { digest } from "./account_deletion.js";
import { disableAndCheckProvider, retryDisposition } from "./account_deletion_worker.js";

describe("deletion worker", () => {
  it("disables the identity before checking current Apple links and pauses on drift", async () => {
    const member = (disabled: boolean, subject: string) => ({
      disabled, providerData: [{ providerId: "apple.com", uid: subject }],
    } as UserRecord);
    let disabled = false;
    const auth = {
      async getUser() { return member(false, "original"); },
      async updateUser(_uid: string, update: { disabled?: boolean }) {
        disabled = update.disabled === true;
        return member(disabled, "changed");
      },
      async deleteUser() { assert.fail("Must not delete while provider cleanup is unresolved"); },
    };
    await assert.rejects(disableAndCheckProvider(auth, "owner", digest("original")), (error) => {
      assert.equal(disabled, true);
      assert.deepEqual(retryDisposition(error, 1), {
        kind: "apple_subject_changed", attention: true, delay: null,
      });
      return true;
    });
  });

  it("ignores a missing identity after an interrupted delete, but propagates other failures", async () => {
    const auth = {
      async getUser(): Promise<UserRecord> {
        throw Object.assign(new Error(), { code: "auth/user-not-found" });
      },
      async updateUser(): Promise<UserRecord> { assert.fail("Unexpected update"); },
      async deleteUser() { assert.fail("Unexpected delete"); },
    };
    assert.equal(await disableAndCheckProvider(auth, "missing", null), null);
    const denied = Object.assign(new Error(), { code: "auth/insufficient-permission" });
    auth.getUser = async () => { throw denied; };
    await assert.rejects(disableAndCheckProvider(auth, "missing", null), denied);
  });

  it("escalates repeated transient failures while retaining bounded retries and safe logs", () => {
    const error = new Error("private details");
    assert.equal(retryDisposition(error, 1).delay, 60_000);
    assert.equal(retryDisposition(error, 4).attention, false);
    assert.equal(retryDisposition(error, 5).attention, true);
    assert.equal(retryDisposition(error, 25).delay, 3_600_000);
    assert.doesNotMatch(retryDisposition(error, 5).kind, /private details/);
  });

  it("accepts a matching Apple link after disabling the user", async () => {
    const user = {
      disabled: true, providerData: [{ providerId: "apple.com", uid: "linked" }],
    } as UserRecord;
    const auth = {
      async getUser() { return user; },
      async updateUser(): Promise<UserRecord> { assert.fail("Already disabled"); },
      async deleteUser() { assert.fail("Unexpected delete"); },
    };
    assert.equal(await disableAndCheckProvider(auth, "owner", digest("linked")), user);
  });
});
