import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mazilon/features/auth/data/account_deletion_repository.dart';
import 'package:mazilon/features/auth/data/auth_repository.dart';
import 'package:mazilon/features/user_settings/ui/account_details_view_model.dart';
import 'package:mazilon/l10n/app_localizations.dart';
import 'package:mazilon/pages/account_details_page.dart';
import 'package:mazilon/util/userInformation.dart';
import 'package:mockito/mockito.dart' hide Fake;

import '../Firebase/firebase_auth_service_test.mocks.dart';
import '../helpers/widget_test_scaffold.dart';

class _Provider extends Fake implements UserInfo {
  _Provider(this.providerId);

  @override
  final String providerId;
}

class _AppleInfo extends Fake implements AdditionalUserInfo {
  @override
  String get authorizationCode => 'one-use-code';
}

class _GoogleAccount extends Fake implements GoogleSignInAccount {
  @override
  GoogleSignInAuthentication get authentication =>
      GoogleSignInAuthentication(idToken: 'test-id-token');
}

class _Deletion extends Fake implements AccountDeletionRepository {
  int submissions = 0;
  String? submittedCode;
  late final response = Completer<DeletionStatus>();
  DeletionStatus checked = DeletionStatus.pending;

  @override
  Future<DeletionStatus> submit(User user, {String? appleCode}) {
    submissions++;
    submittedCode = appleCode;
    return response.future;
  }

  @override
  Future<DeletionStatus> retry(User user, {bool appleRevoked = false}) async {
    submissions++;
    return checked;
  }

  @override
  Future<String?> pendingUid() async => null;
}

Future<void> _tap(WidgetTester tester, String label) async {
  final button = find.text(label);
  await tester.ensureVisible(button);
  await tester.pumpAndSettle();
  await tester.tap(button);
  await tester.pumpAndSettle();
}

