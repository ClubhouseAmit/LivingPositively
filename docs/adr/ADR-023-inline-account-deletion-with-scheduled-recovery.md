# ADR-023: Inline account deletion with scheduled recovery

- **Status**: accepted
- **Date**: 2026-12-24
- **Deciders**:
- **Tags**: account-deletion, firebase-auth, firestore, recovery

## Context

The Firestore creation trigger only starts work that the minute scheduler
can already claim. Adding it caused Firebase CLI to request project IAM
changes during deployment. The user wants deletion to start immediately
without requiring Eventarc. A phone may disconnect after confirmation,
and Firestore cleanup and Auth removal cannot commit atomically.

## Decision

After fresh verification, persist acceptance before starting any cleanup
(PLAN-001 D-003). Send the stored acceptance result immediately, then attempt
cleanup through the same leased worker as the scheduler. The post-response
attempt is best effort: the runtime may suspend it after the response, so
the scheduler remains the durable recovery path. Existing-job retries stay
read-only. Concurrent fresh requests may both reach the worker, where a
transaction selects one owner. A lost acceptance reply remains ambiguous.

Keep the six-minute lease, retry backoff, permanent failure escalation
and minute reconciliation. Keep the HTTP timeout at 300 seconds like
the scheduled worker. An interrupted attempt leaves a durable job.

### Component interface changes

| Provider → consumer | Before | After |
| --- | --- | --- |
| [HTTP confirmation](../../functions/src/account_deletion_http.ts) → [mobile repository](../../lib/features/auth/data/account_deletion_repository.dart) | First POST returned pending after commit. | Same authenticated POST and response schema. Acceptance is sent before cleanup; existing complete jobs can return complete. No client migration. |
| [Functions exports](../../functions/src/index.ts) → Firebase | Firestore invoked startAccountDeletion. | Remove that trigger. HTTP and the scheduler call [resumeDeletion](../../functions/src/account_deletion_worker.ts) directly. Existing jobs and write fences remain valid. |

Verify that the scheduled function runs and the HTTP identity can administer
Auth and delete Firestore records. Deploy the revised functions through the
protected release workflow. If the trigger is already deployed, stop and
obtain an operator decision on a staged rollout: the current non-interactive
workflow cannot confirm its removal. Verify the HTTP and scheduler paths
before retiring the trigger through that agreed procedure.
Preserve job documents on rollback. A scheduler-only fallback can process due
work without restoring the trigger.

## Alternatives and consequences

- Scheduler alone adds a wait until a scan finds the job.
- Pure HTTP loses recovery after an interrupted purge or a busy delivery permit.
- The Firestore trigger decouples latency but requires event delivery setup.
- A best-effort inline attempt avoids that dependency, but might be suspended
  as soon as the response is sent. The minute scheduler handles that case.
  The 15-second client deadline can still expire during authentication or the
  acceptance transaction, and a reply can be lost. Retain ADR-022's unresolved
  state and support path; a timeout proves nothing about acceptance. Monitor
  acceptance latency, inline starts and old pending jobs before rollout.

## Verification

The [model](ADR-023-inline-account-deletion-with-scheduled-recovery/DeletionLease.tla)
and [configuration](ADR-023-inline-account-deletion-with-scheduled-recovery/DeletionLease.cfg)
start after acceptance with one job, HTTP and scheduler contenders and
at most one crash. A pending response can precede a claim, including when
claiming fails. INV-001 (Exclusive) checks single ownership. INV-002
(Verified) checks complete replies. LIVE-001 (EventuallyDone) requires
eventual completion under fair recovery. Claims are atomic, workers stop
before lease expiry and the provider eventually succeeds. This excludes
permanent failures, partitioned workers outliving leases, client deadlines,
response delivery, and mobile recovery from an unknown outcome.
[TLC](ADR-023-inline-account-deletion-with-scheduled-recovery/verification.md)
checked 18 distinct states from 31 generated. Temporary paths are omitted.
[Emulator scenarios](../../functions/src/account_deletion_emulator.test.ts)
cover completion, deferred dispatch, duplicate requests and reconciliation.

## Links

- **Depends on**: [ADR-021](ADR-021-server-coordinated-account-deletion.md) for durable ownership and [ADR-022](ADR-022-authenticated-retries-for-account-deletion.md) for authenticated retries.
- **Origin**: [PLAN-001](../../planning/PLAN-001-account-deletion-on-iphone-and-android.json).
- **Operations**: [Account deletion](../account-deletion.md).
