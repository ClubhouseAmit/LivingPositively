// Never serialize a thrown object. SDK messages may contain credentials,
// identifiers, addresses or user-controlled request data.
const kinds = new Map<unknown, string>([
  [4, "deadline"], [5, "not_found"], [7, "permission"], [8, "quota"],
  [9, "precondition"], [10, "conflict"], [14, "unavailable"],
  ["auth/insufficient-permission", "auth_permission"],
  ["auth/internal-error", "auth_internal"],
  ["auth/user-not-found", "auth_missing"],
  ["auth/user-disabled", "auth_disabled"],
  ["auth/id-token-expired", "auth_expired"],
  ["auth/id-token-revoked", "auth_revoked"],
  ["auth/invalid-id-token", "auth_invalid"],
  ["auth/argument-error", "auth_invalid"],
  ["auth/too-many-requests", "auth_quota"],
  ["app/no-app", "admin_uninitialized"],
  ["app/invalid-credential", "admin_credentials"],
  ["ETIMEDOUT", "deadline"], ["ECONNRESET", "connection_reset"],
]);

export function failureKind(error: unknown): string {
  const code = (error as { code?: unknown } | null)?.code;
  const kind = kinds.get(code);
  if (kind) return kind;
  if (error instanceof Error && error.name === "TimeoutError") return "deadline";
  if (error instanceof SyntaxError) return "invalid_json";
  if (error instanceof TypeError) return "type_error";
  return "unexpected";
}