void main() {
  group('AccountDetailsPage', () {
    late MockFirebaseAuth auth;
    late MockUser user;
    late MockUserCredential result;
    late UserInformation info;
    late _Deletion repo;
    late List<String> cleaned;
    late bool done;
    late bool failCleanup;
    late AccountDetailsViewModel model;

    setUp(() {
      registerTestServices();
      auth = MockFirebaseAuth();
      GetIt.instance.registerSingleton<FirebaseAuth>(auth);
      user = MockUser();
      result = MockUserCredential();
      when(auth.currentUser).thenReturn(user);
      when(user.uid).thenReturn('original');
      when(user.email).thenReturn('person@example.com');
      when(user.providerData).thenReturn([_Provider('password')]);
      when(user.reauthenticateWithCredential(any))
          .thenAnswer((_) async => result);
      when(result.user).thenReturn(user);
      info = UserInformation()
        ..userId = 'original'
        ..loggedIn = true;
      repo = _Deletion();
      done = false;
      failCleanup = false;
      cleaned = [];
      model = AccountDetailsViewModel(
        info,
        repository: repo,
        cleanup: (_, uid) async {
          if (failCleanup) throw StateError('Interrupted');
          cleaned.add(uid);
        },
      );
    });

    tearDown(() {
      resetTestServices();
      AuthService.debugAppleSignInEnabledOverride = null;
      AuthService.debugGoogleSignInServerClientIdOverride = null;
      AuthService.debugGoogleSignInStarterOverride = null;
      debugDefaultTargetPlatformOverride = null;
    });

    Future<AppLocalizations> open(
      WidgetTester tester, [
      String locale = 'en',
    ]) async {
      await pumpWithProviders(
        tester,
        const Scaffold(),
        locale: Locale(locale),
        surfaceSize: const Size(360, 700),
        userInformation: info,
        ignoreOverflow: false,
      );
      final context = tester.element(find.byType(Scaffold));
      final page = AccountDetailsPage(
        createModel: () => model,
        onDone: () => done = true,
      );
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
      await tester.pumpAndSettle();
      return AppLocalizations.of(context)!;
    }

    Future<void> verifyPassword(WidgetTester tester) async {
      await open(tester);
      await _tap(tester, 'Delete account');
      await tester.enterText(find.byType(EditableText), 'password');
      await _tap(tester, 'Verify identity');
    }

    for (final locale in ['en', 'he', 'ar']) {
      testWidgets(
        'should warn and allow leaving before verification ($locale)',
        (tester) async {
          final strings = await open(tester, locale);
          expect(find.text('person@example.com'), findsOneWidget);
          await _tap(tester, strings.deleteAccount);
          expect(find.text(strings.deletionWarning), findsOneWidget);
          expect(find.text(strings.deletionCopies), findsOneWidget);
          expect(find.text(strings.deletionTiming), findsOneWidget);
          expect(find.text(strings.deletionConfirmAction), findsNothing);
          await _tap(tester, strings.deletionBack);
          expect(find.byType(AccountDetailsPage), findsNothing);
          verifyNever(user.reauthenticateWithCredential(any));
          expect(repo.submissions, 0);
          expect(cleaned, isEmpty);
        },
      );
    }

    testWidgets('should hide deletion from a guest', (tester) async {
      info.loggedIn = false;
      await open(tester);
      expect(find.text('Delete account'), findsNothing);
      expect(find.text('person@example.com'), findsNothing);
    });

    testWidgets('should let a verified user cancel without deleting', (
      tester,
    ) async {
      await verifyPassword(tester);
      expect(find.text('Delete permanently'), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(AccountDetailsPage), findsNothing);
      expect(repo.submissions, 0);
      expect(cleaned, isEmpty);
    });

    testWidgets('should reject a mismatched provider result', (tester) async {
      final other = MockUser();
      when(other.uid).thenReturn('other');
      when(result.user).thenReturn(other);
      await verifyPassword(tester);
      expect(model.step, DeletionStep.verificationFailed);
      expect(find.text('Delete permanently'), findsNothing);
      expect(repo.submissions, 0);
    });

    testWidgets('should reject a session change after verification', (
      tester,
    ) async {
      await verifyPassword(tester);
      when(auth.currentUser).thenReturn(null);
      await _tap(tester, 'Delete permanently');
      expect(repo.submissions, 0);
      expect(cleaned, isEmpty);
    });

    testWidgets(
      'should retry a lost response before erasing',
      (tester) async {
        await verifyPassword(tester);
        final submit = model.confirm();
        await model.confirm();
        expect(repo.submissions, 1);
        repo.response.complete(DeletionStatus.unknown);
        await submit;
        await tester.pumpAndSettle();
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(find.text('Retry deletion'), findsOneWidget);
        expect(find.text('Done'), findsNothing);
        expect(cleaned, isEmpty);
        await _tap(tester, 'Retry deletion');
        expect(cleaned, ['original']);
        expect(model.step, DeletionStep.pending);
        expect(cleaned, ['original']);
        expect(repo.submissions, 2);
        await _tap(tester, 'Done');
        expect(done, isTrue);
      },
    );

    test('recovery verification cannot leave an unresolved request', () async {
      final recovery = AccountDetailsViewModel(
        info,
        repository: repo,
        recoveryUid: 'original',
      );
      expect(recovery.step, DeletionStep.unknown);
      await recovery.check();
      expect(recovery.step, DeletionStep.verify);
      expect(recovery.canPop, isFalse);
      recovery.returnToUncertain();
      expect(recovery.step, DeletionStep.unknown);
      expect(cleaned, isEmpty);
      recovery.dispose();
    });

    testWidgets('back during recovery returns to unresolved request', (
      tester,
    ) async {
      model = AccountDetailsViewModel(
        info,
        repository: repo,
        recoveryUid: 'original',
      );
      await open(tester);
      await _tap(tester, 'Retry deletion');
      expect(model.step, DeletionStep.verify);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(model.step, DeletionStep.verify);
      await _tap(tester, 'Go back');
      expect(model.step, DeletionStep.unknown);
      expect(find.text('Contact support'), findsOneWidget);
    });

    testWidgets('should retry interrupted cleanup without a new request', (
      tester,
    ) async {
      await verifyPassword(tester);
      failCleanup = true;
      repo.response.complete(DeletionStatus.pending);
      await _tap(tester, 'Delete permanently');
      expect(model.step, DeletionStep.cleanupFailed);
      failCleanup = false;
      await _tap(tester, 'Try again');
      expect(cleaned, ['original']);
      expect(repo.submissions, 1);
    });

    testWidgets('should require new proof after rejection', (tester) async {
      await verifyPassword(tester);
      repo.response.complete(DeletionStatus.none);
      await _tap(tester, 'Delete permanently');
      expect(model.step, DeletionStep.rejected);
      expect(find.text('Verify identity'), findsOneWidget);
      expect(find.text('Delete permanently'), findsNothing);
      await model.confirm();
      expect(repo.submissions, 1);
      expect(cleaned, isEmpty);
    });

    test(
      'should use the Google picker to reauthenticate the active UID',
      () async {
        debugDefaultTargetPlatformOverride = TargetPlatform.android;
        AuthService.debugGoogleSignInServerClientIdOverride = 'server';
        AuthService.debugGoogleSignInStarterOverride = ({
          required serverClientId,
          clientId,
        }) async => _GoogleAccount();
        when(user.providerData).thenReturn([_Provider('google.com')]);
        model.begin();
        await model.verify('');
        verify(user.reauthenticateWithCredential(any)).called(1);
        verifyNever(auth.signInWithCredential(any));
        expect(model.step, DeletionStep.confirm);
        expect(repo.submissions, 0);
      },
    );

    test(
      'should not sign in or submit if the Google picker is cancelled',
      () async {
        debugDefaultTargetPlatformOverride = TargetPlatform.android;
        AuthService.debugGoogleSignInServerClientIdOverride = 'server';
        AuthService.debugGoogleSignInStarterOverride = ({
          required serverClientId,
          clientId,
        }) async => null;
        when(user.providerData).thenReturn([_Provider('google.com')]);
        model.begin();
        await model.verify('');
        expect(model.step, DeletionStep.verificationFailed);
        verifyNever(user.reauthenticateWithCredential(any));
        verifyNever(auth.signInWithCredential(any));
        expect(repo.submissions, 0);
      },
    );

    testWidgets('Apple-only accounts can reach support on Android', (
      tester,
    ) async {
      when(user.providerData).thenReturn([_Provider('apple.com')]);
      final strings = await open(tester);
      expect(find.text(strings.deletionAppleRecovery), findsOneWidget);
      expect(find.text(strings.deletionContactSupport), findsOneWidget);
      expect(repo.submissions, 0);
    });

    testWidgets('Apple recovery stays available after failed verification', (
      tester,
    ) async {
      when(user.providerData)
          .thenReturn([_Provider('apple.com'), _Provider('password')]);
      final strings = await open(tester);
      await _tap(tester, strings.deleteAccount);
      expect(find.text(strings.deletionContactSupport), findsOneWidget);
      await _tap(tester, strings.deletionVerify);
      expect(model.step, DeletionStep.verificationFailed);
      expect(find.text(strings.deletionContactSupport), findsOneWidget);
      expect(repo.submissions, 0);
    });

    for (final method in ['password', 'google.com']) {
      testWidgets('Android verifies $method for linked Apple recovery', (
        tester,
      ) async {
        AuthService.debugGoogleSignInServerClientIdOverride = 'server';
        AuthService.debugGoogleSignInStarterOverride = ({
          required serverClientId,
          clientId,
        }) async => _GoogleAccount();
        when(user.providerData)
            .thenReturn([_Provider('apple.com'), _Provider(method)]);
        final strings = await open(tester);
        await _tap(tester, strings.deleteAccount);
        if (method == 'password') {
          await tester.enterText(find.byType(EditableText), 'password');
          await _tap(tester, strings.deletionVerify);
        } else {
          await _tap(tester, strings.authGoogleButton);
        }
        verify(user.reauthenticateWithCredential(any)).called(1);
        expect(model.step, DeletionStep.appleRecovery);
        expect(find.text(strings.deletionContactSupport), findsOneWidget);
        expect(find.text(strings.deletionConfirmAction), findsNothing);
        await model.confirm();
        expect(repo.submissions, 0);
        expect(cleaned, isEmpty);
      });
    }

    test(
      'a rejected Apple deletion requires fresh proof and preserves data',
      () async {
        debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
        AuthService.debugAppleSignInEnabledOverride = true;
        when(user.providerData).thenReturn([_Provider('apple.com')]);
        when(user.reauthenticateWithProvider(any))
            .thenAnswer((_) async => result);
        when(result.additionalUserInfo).thenReturn(_AppleInfo());
        repo.response.complete(DeletionStatus.none);
        model.begin();
        await model.verify('');
        await model.confirm();
        expect(model.step, DeletionStep.rejected);
        expect(repo.submissions, 1);
        await model.confirm();
        expect(repo.submissions, 1);
        expect(repo.submittedCode, 'one-use-code');
        expect(cleaned, isEmpty);
      },
    );

    test(
      'should require a fresh Apple code even with linked password',
      () async {
        debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
        AuthService.debugAppleSignInEnabledOverride = true;
        when(user.providerData)
            .thenReturn([_Provider('password'), _Provider('apple.com')]);
        when(user.reauthenticateWithProvider(any))
            .thenAnswer((_) async => result);
        model.begin();
        await model.verify('');
        expect(model.step, DeletionStep.verificationFailed);
        when(result.additionalUserInfo).thenReturn(_AppleInfo());
        await model.verify('');
        expect(model.step, DeletionStep.confirm);
        verifyNever(auth.revokeTokenWithAuthorizationCode(any));
        verifyNever(user.reauthenticateWithCredential(any));
        repo.response.complete(DeletionStatus.pending);
        await model.confirm();
        expect(repo.submittedCode, 'one-use-code');
        expect(cleaned, ['original']);
      },
    );
  });
}
