import assert from "node:assert/strict";
import { describe, it } from "node:test";
import { DeletionRejected, retentionDays } from "./account_deletion.js";
import { failureKind } from "./deletion_diagnostics.js";
import {
  requestAccountDeletion, validateConfirmation, verifyDeletionProvider,
} from "./account_deletion_http.js";

describe("deletion authorization", () => {
  const valid = { confirm: true };
  const password = { providerId: "password", uid: "user@example.org" };
  const apple = { providerId: "apple.com", uid: "subject" };
  const google = { providerId: "google.com", uid: "google-subject" };
  function token(provider = "password", age = 0) {
    return {
      auth_time: Math.floor(Date.now() / 1000) - age,
      firebase: { sign_in_provider: provider, identities: { "apple.com": ["subject"] } },
    };
  }

  it("accepts only an explicit confirmation with no client identity", () => {
    assert.doesNotThrow(() => validateConfirmation(valid));
    for (const invalid of [
      {}, { ...valid, confirm: "true" }, { ...valid, receipt: "a".repeat(64) },
      { ...valid, uid: "someone-else" },
      { ...valid, appleRevoked: false }, { ...valid, email: "user@example.org" },
      { ...valid, appleCode: "one-use" }, { ...valid, appleRevoked: "true" },
      { ...valid, appleRevoked: null }, { ...valid, appleRevoked: 1 },
    ]) {
      assert.throws(() => validateConfirmation(invalid), DeletionRejected);
    }
  });

  it("checks auth_time and live providers for the signed identity", () => {
    assert.equal(verifyDeletionProvider(token(), [password], false), undefined);
    assert.equal(verifyDeletionProvider(token("google.com"), [google], false), undefined);
    for (const invalid of [
      token("password", 301), token("password", -60), token("password", NaN),
      token("anonymous"), token("custom"), token("google.com"),
    ]) {
      assert.throws(() => verifyDeletionProvider(invalid, [password], false), DeletionRejected);
    }
  });

  it("requires recent Apple authentication, a matching subject and a revocation report", () => {
    const providers = [password, apple];
    const proof = token("apple.com");
    assert.doesNotThrow(() => validateConfirmation({ ...valid, appleRevoked: true }));
    assert.throws(() => verifyDeletionProvider(token("apple.com", 301), providers, true), DeletionRejected);
    assert.throws(() => verifyDeletionProvider(token(), [password], true), DeletionRejected);
    assert.throws(() => verifyDeletionProvider(token(), providers, true), DeletionRejected);
    assert.throws(() => verifyDeletionProvider(proof, providers, false), DeletionRejected);
    assert.equal(verifyDeletionProvider(proof, providers, true), "subject");
    proof.firebase.identities["apple.com"] = ["someone-else"];
    assert.throws(() => verifyDeletionProvider(proof, providers, true), DeletionRejected);
  });

  it("isolates malformed retention settings and keeps logs free of input values", () => {
    assert.equal(retentionDays(), 30);
    assert.equal(retentionDays("365"), 365);
    for (const bad of ["0", "-1", "1.2", "366", "bad"]) assert.equal(retentionDays(bad), 30);
    assert.equal(failureKind({ code: "private@example.org", message: "secret" }), "unexpected");
    assert.equal(failureKind(new Error("secret")), "unexpected");
    assert.equal(failureKind({ code: 7 }), "permission");
    assert.equal(failureKind({ code: "auth/user-disabled" }), "auth_disabled");
  });

  it("returns a request ID on rejected requests without echoing input", async () => {
    const ids = new Set<string>();
    const body = { ...valid, appleCode: "one-use" };
    const request = {
      method: "POST", headers: {}, is: () => true, body,
      rawBody: Buffer.from(JSON.stringify(body)),
    };
    for (const [handle, expected] of [
      [requestAccountDeletion, 400],
    ] as const) {
      let status = 0;
      const response = {
        set(name: string, value: string) {
          if (name === "X-Deletion-Request-Id") {
            assert.match(value, /^[0-9a-f-]{36}$/);
            ids.add(value);
          }
        },
        status(code: number) { status = code; return this; },
        end(value?: unknown) { assert.equal(value, undefined); },
      };
      await handle(request as unknown as Parameters<typeof handle>[0],
        response as unknown as Parameters<typeof handle>[1]);
      assert.equal(status, expected);
    }
    assert.equal(ids.size, 1);
  });
});
