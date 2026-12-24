# ADR-021: Server-coordinated account deletion

- **Status**: proposed
- **Date**: 2026-12-16
- **Deciders**:
- **Tags**: account-deletion, firebase-auth, firestore, notifications, privacy

## Context

[PLAN-001](../../planning/PLAN-001-account-deletion-on-iphone-and-android.json)
settles four product decisions for iPhone and Android. Implementation is
underway. Production rollout and retention still require verification.

| Decision | Agreed behavior |
| --- | --- |
| D-101 | Put **Delete account** in **Settings → Account details**. |
| D-001 | Warn first and allow time to save a copy. Include earlier guest work on the phone. Preserve data explicitly tied to another account. |
| D-002 | Support handles deletion manually outside this project when people cannot sign in or no longer have the app. |
| D-003 | Permanent deletion starts when the server accepts final confirmation. There is no grace period. |

The existing [settings actions](../../lib/features/user_settings/ui/user_settings_account_actions.dart)
serve different purposes. Reset restores the signed-in identity. Sign-out
preserves local content and can leave reminders available for reactivation.
Neither removes the Firebase identity. A person who has uninstalled the app
must also be able to request deletion without a phone participating.

Provider credentials, reminder types and device storage can change. The
stable requirement is that one verified confirmation applies to one account,
survives interruption and cannot erase another person's data.

## Decision

For in-app deletion, propose one durable request per Firebase UID coordinated
by the existing Cloud Functions backend. The server owns the cloud outcome.
Each installation owns cleanup of its local files.

### Before acceptance

The Settings flow shows the active account, affected content, expected timing
and any retention. The user can leave to save a copy. The auth feature
obtains fresh proof for the same account through a linked provider.

People unable to sign in can contact support through the existing
[Hebrew](https://hebsite.livepositively.club) or
[English](https://engsite.livepositively.club) site. Support verifies ownership,
obtains separate consent and completes deletion manually. This project
provides no web form, public intake endpoint or support case storage.
The remaining steps describe the signed-in app flow.

Resolve the UID from verified identity and bind confirmation to it. Reject a
changed account or stale proof. Cancelling before submission leaves the
account, reminders and local content intact.

### Acceptance and recovery

1. **Accept once.** In one transaction, record the confirmed request in
   server-only storage and mark the UID as closed to new writes. Concurrent
   confirmations for the same UID return the existing result. A lost response
   leaves the client uncertain. Allow explicit authenticated retry for the
   same UID. Never infer rejection or acceptance from a timeout.
2. **Prevent recreation.** Exclude the request collection from the public
   catch-all in [Firestore rules](../../firestore.rules). Condition the
   existing owner grants for `users/{uid}` and `devices/{uid}` on the
   account remaining active. Privileged registration, migration and delivery
   work must also check deletion state before committing or sending. A push
   already handed to the delivery provider may still arrive.
3. **Resume cleanup.** Persist progress so a worker can retry unfinished
   operations after a crash. Check for changes to the linked Apple identity
   before removing data. Remove the exact UID's schedules,
   legacy keys, nested mutation records, registration lock, delivery records,
   device token, profile and Firebase Auth identity. Check ownership before
   deleting any legacy record. Preserve shared quotes, types, scheduler state
   and all other accounts. Escalate unresolved failures without restoring
   reminders or asking the person to create a new account.
4. **Confirm the outcome.** Verify each required removal or documented
   retention exception before reporting cloud completion. If the user cannot
   authenticate to retry, support checks the job after verifying identity.
   Keep only the minimum evidence needed for recovery and duplicate suppression.
   Define expiry against stale-session and retry lifetimes before rollout.

### Device cleanup

Settings coordinates the auth and notification repositories. On confirmed
acceptance, invalidate pending writes, cancel local reminders and remove the
account's saved and paused reminder choices. Clear its session and content.
Treat unlabelled guest plans, journal entries and app image copies as
belonging to the active signed-in user. Warn about this before confirmation,
especially on shared devices. Stop on a conflicting UID and preserve other
accounts' reminder snapshots. Avoid blanket reset. Never use the current
email as a substitute for the old UID.

On restart, preserve an unresolved submission without silently retrying or
erasing local data. Confirmed local cleanup resumes independently. Cloud
write guards apply immediately on acceptance. Other devices no longer check
for deletion with a watch token and may retain local data. Support explains
any required local cleanup. Exported files remain outside the app.

For Apple-linked mobile users, the iPhone passes the fresh authorization code
to Firebase Authentication after final confirmation and before submission.
Only successful revocation permits submission. This reuses the configured
Apple provider and keeps Apple credentials and tokens out of our backend.
The server checks the signed identity, recent Apple login and live linked
subject. It trusts the client's revocation report. A modified client could
misreport success. Revocation and deletion are separate operations, so a
rejected submission may require the person to authorize Apple again. A lost
response can be retried with a valid verified session without replaying the code.
Disable Auth before checking provider drift. Surface unresolved provider
changes and repeated failures to operators under a random job ID. Keep the
deletion pending until removal is verified.

## Alternatives considered

- **Run deletion entirely on the phone.** This needs the app to stay
  available even after acceptance. It also
  conflicts with server-only access to reminder records.
- **Delete the Auth identity first and rely on a cleanup trigger.** This
  removes access before provider work and status recovery are arranged.
  It also leaves a window for delayed writes unless a separate guard exists.

## Consequences

### Positive

- Signed-in users can retry an uncertain submission.
- An interrupted request can finish independently of the initiating device.

### Negative

- The backend must reconcile partial failures and protect private status
  information. Manual support must verify ownership and handle local
  cleanup guidance separately in both languages.
- Older clients, mixed guest data and offline devices require explicit tests.

### Neutral

- Sign-out and reset retain their existing behavior. Provider rollout and
  App Review credentials remain separate work.

## Verification before adoption

- Check guest erasure and separate account isolation on a shared phone. Compare
  signed builds with both sites' privacy statements, including profile and
  device writes. Agree on retention and recovery procedures.
- Exercise manual support without the app. Check that an unverified request,
  cancelled challenge or wrong account has no destructive effect.
- In emulators, race two confirmations, token refresh and delivery against
  acceptance. Interrupt each cleanup step. Verify isolation with a second
  UID and a new account using the same email. Deny public access to requests.
- On signed iPhone and Android builds, check provider recovery, offline
  restart and the distinction between cloud completion and local cleanup.

## Links

- [Deployment and manual support](../account-deletion.md)

- **Depends on**: [ADR-015 — Firestore access policy for FCM notification collections](ADR-015-firestore-access-policy-fcm-notification-collections.md),
  [ADR-016 — Auth, settings and notification ownership](ADR-016-rebase-fcm-branch-onto-main-architecture.md).
- **Related**: [ADR-017 — Reminder persistence and reactivation](ADR-017-reminders-settings-expansion.md).
- **Amended by**: [ADR-022 — Authenticated retries for account deletion](ADR-022-authenticated-retries-for-account-deletion.md).
- **Product decisions and state model**: [PLAN-001 viewer](../../planning/PLAN-001-account-deletion-on-iphone-and-android.html).
