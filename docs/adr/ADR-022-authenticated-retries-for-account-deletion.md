# ADR-022: Authenticated retries for account deletion

- **Status**: accepted
- **Date**: 2026-12-21
- **Deciders**:
- **Tags**: account-deletion, firebase-auth, retries, privacy

## Context

The iPhone and Android apps need to handle a lost reply after someone taps
**Delete permanently**. The server may already have accepted the request.
The phone must preserve the person's plans, journal and photos until it has
evidence of acceptance. A retry must never target a different account.

[ADR-021](ADR-021-server-coordinated-account-deletion.md) uses a private
receipt to recover after sign-out and a watch token to notify another device.
Those tokens permit status checks without a Firebase session. Support already
handles people who cannot sign in manually under PLAN-001 D-002. The open
decision is whether to extend that manual process to lost replies and give up
automatic recovery after sign-out.

## Decision

Remove `accountDeletionStatus`, receipts and watches. Offer a
user-initiated **Retry deletion** action while the same account can still
authenticate. Keep server acceptance as the irreversible step (D-003).
This decision revises ADR-021's status and recovery design. Implementation
and release verification are in progress.

1. **Confirm once.** Verify the account, obtain final consent and persist the
   original UID and an unresolved state before sending. For Apple, complete
   Firebase revocation first. Never persist or replay an Apple code.
2. **Accept once per UID.** Derive the UID from the verified Firebase token.
   In one transaction, read `account_deletions/{uid}` and return an existing
   result or create one job with the write restrictions from ADR-021. Only
   a fresh, verified confirmation may create a job. Concurrent retries must
   return the same job. Keep completed records for the existing retention
   period, longer than the authentication window. Do not reuse deleted UIDs.
3. **Resolve the reply.** On `pending` or `complete`, persist acceptance for
   the original UID before signing out and clearing its local data. Resume
   interrupted cleanup on restart. Show “Deletion accepted” for pending work.
   The worker continues independently and escalates failures to operators.
4. **Handle uncertainty.** A timeout, disconnect or server error can hide a
   successful commit. Explain that deletion may already be underway. Offer
   retry after reconnecting or after any rate limit expires. Never submit on
   startup. Keep the unresolved state across restarts and allow access to
   support without restoring the account's reminders.
5. **Check identity again.** Retry only for the original UID. Reuse a still
   valid confirmation in the same session, including the prior Apple
   revocation result. If verification expired or the proof was lost, require
   fresh verification and confirmation. Stop on account change. A definitive
   first rejection can return to verification. A later rejection cannot
   establish that a previous timed-out attempt failed.

If the user loses access, show **Contact support**. Preserve local data
until acceptance is known. Support checks the existing job for the verified
UID before considering manual deletion. A missing job at one instant cannot
rule out a delayed request. A timeout offers no guarantee of cancellation.

### Component interface changes

| Provider and consumers | Current contract | Proposed contract |
| --- | --- | --- |
| [Functions HTTP handlers](../../functions/src/account_deletion_http.ts) → [mobile repository](../../lib/features/auth/data/account_deletion_repository.dart) | Confirmation requires a receipt. Status accepts a receipt, watch or authenticated session. | **Breaking.** Remove the status endpoint. POST `requestAccountDeletion` with a Firebase bearer token and `{"confirm":true}`. Include `appleRevoked: true` for Apple links. Return `pending` or `complete` for accepted requests. No new endpoint. |
| [Acceptance transaction](../../functions/src/account_deletion.ts) → [worker](../../functions/src/account_deletion_worker.ts) and [rules](../../firestore.rules) | Jobs and hashed receipt or watch records are stored and expired together. | Deduplicate on UID alone. Remove receipt creation, negative lookups and quotas. Continue expiring legacy receipts while keeping that collection private. Retain job expiry, worker retries, provider checks and write restrictions. |
| Mobile repository → [Account details](../../lib/features/user_settings/ui/account_details_view_model.dart) and [page](../../lib/pages/account_details_page.dart) | A repeat submission checks the saved receipt. The page offers **Check status**. | Resubmit only on explicit retry. Distinguish rejection, uncertainty and acceptance. Local cleanup retries never resubmit deletion. Update all supported languages. |
| [Startup gate](../../lib/features/user_settings/ui/account_deletion_gate.dart) → [app](../../lib/main.dart), [sign-in](../../lib/pages/auth_page.dart) and [receipt UI](../../lib/features/auth/ui/deletion_receipt.dart) | Startup and resume register watches, resolve pending receipts and allow status after sign-out. | Remove watch traffic and signed-out status UI. Resume only confirmed local cleanup. Route unresolved submissions to retry or support. Session loss alone cannot authorize a wipe. |

