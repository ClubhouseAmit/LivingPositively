import { randomUUID } from "node:crypto";
import { getAuth, type DecodedIdToken, type UserInfo } from "firebase-admin/auth";
import { getFirestore } from "firebase-admin/firestore";
import { onRequest, type Request } from "firebase-functions/https";
import * as logger from "firebase-functions/logger";
import { resumeDeletion } from "./account_deletion_worker.js";
import { failureKind } from "./deletion_diagnostics.js";
import {
  acceptAccountDeletion,
  DeletionRejected,
  deletionRef,
  type DeletionStatus,
} from "./account_deletion.js";
import { isAnonymousSignIn, isValidNotificationUid } from "./notification_validation.js";

export function validateConfirmation(body: Record<string, unknown>): void {
  if (body.confirm !== true ||
      (body.appleRevoked !== undefined && body.appleRevoked !== true) ||
      Object.keys(body).some((key) => !["confirm", "appleRevoked"].includes(key))) {
    throw new DeletionRejected(400);
  }
}

export function verifyDeletionProvider(
  token: Pick<DecodedIdToken, "auth_time" | "firebase">,
  providers: ReadonlyArray<Pick<UserInfo, "providerId" | "uid">>,
  appleRevoked: boolean,
): string | undefined {
  const provider = token.firebase.sign_in_provider;
  const age = Math.floor(Date.now() / 1000) - token.auth_time;
  if (!Number.isSafeInteger(age) || age < -30 || age > 300 ||
      !["password", "google.com", "apple.com"].includes(provider) ||
      !providers.some((entry) => entry.providerId === provider)) {
    throw new DeletionRejected(403);
  }
  const apple = providers.find((entry) => entry.providerId === "apple.com");
  // Firebase revocation runs on the phone. The flag is a client report,
  // while the signed token and live link establish identity independently.
  if (!apple && appleRevoked) throw new DeletionRejected(400);
  if (apple && (!appleRevoked || !apple.uid || provider !== "apple.com" ||
      !token.firebase.identities["apple.com"]?.includes(apple.uid))) {
    throw new DeletionRejected(403);
  }
  return apple?.uid;
}

async function authenticate(req: Request) {
  const header = req.headers.authorization;
  if (!header?.startsWith("Bearer ")) throw new DeletionRejected(401);
  const jwt = header.slice(7);
  const auth = getAuth();
  let token: DecodedIdToken;
  let removed = false;
  try {
    token = await auth.verifyIdToken(jwt, true);
  } catch (error) {
    if (!isRemovedUser(error)) throw error;
    // After Auth deletion a signed, unexpired token can only read an existing job.
    token = await auth.verifyIdToken(jwt);
    removed = true;
  }
  if (isAnonymousSignIn(token) || !isValidNotificationUid(token.uid)) {
    throw new DeletionRejected(403);
  }
  const existing = removed || (await deletionRef(getFirestore(), token.uid).get()).exists;
  return { token, existing };
}

function isRemovedUser(error: unknown): boolean {
  return (error as { code?: string } | null)?.code === "auth/user-not-found";
}

async function confirm(req: Request, respond: (status: DeletionStatus) => void, requestId: string): Promise<void> {
  validateConfirmation(req.body);
  const { token, existing } = await authenticate(req);
  const db = getFirestore();
  const uid = token.uid;
  if (existing) {
    respond(await acceptAccountDeletion(db, uid, undefined, true, requestId));
    return;
  }
  const user = await getAuth().getUser(uid).catch((error: unknown) => {
    if (isRemovedUser(error)) return null;
    throw error;
  });
  if (!user || user.disabled) {
    respond(await acceptAccountDeletion(db, uid, undefined, true, requestId));
    return;
  }
  const appleUid = verifyDeletionProvider(token, user.providerData, req.body.appleRevoked === true);
  const accepted = await acceptAccountDeletion(db, uid, appleUid, false, requestId);
  respond(accepted);
  if (accepted === "complete") return;
  try {
    logger.info("Account deletion inline attempt starting", { requestId });
    await resumeDeletion(db, getAuth(), uid);
  } catch (error) {
    logger.error("Account deletion deferred to reconciliation", { requestId, failureKind: failureKind(error) });
  }
}

function endpoint(action: typeof confirm) {
  return onRequest({ maxInstances: 10, timeoutSeconds: 300 }, async (req, res) => {
    const requestId = randomUUID();
    const started = Date.now();
    const operation = "confirm";
    const fail = (status: number, reason: string) => {
      const log = status >= 500 ? logger.error : logger.warn;
      log("Account deletion HTTP failure", { requestId, operation, status, failureKind: reason });
      res.status(status).end();
    };
    res.set("Cache-Control", "no-store");
    res.set("X-Deletion-Request-Id", requestId);
    if (req.method !== "POST") {
      fail(405, "method");
      return;
    }
    if (!req.is("application/json") || req.rawBody.length > 1024 ||
        !req.body || typeof req.body !== "object" || Array.isArray(req.body)) {
      fail(400, "body");
      return;
    }
    try {
      await action(req, (status) => {
        logger.info("Account deletion accepted", { requestId, status, durationMs: Date.now() - started });
        res.json({ status });
      }, requestId);
    } catch (error) {
      const code = (error as { code?: string } | null)?.code ?? "";
      const denied = ["auth/id-token-expired", "auth/id-token-revoked",
        "auth/invalid-id-token", "auth/argument-error", "auth/user-disabled",
        "auth/user-not-found"].includes(code);
      const failure = error instanceof DeletionRejected ? error.status : denied ? 401 : 503;
      const reason = error instanceof DeletionRejected ? "rejected_" + failure : failureKind(error);
      fail(failure, reason);
    }
  });
}

export const requestAccountDeletion = endpoint(confirm);
