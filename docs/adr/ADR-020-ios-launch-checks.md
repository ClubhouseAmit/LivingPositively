# ADR-020 — Advisory iOS launch checks

Accepted on 2026-12-13 for the iOS scene migration.

The project owner chose advisory simulator and physical-device checks.
Neither check blocks a merge, Android delivery, TestFlight or App Store
distribution. No branch protection change is part of this decision.

The [first Xcode 27 run](https://github.com/ClubhouseAmit/LivingPositively/actions/runs/49097598506)
took about 42 minutes with both XCTest and Flutter integration tests. One
success gives no reliable estimate of the failure rate. [ADR-006](ADR-006-reduce-ios-integration-test-runtime.md)
describes a target below ten minutes and 1% nondeterminism for a blocking job.

The PR and main workflows call the native job once. Manual dispatch remains
available. XCTest runs the regular app and the SMS presenter on iOS 27.
The existing iOS integration job alone runs the Dart channel tests, keeping
the VM-service and FrontBoard recovery in one place. Both jobs report actual
step results. A green workflow alone does not prove the iOS tests ran.

For reliability reviews, count completed first attempts, elapsed time,
skips and failures by step on the same runner and SDK. Check failed attempts
against unchanged-commit reruns. Report failures that pass on rerun divided
by completed first attempts, with sample size and unresolved failures.
Exclude cancellations. Treat changes to the job or toolchain as a new sample.

Flutter 3.47.8 calls the implicit-engine delegate while creating the storyboard
controller. Its scene lifecycle forwards connection options to registered
delegates, passing nil after a delegate consumes them. Firebase Messaging
16.7.0 can report taps through either the initial message or the open stream.
On iOS, the app subscribes after Flutter binds and before Dart initializes
Firebase. It handles both paths independently of APNs token registration.
The [device checks](../deployment-guide.md#advisory-scene-callback-checks)
cover real delivery and the system UI that simulators cannot reproduce.
