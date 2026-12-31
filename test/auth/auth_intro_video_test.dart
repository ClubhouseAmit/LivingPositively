// Who gets the onboarding intro video after the login screen (issue 476).
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mazilon/design_system/widgets/lp_button.dart';
import 'package:mazilon/features/auth/data/auth_repository.dart';
import 'package:mazilon/features/intro_video/data/intro_video_models.dart';
import 'package:mazilon/features/intro_video/data/intro_video_repository.dart';
import 'package:mazilon/features/notifications/data/fcm_scheduled_notification_service.dart';
import 'package:mazilon/features/notifications/data/fcm_service.dart';
import 'package:mazilon/pages/auth_page.dart';
import 'package:mazilon/util/appInformation.dart';
import 'package:mazilon/util/userInformation.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/widget_test_scaffold.dart';

class _User extends Mock implements User {}

class _Credential extends Mock implements UserCredential {}

class _Auth extends Mock implements FirebaseAuth {}

class _GoogleAccount extends Fake implements GoogleSignInAccount {
  @override
  GoogleSignInAuthentication get authentication =>
      const GoogleSignInAuthentication(idToken: 'google-id-token');
}

void main() {
  late IntroVideoRepository introVideo;
  late UserInformation userInformation;

  setUpAll(
    () => registerFallbackValue(GoogleAuthProvider.credential(idToken: '')),
  );

  setUp(() async {
    final services = registerTestServices();
    introVideo = IntroVideoRepository(services.memory);
    await introVideo.hydrate();
    GetIt.instance
      ..registerSingleton<IntroVideoRepository>(introVideo)
      ..registerSingleton<FirebaseFirestore>(FakeFirebaseFirestore());
    FcmService.resetForTesting();
    FcmScheduledNotificationService.resetForTesting();
    userInformation = UserInformation();
  });

  tearDown(() async {
    AuthService.debugGoogleSignInServerClientIdOverride = null;
    AuthService.debugGoogleSignInStarterOverride = null;
    AuthService.debugSignUpWithEmailOverride = null;
    AuthService.debugSignInWithEmailOverride = null;
    FcmService.resetForTesting();
    FcmScheduledNotificationService.resetForTesting();
    await GetIt.instance.reset();
  });

  UserCredential credential({bool? isNewUser}) {
    final user = _User();
    when(() => user.uid).thenReturn('uid-1');
    when(() => user.email).thenReturn('person@example.com');
    when(() => user.displayName).thenReturn('Person');
    when(() => user.isAnonymous).thenReturn(false);
    when(() => user.providerData).thenReturn([]);
    when(() => user.updateDisplayName(any())).thenAnswer((_) async {});
    when(user.reload).thenAnswer((_) async {});
    final result = _Credential();
    when(() => result.user).thenReturn(user);
    when(() => result.additionalUserInfo).thenReturn(
      isNewUser == null ? null : AdditionalUserInfo(isNewUser: isNewUser),
    );
    return result;
  }

  Future<void> open(WidgetTester tester, {AppInformation? app}) =>
      pumpWithProviders(
        tester,
        const AuthPage(),
        userInformation: userInformation,
        appInformation: app,
        surfaceSize: const Size(1024, 1800),
      );

  Future<void> openEmail(WidgetTester tester) async {
    await tester.tap(find.text('Sign in with email'));
    await tester.pumpAndSettle();
  }

  testWidgets('Skip Auth shows the step', (tester) async {
    await open(tester);
    await tester.tap(find.text('Continue without an account'));
    await tester.pump();
    expect(userInformation.authDecisionMade, isTrue);
    expect(introVideo.stepPending, isTrue);
  });

  testWidgets('the remote switch bypasses the step for good', (tester) async {
    final app = AppInformation()
      ..introVideo = const IntroVideoConfig(onboardingEnabled: false);
    await open(tester, app: app);
    await tester.tap(find.text('Continue without an account'));
    await tester.pump();
    expect(introVideo.stepPending, isFalse);

    app.introVideo = const IntroVideoConfig();
    await tester.tap(find.text('Continue without an account'));
    await tester.pump();
    expect(introVideo.stepPending, isFalse);
  });

  testWidgets('a new email account shows the step', (tester) async {
    AuthService.debugSignUpWithEmailOverride = (_, _) async => credential();
    await open(tester);
    await openEmail(tester);
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();
    final fields = find.byType(EditableText);
    await tester.enterText(fields.at(0), 'Person');
    await tester.enterText(fields.at(1), 'person@example.com');
    await tester.enterText(fields.at(2), 'secret');
    await tester.enterText(fields.at(3), 'secret');
    await tester.tap(find.widgetWithText(LpButton, 'Create Account'));
    await tester.pumpAndSettle();
    expect(userInformation.authDecisionMade, isTrue);
    expect(introVideo.stepPending, isTrue);
  });

  testWidgets('logging in with email uses up the chance without the step', (
    tester,
  ) async {
    AuthService.debugSignInWithEmailOverride = (_, _) async => credential();
    await open(tester);
    await openEmail(tester);
    final fields = find.byType(EditableText);
    await tester.enterText(fields.at(0), 'person@example.com');
    await tester.enterText(fields.at(1), 'secret');
    await tester.tap(find.widgetWithText(LpButton, 'Sign In'));
    await tester.pumpAndSettle();
    expect(userInformation.authDecisionMade, isTrue);
    expect(introVideo.stepPending, isFalse);

    introVideo.passLogin(showStep: true);
    expect(introVideo.stepPending, isFalse);
  });

  for (final (isNewUser, shown) in [
    (true, true),
    (false, false),
    (null, false),
  ]) {
    testWidgets('Google sign-in with isNewUser=$isNewUser → step $shown', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      try {
        AuthService.debugGoogleSignInServerClientIdOverride = 'server-client';
        AuthService.debugGoogleSignInStarterOverride = ({
          required serverClientId,
          clientId,
        }) async => _GoogleAccount();
        final auth = _Auth();
        final result = credential(isNewUser: isNewUser);
        when(
          () => auth.signInWithCredential(any()),
        ).thenAnswer((_) async => result);
        GetIt.instance.registerSingleton<FirebaseAuth>(auth);
        await open(tester);
        await tester.tap(find.text('Continue with Google'));
        await tester.pumpAndSettle();
        expect(userInformation.authDecisionMade, isTrue);
        expect(introVideo.stepPending, shown);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });
  }
}
