import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mazilon/design_system/widgets/lp_alert.dart';
import 'package:mazilon/design_system/widgets/lp_button.dart';
import 'package:mazilon/design_system/widgets/lp_text_field.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:lp_phosphor/lp_phosphor.dart';
import 'package:mazilon/l10n/app_localizations.dart';
import 'package:mazilon/pages/auth_page.dart';
import 'package:mazilon/pages/forgot_password_page.dart';
import 'package:mazilon/features/auth/data/auth_repository.dart';
import 'package:mazilon/features/auth/data/google_auth_models.dart';
import 'package:mazilon/features/notifications/data/fcm_scheduled_notification_service.dart';
import 'package:mazilon/features/notifications/data/fcm_service.dart';
import 'package:mazilon/util/userInformation.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../helpers/widget_test_scaffold.dart';

import 'auth_page_interactions_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<User>(),
  MockSpec<FirebaseFirestore>(),
  MockSpec<CollectionReference<Map<String, dynamic>>>(),
  MockSpec<DocumentReference<Map<String, dynamic>>>(),
  MockSpec<DocumentSnapshot<Map<String, dynamic>>>(),
])
void main() {
  late TestServiceLocators services;

  setUp(() {
    services = registerTestServices(locale: 'en');
    FcmService.resetForTesting();
    FcmScheduledNotificationService.resetForTesting();
  });
  tearDown(() async {
    AuthService.debugAppleSignInEnabledOverride = null;
    AuthService.debugGoogleSignInServerClientIdOverride = null;
    AuthService.debugGoogleSignInIosClientIdOverride = null;
    AuthService.debugGoogleSignInStarterOverride = null;
    AuthService.debugSignUpWithEmailOverride = null;
    AuthService.debugSignInWithEmailOverride = null;
    AuthService.debugSendPasswordResetOverride = null;
    debugDefaultTargetPlatformOverride = null;
    FcmService.resetForTesting();
    FcmScheduledNotificationService.resetForTesting();
    await GetIt.instance.reset();
  });

  group('AuthPage', () {
    test('should recognize Firebase social sign-in cancellation codes', () {
      expect(
        isSocialSignInCancellation(FirebaseAuthException(code: 'canceled')),
        isTrue,
      );
      expect(
        isSocialSignInCancellation(
          FirebaseAuthException(code: 'web-context-canceled'),
        ),
        isTrue,
      );
      expect(
        isSocialSignInCancellation(
          FirebaseAuthException(code: 'network-request-failed'),
        ),
        isFalse,
      );
      expect(isSocialSignInCancellation(StateError('canceled')), isFalse);
    });

    test(
      'AuthService persists user profile through registered Firestore',
      () async {
        final firestore = FakeFirebaseFirestore();
        GetIt.instance.registerSingleton<FirebaseFirestore>(firestore);
        final user = MockUser();
        when(user.uid).thenReturn('uid-123');
        when(user.email).thenReturn('person@example.com');
        when(user.displayName).thenReturn('Person');

        await AuthService.saveUserToFirestore(user);

        final document = await firestore
            .collection('users')
            .doc('uid-123')
            .get();

        expect(document.data(), containsPair('email', 'person@example.com'));
        expect(document.data(), containsPair('displayName', 'Person'));
        expect(document.data(), containsPair('provider', 'password'));
      },
    );

    testWidgets('auth state is recorded before profile persistence completes', (
      tester,
    ) async {
      final userInformation = UserInformation();
      final firebaseUser = MockUser();
      when(firebaseUser.uid).thenReturn('uid-123');
      when(firebaseUser.email).thenReturn('person@example.com');
      when(firebaseUser.displayName).thenReturn('Person');
      final persistenceRead =
          Completer<DocumentSnapshot<Map<String, dynamic>>>();
      final firestore = MockFirebaseFirestore();
      final users = MockCollectionReference();
      final userDocument = MockDocumentReference();
      final documentSnapshot = MockDocumentSnapshot();
      when(firestore.collection('users')).thenReturn(users);
      when(users.doc('uid-123')).thenReturn(userDocument);
      when(userDocument.get()).thenAnswer((_) => persistenceRead.future);
      when(documentSnapshot.exists).thenReturn(false);
      GetIt.instance.registerSingleton<FirebaseFirestore>(firestore);
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;

      try {
        await pumpWithProviders(
          tester,
          const AuthPage(),
          userInformation: userInformation,
          surfaceSize: const Size(1024, 1800),
        );
        final landing =
            tester
                    .widgetList(
                      find.byWidgetPredicate(
                        (widget) =>
                            widget.runtimeType.toString() == '_AuthLanding',
                      ),
                    )
                    .single
                as dynamic;
        final completion = (landing.onSuccess as Future<void> Function(User))(
          firebaseUser,
        );

        await tester.pumpWidget(const SizedBox.shrink());
        expect(find.byType(AuthPage), findsNothing);
        expect(userInformation.loggedIn, isTrue);
        expect(userInformation.authDecisionMade, isTrue);

        persistenceRead.complete(documentSnapshot);
        await completion;

        expect(userInformation.loggedIn, isTrue);
        expect(userInformation.authDecisionMade, isTrue);
        expect(userInformation.userId, 'uid-123');
        expect(userInformation.email, 'person@example.com');
        expect(userInformation.displayName, 'Person');
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('pending FCM refresh cannot delay authentication success', (
      tester,
    ) async {
      final userInformation = UserInformation();
      final firebaseUser = MockUser();
      when(firebaseUser.uid).thenReturn('uid-123');
      when(firebaseUser.email).thenReturn('person@example.com');
      when(firebaseUser.displayName).thenReturn('Person');
      final firestore = FakeFirebaseFirestore();
      GetIt.instance.registerSingleton<FirebaseFirestore>(firestore);
      final tokenRead = Completer<String?>();
      String? fcmUid;
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      FcmService.debugRequestPermissionOverride = () async =>
          _authorizedNotificationSettings();
      FcmService.debugInitializeLocalNotificationsOverride = () async {};
      FcmService.debugGetCurrentUserIdOverride = () => fcmUid;
      FcmService.debugGetTokenOverride = () async => 'initial-fcm-token';
      FcmService.debugRegisterListenersOverride = () {};
      await FcmService.initialize();
      fcmUid = 'uid-123';
      FcmService.debugGetTokenOverride = () => tokenRead.future;

      try {
        await pumpWithProviders(
          tester,
          const AuthPage(),
          userInformation: userInformation,
          surfaceSize: const Size(1024, 1800),
        );
        final landing =
            tester
                    .widgetList(
                      find.byWidgetPredicate(
                        (widget) =>
                            widget.runtimeType.toString() == '_AuthLanding',
                      ),
                    )
                    .single
                as dynamic;
        var callbackCompleted = false;
        final completion = (landing.onSuccess as Future<void> Function(User))(
          firebaseUser,
        )..then((_) => callbackCompleted = true);

        await tester.pump();

        expect(callbackCompleted, isTrue);
        expect(userInformation.loggedIn, isTrue);
        expect(userInformation.authDecisionMade, isTrue);
        expect(userInformation.userId, 'uid-123');

        tokenRead.complete(null);
        await completion;
      } finally {
        debugDefaultTargetPlatformOverride = null;
        if (!tokenRead.isCompleted) tokenRead.complete(null);
      }
    });

    testWidgets(
      'authentication success should start legacy reminder migration',
      (
        tester,
      ) async {
        final userInformation = UserInformation();
        final firebaseUser = MockUser();
        when(firebaseUser.uid).thenReturn('uid-123');
        when(firebaseUser.email).thenReturn('person@example.com');
        when(firebaseUser.displayName).thenReturn('Person');
        GetIt.instance.registerSingleton<FirebaseFirestore>(
          FakeFirebaseFirestore(),
        );
        final migrationStarted = Completer<UserInformation>();
        FcmScheduledNotificationService
            .debugLegacyDefaultReminderMigrationOverride = (user) {
          migrationStarted.complete(user);
          return Future<void>.value();
        };

        await pumpWithProviders(
          tester,
          const AuthPage(),
          userInformation: userInformation,
          surfaceSize: const Size(1024, 1800),
        );
        final landing =
            tester
                    .widgetList(
                      find.byWidgetPredicate(
                        (widget) =>
                            widget.runtimeType.toString() == '_AuthLanding',
                      ),
                    )
                    .single
                as dynamic;

        await (landing.onSuccess as Future<void> Function(User))(
          firebaseUser,
        );

        expect(await migrationStarted.future, same(userInformation));
        expect(userInformation.loggedIn, isTrue);
        expect(userInformation.authDecisionMade, isTrue);
      },
    );

    testWidgets(
      'notification auth pops while its FCM refresh is still pending',
      (
        tester,
      ) async {
        final userInformation = UserInformation();
        final firebaseUser = MockUser();
        when(firebaseUser.uid).thenReturn('uid-123');
        when(firebaseUser.email).thenReturn('person@example.com');
        when(firebaseUser.displayName).thenReturn('Person');
        GetIt.instance.registerSingleton<FirebaseFirestore>(
          FakeFirebaseFirestore(),
        );
        final tokenRead = Completer<String?>();
        String? fcmUid;
        debugDefaultTargetPlatformOverride = TargetPlatform.android;
        FcmService.debugRequestPermissionOverride = () async =>
            _authorizedNotificationSettings();
        FcmService.debugInitializeLocalNotificationsOverride = () async {};
        FcmService.debugGetCurrentUserIdOverride = () => fcmUid;
        FcmService.debugGetTokenOverride = () async => 'initial-fcm-token';
        FcmService.debugRegisterListenersOverride = () {};
        await FcmService.initialize();
        fcmUid = 'uid-123';
        FcmService.debugGetTokenOverride = () => tokenRead.future;

        try {
          await pumpWithProviders(
            tester,
            const _NotificationAuthLauncher(),
            userInformation: userInformation,
            surfaceSize: const Size(1024, 1800),
          );
          await tester.tap(find.byKey(const Key('open-notification-auth')));
          await tester.pumpAndSettle();

          final landing =
              tester
                      .widgetList(
                        find.byWidgetPredicate(
                          (widget) =>
                              widget.runtimeType.toString() == '_AuthLanding',
                        ),
                      )
                      .single
                  as dynamic;
          final completion = (landing.onSuccess as Future<void> Function(User))(
            firebaseUser,
          );

          await tester.pumpAndSettle();

          expect(find.byType(AuthPage), findsNothing);
          expect(
            find.byKey(const Key('open-notification-auth')),
            findsOneWidget,
          );
          expect(userInformation.loggedIn, isTrue);

          tokenRead.complete(null);
          await completion;
        } finally {
          debugDefaultTargetPlatformOverride = null;
          if (!tokenRead.isCompleted) tokenRead.complete(null);
        }
      },
    );

    testWidgets('onboarding auth supports skip and signup validation', (
      tester,
    ) async {
      final userInformation = UserInformation();
      await pumpWithProviders(
        tester,
        const AuthPage(),
        userInformation: userInformation,
        surfaceSize: const Size(1024, 1800),
      );

      await tester.tap(find.text('Continue without an account'));
      await tester.pump();
      expect(userInformation.authDecisionMade, isTrue);

      await _openEmail(tester);
      await tester.tap(find.widgetWithText(LpButton, 'Sign In'));
      await tester.pump();
      expect(find.text('Sign in with email'), findsOneWidget);
      expect(find.text('Required'), findsNWidgets(2));

      await tester.tap(find.byIcon(PhosphorIcons.arrowLeft));
      await tester.pumpAndSettle();
      expect(find.text('Continue without an account'), findsOneWidget);

      await _openEmail(tester);
      await tester.tap(find.text('Sign Up'));
      await tester.pumpAndSettle();

      expect(find.text('Full name'), findsOneWidget);
      expect(find.text('Confirm password'), findsOneWidget);
      await tester.tap(find.text('Create Account'));
      await tester.pump();
      expect(find.text('Full name'), findsOneWidget);
      expect(find.text('Required'), findsNWidgets(2));

      final fields = find.byType(EditableText);
      await tester.enterText(fields.at(1), 'person@example.com');
      await tester.enterText(fields.at(2), 'secret');
      await tester.enterText(fields.at(3), 'different');
      await tester.tap(find.text('Create Account'));
      await tester.pump();
      expect(find.text("Passwords don't match"), findsOneWidget);

      await tester.enterText(fields.at(2), '123');
      await tester.enterText(fields.at(3), '123');
      await tester.tap(find.text('Create Account'));
      await tester.pump();
      expect(
        find.text('Password must be at least 6 characters'),
        findsOneWidget,
      );
    });

    testWidgets('signup should continue when the display-name update fails', (
      tester,
    ) async {
      final userInformation = UserInformation();
      final user = MockUser();
      final credential = _MockUserCredential();
      when(credential.user).thenReturn(user);
      when(user.uid).thenReturn('uid-123');
      when(user.email).thenReturn('person@example.com');
      when(user.displayName).thenReturn(null);
      when(
        user.updateDisplayName('Person'),
      ).thenThrow(StateError('display-name update failed'));
      GetIt.instance.registerSingleton<FirebaseFirestore>(
        FakeFirebaseFirestore(),
      );
      AuthService.debugSignUpWithEmailOverride = (email, password) async {
        expect(email, 'person@example.com');
        expect(password, 'secret');
        return credential;
      };

      await pumpWithProviders(
        tester,
        const AuthPage(),
        userInformation: userInformation,
        surfaceSize: const Size(1024, 1800),
      );
      await _openEmail(tester);
      await tester.tap(find.text('Sign Up'));
      await tester.pumpAndSettle();

      final fields = find.byType(EditableText);
      await tester.enterText(fields.at(0), 'Person');
      await tester.enterText(fields.at(1), 'person@example.com');
      await tester.enterText(fields.at(2), 'secret');
      await tester.enterText(fields.at(3), 'secret');
      tester
          .widget<LpButton>(
            find.widgetWithText(LpButton, 'Create Account'),
          )
          .onPressed!();
      await tester.pump();
      await tester.pump();

      expect(userInformation.loggedIn, isTrue);
      expect(userInformation.authDecisionMade, isTrue);
      expect(userInformation.userId, 'uid-123');
      verify(user.updateDisplayName('Person')).called(1);
      verifyNever(user.reload());
      expect(
        services.logger.captured,
        contains(
          isA<StateError>().having(
            (error) => error.message,
            'message',
            'display-name update failed',
          ),
        ),
      );
    });

    testWidgets('signup should continue when the profile reload fails', (
      tester,
    ) async {
      final userInformation = UserInformation();
      final user = MockUser();
      final credential = _MockUserCredential();
      when(credential.user).thenReturn(user);
      when(user.uid).thenReturn('uid-456');
      when(user.email).thenReturn('another@example.com');
      when(user.displayName).thenReturn(null);
      when(user.updateDisplayName('Another person')).thenAnswer((_) async {});
      when(user.reload()).thenThrow(StateError('profile reload failed'));
      GetIt.instance.registerSingleton<FirebaseFirestore>(
        FakeFirebaseFirestore(),
      );
      AuthService.debugSignUpWithEmailOverride = (email, password) async {
        expect(email, 'another@example.com');
        expect(password, 'secret');
        return credential;
      };

      await pumpWithProviders(
        tester,
        const AuthPage(),
        userInformation: userInformation,
        surfaceSize: const Size(1024, 1800),
      );
      await _openEmail(tester);
      await tester.tap(find.text('Sign Up'));
      await tester.pumpAndSettle();

      final fields = find.byType(EditableText);
      await tester.enterText(fields.at(0), 'Another person');
      await tester.enterText(fields.at(1), 'another@example.com');
      await tester.enterText(fields.at(2), 'secret');
      await tester.enterText(fields.at(3), 'secret');
      tester
          .widget<LpButton>(
            find.widgetWithText(LpButton, 'Create Account'),
          )
          .onPressed!();
      await tester.pump();
      await tester.pump();

      expect(userInformation.loggedIn, isTrue);
      expect(userInformation.authDecisionMade, isTrue);
      expect(userInformation.userId, 'uid-456');
      verify(user.updateDisplayName('Another person')).called(1);
      verify(user.reload()).called(1);
      expect(
        services.logger.captured,
        contains(
          isA<StateError>().having(
            (error) => error.message,
            'message',
            'profile reload failed',
          ),
        ),
      );
    });

    testWidgets('should report email sign-in failures', (tester) async {
      AuthService.debugSignInWithEmailOverride = (email, password) async {
        expect(email, 'person@example.com');
        expect(password, 'secret');
        throw FirebaseAuthException(code: 'too-many-requests');
      };

      await pumpWithProviders(
        tester,
        const AuthPage(),
        surfaceSize: const Size(1024, 1800),
      );
      await _openEmail(tester);

      final fields = find.byType(EditableText);
      await tester.enterText(fields.at(0), 'person@example.com');
      await tester.enterText(fields.at(1), 'secret');
      await tester.tap(find.widgetWithText(LpButton, 'Sign In'));
      await tester.pumpAndSettle();

      expect(
        services.logger.captured.single,
        isA<FirebaseAuthException>().having(
          (error) => error.code,
          'code',
          'too-many-requests',
        ),
      );
      expect(find.text('An error occurred. Please try again.'), findsOneWidget);
    });

    testWidgets('back stays on the email view while sign-in is pending', (
      tester,
    ) async {
      final pending = Completer<UserCredential>();
      AuthService.debugSignInWithEmailOverride = (_, _) => pending.future;

      await pumpWithProviders(
        tester,
        const AuthPage(),
        surfaceSize: const Size(1024, 1800),
      );
      await _openEmail(tester);
      final fields = find.byType(EditableText);
      await tester.enterText(fields.at(0), 'person@example.com');
      await tester.enterText(fields.at(1), 'secret');
      for (final field in fields.evaluate()) {
        expect((field.widget as EditableText).autocorrect, isFalse);
      }
      await tester.tap(find.widgetWithText(LpButton, 'Sign In'));
      await tester.pump();

      final landing = find.byWidgetPredicate(
        (widget) => widget.runtimeType.toString() == '_AuthLanding',
      );
      await tester.tap(find.byIcon(PhosphorIcons.arrowLeft));
      await tester.pump();
      await tester.binding.handlePopRoute();
      await tester.pump();
      expect(landing, findsNothing);

      pending.completeError(FirebaseAuthException(code: 'wrong-password'));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(PhosphorIcons.arrowLeft));
      await tester.pumpAndSettle();
      expect(landing, findsOneWidget);
    });

    testWidgets('marks the fields for sign-in field errors', (tester) async {
      var code = 'invalid-email';
      AuthService.debugSignInWithEmailOverride = (email, password) async {
        throw FirebaseAuthException(code: code);
      };

      await pumpWithProviders(
        tester,
        const AuthPage(),
        surfaceSize: const Size(1024, 1800),
      );
      await _openEmail(tester);
      final fields = find.byType(EditableText);
      await tester.enterText(fields.at(0), 'person@');
      await tester.enterText(fields.at(1), 'secret');
      await tester.tap(find.widgetWithText(LpButton, 'Sign In'));
      await tester.pumpAndSettle();

      // Sign In closes the keyboard so it can't hide the result.
      expect(tester.testTextInput.isVisible, isFalse);
      expect(find.text('Invalid email address'), findsOneWidget);
      expect(find.byType(LpAlert), findsNothing);
      expect(find.byIcon(PhosphorIconsFill.warning), findsOneWidget);

      await tester.enterText(fields.at(0), 'person@example.com');
      await tester.pump();
      expect(find.text('Invalid email address'), findsNothing);
      expect(find.byIcon(PhosphorIconsFill.warning), findsNothing);

      code = 'wrong-password';
      await tester.tap(find.widgetWithText(LpButton, 'Sign In'));
      await tester.pumpAndSettle();
      expect(find.byType(LpAlert), findsOneWidget);
      expect(find.byIcon(PhosphorIconsFill.warning), findsNWidgets(2));
      // The fields carry no message, so the alert must announce itself.
      final semantics = tester.ensureSemantics();
      await tester.pump();
      expect(
        tester.getSemantics(find.byType(LpAlert)),
        isSemantics(
          label: 'The email/password combination is incorrect',
          isLiveRegion: true,
        ),
      );
      semantics.dispose();

      // Back in a field in error: the x replaces the warning, and clears.
      await tester.tap(fields.at(0));
      await tester.pump();
      expect(find.byIcon(PhosphorIconsFill.xCircle), findsOneWidget);
      expect(find.byIcon(PhosphorIconsFill.warning), findsOneWidget);
      await tester.tap(find.byIcon(PhosphorIconsFill.xCircle));
      await tester.pump();
      expect(tester.widget<EditableText>(fields.at(0)).controller.text, '');
      expect(find.byIcon(PhosphorIconsFill.warning), findsNothing);

      // "Required" replaces the old alert rather than showing under it.
      await tester.tap(find.widgetWithText(LpButton, 'Sign In'));
      await tester.pumpAndSettle();
      expect(find.text('Required'), findsOneWidget);
      expect(find.byType(LpAlert), findsNothing);
    });

    testWidgets('system back on the email view returns to the landing view', (
      tester,
    ) async {
      await pumpWithProviders(
        tester,
        const AuthPage(),
        surfaceSize: const Size(1024, 1800),
      );
      await _openEmail(tester);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('Continue without an account'), findsOneWidget);
      expect(find.byType(AuthPage), findsOneWidget);
    });

    testWidgets('Close from Notifications leaves the auth page', (
      tester,
    ) async {
      await pumpWithProviders(
        tester,
        const _NotificationAuthLauncher(),
        surfaceSize: const Size(1024, 1800),
      );
      await tester.tap(find.byKey(const Key('open-notification-auth')));
      await tester.pumpAndSettle();
      expect(find.text('Continue without an account'), findsNothing);
      await tester.tap(find.widgetWithText(LpButton, 'Cancel'));
      await tester.pumpAndSettle();
      expect(find.byType(AuthPage), findsNothing);
      expect(find.byKey(const Key('open-notification-auth')), findsOneWidget);
    });

    testWidgets('should report email sign-up failures', (tester) async {
      AuthService.debugSignUpWithEmailOverride = (email, password) async {
        expect(email, 'person@example.com');
        expect(password, 'secret');
        throw FirebaseAuthException(code: 'email-already-in-use');
      };

      await pumpWithProviders(
        tester,
        const AuthPage(),
        surfaceSize: const Size(1024, 1800),
      );
      await _openEmail(tester);
      await tester.tap(find.text('Sign Up'));
      await tester.pumpAndSettle();

      final fields = find.byType(EditableText);
      await tester.enterText(fields.at(1), 'person@example.com');
      await tester.enterText(fields.at(2), 'secret');
      await tester.enterText(fields.at(3), 'secret');
      await tester.tap(find.widgetWithText(LpButton, 'Create Account'));
      await tester.pumpAndSettle();

      expect(
        services.logger.captured.single,
        isA<FirebaseAuthException>().having(
          (error) => error.code,
          'code',
          'email-already-in-use',
        ),
      );
      expect(
        find.text('An account with this email already exists'),
        findsOneWidget,
      );
    });

    testWidgets('marks the sign-up email field when it is invalid', (
      tester,
    ) async {
      AuthService.debugSignUpWithEmailOverride = (email, password) async {
        throw FirebaseAuthException(code: 'invalid-email');
      };

      await pumpWithProviders(
        tester,
        const AuthPage(),
        surfaceSize: const Size(1024, 1800),
      );
      await _openEmail(tester);
      await tester.tap(find.text('Sign Up'));
      await tester.pumpAndSettle();

      final fields = find.byType(EditableText);
      await tester.enterText(fields.at(1), 'person@');
      await tester.enterText(fields.at(2), 'secret');
      await tester.enterText(fields.at(3), 'secret');
      await tester.tap(find.widgetWithText(LpButton, 'Create Account'));
      await tester.pumpAndSettle();

      expect(tester.testTextInput.isVisible, isFalse);
      expect(find.text('Invalid email address'), findsOneWidget);
      expect(find.byType(LpAlert), findsNothing);
      expect(find.byIcon(PhosphorIconsFill.warning), findsOneWidget);

      await tester.enterText(fields.at(1), 'person@example.com');
      await tester.pump();
      expect(find.text('Invalid email address'), findsNothing);
      expect(find.byIcon(PhosphorIconsFill.warning), findsNothing);
    });

    testWidgets('the email view keeps Figma 01 - Email Sign In spacing', (
      tester,
    ) async {
      // Figma frame 390x844 minus its 52 status bar (the test has none).
      await pumpWithProviders(
        tester,
        const AuthPage(),
        surfaceSize: const Size(390, 792),
      );
      await _openEmail(tester);
      Rect rect(Finder f) => tester.getRect(f);
      final back = rect(
        find.byWidgetPredicate(
          (widget) => widget.runtimeType.toString() == '_BackButton',
        ),
      );
      final title = rect(find.text('Sign in with email').last);
      final fields = find.byType(LpTextField);
      final email = rect(fields.at(0));
      final password = rect(fields.at(1));
      final button = rect(find.widgetWithText(LpButton, 'Sign In'));

      // Toolbar: 48 button at x 20, y 12; the title 26 below the toolbar.
      expect(back, const Rect.fromLTWH(20, 12, 48, 48));
      expect(title.top - back.bottom, 38);
      expect(title.left, 24);
      expect(email.top - title.bottom, 32);
      expect(password.top - email.bottom, 48);
      expect(button.top - password.bottom, 80);

      // `error` frame: the email message takes 24 of the 48, so the password
      // field stays put, and the alert is 80 below the actions.
      await tester.enterText(find.byType(EditableText).at(0), 'not-an-email');
      await tester.enterText(find.byType(EditableText).at(1), 'secret');
      AuthService.debugSignInWithEmailOverride = (_, _) async =>
          throw FirebaseAuthException(code: 'invalid-email');
      await tester.tap(find.widgetWithText(LpButton, 'Sign In'));
      await tester.pumpAndSettle();
      expect(rect(fields.at(1)).top, password.top);
    });

    testWidgets('a sign-up error scrolls into view on a small phone', (
      tester,
    ) async {
      await pumpWithProviders(
        tester,
        const AuthPage(),
        surfaceSize: const Size(360, 640),
      );
      await _openEmail(tester);
      await tester.tap(find.text('Sign Up'));
      await tester.pumpAndSettle();

      final fields = find.byType(EditableText);
      await tester.enterText(fields.at(1), 'person@example.com');
      await tester.enterText(fields.at(2), 'secret');
      await tester.enterText(fields.at(3), 'different');
      final submit = find.widgetWithText(LpButton, 'Create Account');
      await tester.ensureVisible(submit);
      await tester.pumpAndSettle();
      await tester.tap(submit);
      await tester.pumpAndSettle();

      final Rect alert = tester.getRect(find.byType(LpAlert));
      expect(alert.top, greaterThanOrEqualTo(0));
      expect(alert.bottom, lessThanOrEqualTo(640));
    });

    testWidgets('should report social sign-in failures', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      try {
        AuthService.debugGoogleSignInServerClientIdOverride =
            'server-client.apps.googleusercontent.com';
        AuthService.debugGoogleSignInStarterOverride =
            ({required serverClientId, clientId}) async {
              throw StateError('google sign-in failed');
            };

        await pumpWithProviders(
          tester,
          const AuthPage(),
          surfaceSize: const Size(1024, 1800),
        );
        await tester.tap(find.text('Continue with Google'));
        await tester.pumpAndSettle();

        expect(
          services.logger.captured.single,
          isA<StateError>().having(
            (error) => error.message,
            'message',
            'google sign-in failed',
          ),
        );
        expect(
          find.text('An error occurred. Please try again.'),
          findsOneWidget,
        );
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    for (final language in ['en', 'he', 'ar']) {
      for (final code in [
        GoogleSignInExceptionCode.canceled,
        GoogleSignInExceptionCode.interrupted,
        GoogleSignInExceptionCode.uiUnavailable,
        GoogleSignInExceptionCode.clientConfigurationError,
        GoogleSignInExceptionCode.unknownError,
      ]) {
        testWidgets('should handle $code with $language feedback', (
          tester,
        ) async {
          debugDefaultTargetPlatformOverride = TargetPlatform.android;
          try {
            AuthService.debugGoogleSignInServerClientIdOverride =
                'server-client';
            final failure = GoogleSignInException(
              code: code,
              description: code == GoogleSignInExceptionCode.unknownError
                  ? 'No credential available: no eligible account'
                  : null,
            );
            AuthService.debugGoogleSignInStarterOverride = ({
              required serverClientId,
              clientId,
            }) async => throw failure;
            final locale = Locale(language);
            final strings = await AppLocalizations.delegate.load(locale);

            await pumpWithProviders(
              tester,
              const AuthPage(),
              locale: locale,
              surfaceSize: const Size(1024, 1800),
            );
            await tester.tap(find.text(strings.authGoogleButton));
            await tester.pumpAndSettle();

            final message = switch (code) {
              GoogleSignInExceptionCode.canceled => null,
              GoogleSignInExceptionCode.interrupted =>
                strings.authErrorGoogleInterrupted,
              GoogleSignInExceptionCode.uiUnavailable =>
                strings.authErrorGoogleUiUnavailable,
              _ => strings.authErrorGeneric,
            };
            if (message != null) {
              expect(find.text(message), findsOneWidget);
            }
            if (message == strings.authErrorGeneric) {
              expect(services.logger.captured, [same(failure)]);
            } else if (code == GoogleSignInExceptionCode.canceled) {
              expect(services.logger.captured, isEmpty);
              expect(find.text(strings.authErrorGeneric), findsNothing);
            } else {
              expect(services.logger.captured, isEmpty);
              expect(find.text(strings.authErrorGeneric), findsNothing);
            }
            final button = tester.widget<LpButton>(
              find.ancestor(
                of: find.text(strings.authGoogleButton),
                matching: find.byType(LpButton),
              ),
            );
            expect(button.onPressed, isNotNull);
          } finally {
            debugDefaultTargetPlatformOverride = null;
          }
        });
      }
    }

    for (final language in ['en', 'he', 'ar']) {
      testWidgets(
        'should show conditional cleanup retry guidance in $language',
        (
          tester,
        ) async {
          debugDefaultTargetPlatformOverride = TargetPlatform.android;
          try {
            AuthService.debugGoogleSignInServerClientIdOverride =
                'server-client';
            AuthService.debugGoogleSignInStarterOverride =
                ({
                  required serverClientId,
                  clientId,
                }) async => throw const GoogleSignInAborted(
                  GoogleSignInAbortReason.cleanupPending,
                );
            final locale = Locale(language);
            final strings = await AppLocalizations.delegate.load(locale);
            final expectedScript = switch (language) {
              'he' => RegExp(r'[֐-׿]'),
              'ar' => RegExp(r'[؀-ۿ]'),
              _ => RegExp(r'Try again shortly'),
            };
            expect(
              strings.authErrorGoogleCleanupPending,
              matches(expectedScript),
            );
            expect(strings.authErrorGoogleCleanupPending, isNot(contains('?')));
            await pumpWithProviders(
              tester,
              const AuthPage(),
              locale: locale,
              surfaceSize: const Size(1024, 1800),
            );
            await tester.tap(find.text(strings.authGoogleButton));
            await tester.pumpAndSettle();
            expect(
              find.text(strings.authErrorGoogleCleanupPending),
              findsOneWidget,
            );
            expect(find.text(strings.authErrorGeneric), findsNothing);
            expect(services.logger.captured, isEmpty);
            final button = tester.widget<LpButton>(
              find.ancestor(
                of: find.text(strings.authGoogleButton),
                matching: find.byType(LpButton),
              ),
            );
            expect(button.onPressed, isNotNull);
          } finally {
            debugDefaultTargetPlatformOverride = null;
          }
        },
      );
    }

    testWidgets('should report password-reset failures', (tester) async {
      AuthService.debugSendPasswordResetOverride = (email) async {
        expect(email, 'person@example.com');
        throw FirebaseAuthException(code: 'too-many-requests');
      };

      await pumpWithProviders(
        tester,
        const AuthPage(),
        surfaceSize: const Size(1024, 1800),
      );
      await _openEmail(tester);
      await tester.tap(find.text('Forgot password?'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'person@example.com');
      await tester.tap(find.text('Send Reset Link'));
      await tester.pumpAndSettle();

      expect(
        services.logger.captured.single,
        isA<FirebaseAuthException>().having(
          (error) => error.code,
          'code',
          'too-many-requests',
        ),
      );
      expect(find.text('An error occurred. Please try again.'), findsOneWidget);
    });

    testWidgets('forgot-password navigation renders the reset form', (
      tester,
    ) async {
      await pumpWithProviders(
        tester,
        const AuthPage(),
        surfaceSize: const Size(1024, 1800),
      );
      await _openEmail(tester);

      await tester.tap(find.text('Forgot password?'));
      await tester.pumpAndSettle();

      expect(find.byType(ForgotPasswordPage), findsOneWidget);
      expect(find.text('Reset Password'), findsOneWidget);
      expect(find.text('Enter your email address'), findsOneWidget);
      expect(find.text('Send Reset Link'), findsOneWidget);

      await tester.tap(find.text('Send Reset Link'));
      await tester.pump();
      expect(find.text('Invalid email address'), findsOneWidget);
    });

    testWidgets(
      'unsupported platforms hide the social section on the landing view',
      (tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.windows;
        try {
          await pumpWithProviders(
            tester,
            const AuthPage(),
            surfaceSize: const Size(1024, 1800),
          );

          _expectNoSocialSection();
        } finally {
          debugDefaultTargetPlatformOverride = null;
        }
      },
    );

    testWidgets(
      'Android hides the social section when Google is not configured',
      (tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.android;
        AuthService.debugGoogleSignInServerClientIdOverride = '';
        AuthService.debugAppleSignInEnabledOverride = false;
        try {
          await pumpWithProviders(
            tester,
            const AuthPage(),
            surfaceSize: const Size(1024, 1800),
          );

          _expectNoSocialSection();
        } finally {
          AuthService.debugGoogleSignInServerClientIdOverride = null;
          AuthService.debugAppleSignInEnabledOverride = null;
          debugDefaultTargetPlatformOverride = null;
        }
      },
    );

    testWidgets('Android shows only configured Google on the landing view', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      AuthService.debugGoogleSignInServerClientIdOverride =
          'test-server-client-id.apps.googleusercontent.com';
      try {
        await pumpWithProviders(
          tester,
          const AuthPage(),
          surfaceSize: const Size(1024, 1800),
        );

        _expectGoogleOnly();
      } finally {
        AuthService.debugGoogleSignInServerClientIdOverride = null;
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('iOS hides the social section when Apple is not enabled', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      AuthService.debugGoogleSignInServerClientIdOverride = '';
      AuthService.debugAppleSignInEnabledOverride = false;
      try {
        await pumpWithProviders(
          tester,
          const AuthPage(),
          surfaceSize: const Size(1024, 1800),
        );

        _expectNoSocialSection();
      } finally {
        AuthService.debugAppleSignInEnabledOverride = null;
        AuthService.debugGoogleSignInServerClientIdOverride = null;
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('iOS shows only Apple when its build capability is enabled', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      AuthService.debugAppleSignInEnabledOverride = true;
      try {
        await pumpWithProviders(
          tester,
          const AuthPage(),
          surfaceSize: const Size(1024, 1800),
        );

        _expectAppleOnly();
      } finally {
        AuthService.debugAppleSignInEnabledOverride = null;
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('iOS shows configured Google on the landing view', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      AuthService.debugGoogleSignInServerClientIdOverride =
          'test-server-client-id.apps.googleusercontent.com';
      AuthService.debugGoogleSignInIosClientIdOverride =
          'test-ios-client-id.apps.googleusercontent.com';
      AuthService.debugFirebaseIosClientIdOverride =
          'test-ios-client-id.apps.googleusercontent.com';
      AuthService.debugFirebaseIosBundleIdOverride =
          'com.clubhouse.livingpositively';
      try {
        await pumpWithProviders(
          tester,
          const AuthPage(),
          surfaceSize: const Size(1024, 1800),
        );

        _expectGoogleOnly();
      } finally {
        AuthService.debugGoogleSignInServerClientIdOverride = null;
        AuthService.debugGoogleSignInIosClientIdOverride = null;
        AuthService.debugFirebaseIosClientIdOverride = null;
        AuthService.debugFirebaseIosBundleIdOverride = null;
        debugDefaultTargetPlatformOverride = null;
      }
    });
  });
}

Future<void> _openEmail(WidgetTester tester) async {
  await tester.tap(find.text('Sign in with email'));
  await tester.pumpAndSettle();
}

void _expectNoSocialSection() {
  expect(find.text('Sign in with email'), findsOneWidget);
  expect(find.text('Continue with Google'), findsNothing);
  expect(find.text('Continue with Apple'), findsNothing);
}

void _expectGoogleOnly() {
  expect(find.text('Continue with Google'), findsOneWidget);
  expect(find.text('Continue with Apple'), findsNothing);
}

void _expectAppleOnly() {
  expect(find.text('Continue with Google'), findsNothing);
  expect(find.text('Continue with Apple'), findsOneWidget);
}

class _NotificationAuthLauncher extends StatelessWidget {
  const _NotificationAuthLauncher();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: TextButton(
        key: const Key('open-notification-auth'),
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const AuthPage(fromNotifications: true),
            ),
          );
        },
        child: const Text('Open authentication'),
      ),
    );
  }
}

final class _MockUserCredential extends Mock implements UserCredential {}

NotificationSettings _authorizedNotificationSettings() {
  return const NotificationSettings(
    alert: AppleNotificationSetting.enabled,
    announcement: AppleNotificationSetting.disabled,
    authorizationStatus: AuthorizationStatus.authorized,
    badge: AppleNotificationSetting.enabled,
    carPlay: AppleNotificationSetting.disabled,
    criticalAlert: AppleNotificationSetting.disabled,
    lockScreen: AppleNotificationSetting.enabled,
    notificationCenter: AppleNotificationSetting.enabled,
    showPreviews: AppleShowPreviewSetting.always,
    sound: AppleNotificationSetting.enabled,
    timeSensitive: AppleNotificationSetting.disabled,
    providesAppNotificationSettings: AppleNotificationSetting.disabled,
  );
}
