# Account deletion operations

The app route is **Settings → Account details → Delete account**. A registered
user sees what will be lost, can leave to save copies, verifies the linked
identity and confirms separately. The irreversible step is the server transaction
that creates `account_deletions/{uid}`. A timeout leaves acceptance uncertain.
If sign-in or Apple authorization is unavailable, support handles deletion
manually outside the app and its backend.

## Release checks

1. Confirm the production Firebase project and region. The mobile app targets
   `us-central1` in `mezilondb`. Use disposable accounts and an
   isolated build pointed at a test environment for end-to-end verification.
   Check `npm test` and `npm run test:rules` in `functions/` first. The latter
   runs both Auth and Firestore emulators in the backend quality workflow.
2. Verify the production service identities can administer Auth, run the
   HTTP handler and scheduled jobs, and access the required
   Firestore records. Restrict operator access. Set monitoring for failed
   requests, repeated retries and old pending jobs.
   Establish support coverage and a verified contact channel in both languages.
   Configure the alert below before enabling the endpoints.
3. Reconcile the app and site notices with the actual data inventory, backup
   and processor policies, timing and retention. Completed in-app deletion
   jobs expire 30 days after completion by default.
   Confirm this value before release. Changing
   `DELETION_RETENTION_DAYS` requires matching the app and site disclosures.
   The sweeps run periodically, so physical removal may occur later.
4. Use the [protected release workflow](deployment-guide.md) for Firestore
   rules and all Functions. Check private collection denial before release.
   Verify the updated reminder functions are active and old revisions
   have drained before releasing the mobile app.
5. Verify real linked providers, interrupted submission and restart, foreground
   recovery, notification delivery in flight, manual support, accessibility,
   and new sign-in after cleanup on **iPhone and Android**. Check that older
   guest plans, journal entries and app photo copies disappear and another
   UID's reminder settings survive. Exported copies and original photos remain.