### Rollout

Confirm whether any receipt-based build or backend has shipped.
For an unreleased pair, deploy the revised backend before distributing the
matching app. Otherwise, accept both confirmation formats during migration,
keep legacy status working until old clients and outstanding requests are
resolved, then retire the endpoint and purge expired capabilities. Keep
the receipt collection private while records exist. Preserve accepted jobs
and local acceptance markers across upgrades and rollback.

## Alternatives considered

- **Keep ADR-021 and add a Retry button.** This retains recovery after
  sign-out and on other devices. It also retains token storage, expiry and
  the public status handler. Choose this if automatic recovery is required.
- **Retry every failure automatically.** A retry cannot restore expired
  authorization. Background submission could accept a destructive request
  after the person left the flow.
- **Treat a timeout as acceptance.** A dropped request would erase local
  data despite an active cloud account. The model reproduces this failure.

## Consequences

The backend no longer accepts signed-out deletion status queries or stores
per-device status tokens. A person whose account was disabled before the
reply arrived may need manual support even when deletion succeeded. Other
devices lose automatic deletion detection and can retain local content.
Support must explain local cleanup and confirm the cloud outcome privately.

**Release verification remains open.** Check the manual support process,
user disclosures, handling on other devices and signed builds before release.

## Verification

The [model](ADR-022-authenticated-retries-for-account-deletion/DeletionRetry.tla) and
[configuration](ADR-022-authenticated-retries-for-account-deletion/DeletionRetry.cfg) cover one UID, one initial
submission and one retry. Requests can arrive late, disappear or commit
without a reply. Authentication can be lost independently. The model assumes
atomic commits and a stable UID. It checks safety without assuming fairness,
eventual delivery, provider availability or support resolution.

| Property | TLC result |
| --- | --- |
| INV-001 · At most one job per UID (`OneJob`) | Passed. [Disabling transaction deduplication](ADR-022-authenticated-retries-for-account-deletion/duplicates.md) lets both attempts commit separate jobs. |
| INV-002 · Local erasure requires acceptance (`ConfirmedErase`) | Passed. [Treating timeout as success](ADR-022-authenticated-retries-for-account-deletion/timeout.md) allows erasure before commit. |
| REC-001 · Every accepted request can be recovered in the app | **Not guaranteed.** [Counterexample](ADR-022-authenticated-retries-for-account-deletion/lost-response.md) shows timeout, late commit, authentication loss and escalation to support. |

[TLC verification](ADR-022-authenticated-retries-for-account-deletion/verification.md) records version, inputs and
command. The safety run explored 57 distinct states from 141 generated.
These results describe the decision model. Before rollout, exercise the
[emulator scenarios](../../functions/src/account_deletion_emulator.test.ts),
[repository tests](../../test/auth/account_deletion_repository_test.dart),
[startup tests](../../test/UserSettings/account_deletion_gate_test.dart) and
[screen tests](../../test/UserSettings/account_details_page_test.dart).
Exercise all three traces, account switching, expired verification, Apple
revocation, process restart and cleanup failure on signed builds.

## Links

- **Depends on**: [ADR-021 — Server-coordinated account deletion](ADR-021-server-coordinated-account-deletion.md) for job ownership, write restrictions and worker recovery.
- **Origin**: [PLAN-001 v4](../../planning/PLAN-001-account-deletion-on-iphone-and-android.json) and [journey and ordering model](../../planning/PLAN-001-account-deletion-on-iphone-and-android.html).
- **Operations**: [Account deletion and manual support](../account-deletion.md).