6. The [Hebrew site](https://hebsite.livepositively.club) and
   [English site](https://engsite.livepositively.club) are maintained separately.
   Before submitting a deletion URL to the store, test the request path on
   each site while signed out and without the app. Verify that support receives
   the request and can complete the manual process.

## Configuration and alerting

- In Firebase Authentication, verify the Apple provider's Services ID and
  OAuth code flow settings (Team ID, Key ID and private key) against the
  [Firebase revocation checklist](https://firebase.google.com/docs/auth/ios/apple#token_revocation).
  No additional Functions secret is needed. On a physical iPhone, test a
  disposable Apple-linked account with Hide My Email.
  Cancel before final confirmation and verify access remains authorized.
  Then confirm, verify the authorization is revoked in Apple settings, check
  that deletion completes and test a fresh sign-in.
- Invalid `DELETION_RETENTION_DAYS` values emit a configuration error and
  use the disclosed 30-day default. Verify the deployed value, including
  all workers.

Copy [the log alert policy](account-deletion-alert.json) outside the repo.
Replace the project and channel placeholder with a verified Cloud Monitoring
notification channel. From the authorized release environment, run

```sh
gcloud monitoring policies create --project=mezilondb --policy-from-file=<configured-policy.json>
```

Check for an existing policy first. Test delivery in a non-production project
using a synthetic worker error. Verify the matching log and alert, including
the five-minute notification limit. Separately monitor scheduler failures
and stale jobs. A policy file alone does not enable notifications.

## Manual deletion when sign-in or Apple authorization is unavailable

On Android, an Apple-linked account can verify with a linked password or
Google account and open **Contact support**. Apple-only accounts can open
support directly. The support link sends no proof of identity. Follow the
same independent checks below even if the person verified in the app.
They can also complete automatic deletion on an iPhone with Apple sign-in.

Support handles the entire request outside this project, including requests
after uninstall. The app's confirmation endpoint requires a recent sign-in.

1. Verify ownership independently through the support recovery process.
   An email address alone is insufficient. Never request passwords, provider
   codes, personal plans, photos or journals.
2. Confirm the exact account, explain what will be removed and retained,
   allow time to save a copy and obtain separate final consent.
3. Check whether an in-app deletion is already pending or complete for this
   UID. If so, follow its existing status and recovery procedure.
4. For a manual deletion, address linked Apple access using the guidance
   below. Disable the verified Auth account, revoke sessions and stop its
   scheduled reminders. Manual handling has no in-app job to block stale
   writes. Allow [issued Firebase ID tokens](https://firebase.google.com/docs/auth/admin/manage-sessions)
   to expire (up to an hour), monitor for new registrations and let in-flight
   deliveries finish. Recheck for a concurrent in-app request before cleanup.
5. Use the [worker inventory](../functions/src/account_deletion_worker.ts)
   to check exact UID ownership. Remove the profile, devices, registration
   locks, nested mutation state, schedules and delivery records belonging to
   that UID. Include
   subcollections. Remove the Auth identity and verify that no records
   reappeared. Preserve other users' records and shared content.
6. Confirm the outcome privately. Explain any remaining local cleanup.
   A manual deletion outside this system cannot guarantee erasure on the phone.

## Recovery and limits

- `requestAccountDeletion` requires a fresh verified provider login.
  After final confirmation, the iPhone passes the one-use Apple code to
  Firebase Auth's `revokeTokenWithAuthorizationCode`. A failure or timeout
  stops submission. Retry with fresh Apple verification. If revocation
  succeeds but submission fails, the account may remain active with Apple
  access revoked. An unresolved submission may already have been accepted.
  Retry only for the same verified UID or contact support if sign-in fails.
  The server checks the recent Apple sign-in and linked subject, and trusts
  the client's `appleRevoked: true` report. It never receives the Apple code
  or refresh token and cannot independently verify revocation.
  Follow [Apple TN3194](https://developer.apple.com/documentation/technotes/tn3194-handling-account-deletions-and-revoking-tokens-for-sign-in-with-apple)
  for manual revocation and completing deletion if tokens are unavailable.
- A lost response can hide an accepted request. The user may explicitly retry
  while authenticated with the original UID. If that is unavailable, support
  verifies identity and inspects the job. A missing job at one instant does not
  rule out a delayed request. Preserve local data until acceptance is known.
- [ADR-023](adr/ADR-023-inline-account-deletion-with-scheduled-recovery.md)
  sends `pending` after durable acceptance, before attempting cleanup inline.
  Inline execution after the reply is best effort; the scheduler recovers it.
  A `pending` reply confirms acceptance. A lost reply can still leave the app
  uncertain. An interrupted worker's lease lasts six minutes.
  `reconcileAccountDeletions`
  retries due work every minute with up to four jobs at once. Query
  `account_deletions` by `attentionRequired == true` and match the alert's
  random `jobId`. Provider drift or permanent
  failure pauses immediately. Transient failures continue retrying with
  backoff and flag attention after five attempts. Check `phase`, `failureKind`,
  `attempts` and `attentionAt`. Restore missing access, check delivery leases
  and resolve provider mismatches through verified support. Keep Auth disabled
  and the write fence intact. After resolving a paused job, set its missing
  `nextAttemptAt` to the current Firestore timestamp. Never mark it complete
  by hand. Check that the worker verifies removal and closes the alert.
- `expireAccountDeletionRecords` sweeps completed jobs and legacy receipt
  records independently every minute. The backend creates no new receipts.
  Overlapping sweeps skip changed records individually. Keep the legacy
  collection inaccessible to clients while any records remain.
- Failure logs contain sanitized categories and random IDs. Use
  `X-Deletion-Request-Id` for the app endpoint.
- An unresolved local submission survives restart without silently resending.
  Confirmed local cleanup resumes independently. Other devices do not receive
  deletion notifications and may need local reset. Cloud completion cannot
  certify local removal. Exports and the original photo library remain.
