import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart' hide Text;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:lp_phosphor/lp_phosphor.dart';
import 'package:mazilon/design_system/tokens/button_sizes.dart';
import 'package:mazilon/design_system/tokens/color_tokens.dart';
import 'package:mazilon/design_system/tokens/spacing.dart';
import 'package:mazilon/design_system/widgets/lp_alert.dart';
import 'package:mazilon/design_system/widgets/lp_button.dart';
import 'package:mazilon/design_system/widgets/lp_text_field.dart';
import 'package:mazilon/design_system/widgets/text.dart';
import 'package:mazilon/features/auth/data/auth_repository.dart';
import 'package:mazilon/features/auth/data/google_auth_models.dart';
import 'package:mazilon/features/auth/ui/auth_error_reporting.dart';
import 'package:mazilon/features/intro_video/data/intro_video_repository.dart';
import 'package:mazilon/features/notifications/data/fcm_scheduled_notification_service.dart';
import 'package:mazilon/features/notifications/data/fcm_service.dart';
import 'package:mazilon/features/shell/ui/LP_extended_state.dart';
import 'package:mazilon/features/shell/ui/directional_widgets.dart';
import 'package:mazilon/features/user_settings/ui/account_deletion_gate.dart';
import 'package:mazilon/l10n/app_localizations.dart';
import 'package:mazilon/pages/forgot_password_page.dart';
import 'package:mazilon/util/appInformation.dart';
import 'package:mazilon/util/userInformation.dart';
import 'package:provider/provider.dart';

part '../features/auth/ui/auth_login_form.dart';
part '../features/auth/ui/auth_signup_form.dart';
part '../features/auth/ui/auth_form_widgets.dart';
part '../features/auth/ui/auth_landing.dart';

@visibleForTesting
bool isSocialSignInCancellation(Object error) =>
    error is FirebaseAuthException &&
    (error.code == 'canceled' || error.code == 'web-context-canceled');

/// Not knowing whether the account is new counts as an existing one.
typedef _AuthSuccess = Future<void> Function(User user, {bool isNewUser});

// ─── Shared mixin ─────────────────────────────────────────────────────────────

mixin _SocialSignIn<T extends StatefulWidget> on LPExtendedState<T> {
  _AuthSuccess get _socialSuccessCallback;
  void _setSocialLoading(bool v);
  void _setSocialError(String? msg);

  String? _googleSignInRetryMessage(Object error) => switch (error) {
    GoogleSignInInitializationFailure() => appLocale.authErrorGoogleRestart,
    GoogleSignInAborted(outcome: GoogleSignInAbortReason.cleanupPending) =>
      appLocale.authErrorGoogleCleanupPending,
    GoogleSignInException(code: GoogleSignInExceptionCode.interrupted) =>
      appLocale.authErrorGoogleInterrupted,
    GoogleSignInException(code: GoogleSignInExceptionCode.uiUnavailable) =>
      appLocale.authErrorGoogleUiUnavailable,
    _ => null,
  };

  Future<void> _runSocialSignIn(
    Future<UserCredential?> Function() signIn,
    String providerName,
  ) async {
    _setSocialLoading(true);
    _setSocialError(null);
    try {
      final result = await signIn();
      if (result == null) {
        return;
      }
      final user = result.user ?? AuthService.currentUser;
      if (user == null) {
        throw StateError(
          '$providerName authentication completed without a user.',
        );
      }
      final isNewUser = result.additionalUserInfo?.isNewUser ?? false;
      await _socialSuccessCallback(user, isNewUser: isNewUser);
    } catch (error, stackTrace) {
      if (isSocialSignInCancellation(error)) {
        return;
      }
      final retryMessage = _googleSignInRetryMessage(error);
      if (retryMessage == null || error is GoogleSignInInitializationFailure) {
        await reportAuthenticationError(error, stackTrace);
      }
      if (mounted) {
        _setSocialError(retryMessage ?? appLocale.authErrorGeneric);
      }
    } finally {
      if (mounted) _setSocialLoading(false);
    }
  }

  Future<void> _signInWithGoogle() =>
      _runSocialSignIn(AuthService.signInWithGoogle, 'Google');

  Future<void> _signInWithApple() =>
      _runSocialSignIn(AuthService.signInWithApple, 'Apple');
}

String _resolveError(AppLocalizations appLocale, String? key) => switch (key) {
  'authErrorInvalidEmail' => appLocale.authErrorInvalidEmail,
  'authErrorWeakPassword' => appLocale.authErrorWeakPassword,
  'authErrorUserNotFound' => appLocale.authErrorUserNotFound,
  'authErrorEmailInUse' => appLocale.authErrorEmailInUse,
  _ => appLocale.authErrorGeneric,
};

// ─────────────────────────────────────────────────────────────────────────────

class AuthPage extends StatefulWidget {
  // When true: shown from inside the app (notifications page).
  // Shows a back/cancel option instead of skip; pops on success.
  // When false (default): shown during onboarding flow.
  // Shows skip option; updates authDecisionMade on success/skip.
  final bool fromNotifications;

  const AuthPage({super.key, this.fromNotifications = false});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

/// Which of the page's three views is showing. The email views have a back
/// button to [landing]; there is no route per view, so `fromNotifications`
/// and the success handling stay in one place.
enum _AuthView { landing, login, signup }

class _AuthPageState extends LPExtendedState<AuthPage> {
  _AuthView _view = _AuthView.landing;

  /// An email request is in flight: back must not leave its view, or the
  /// user could start another sign-in or skip while it completes.
  bool _busy = false;

  void _show(_AuthView view) => setState(() => _view = view);

  void _setBusy(bool busy) {
    if (mounted) setState(() => _busy = busy);
  }

  Future<void> _onAuthSuccess(
    User user,
    UserInformation userInfo, {
    required bool fromNotifications,
    required bool isNewUser,
  }) async {
    userInfo.updateLoggedIn(true);
    userInfo.updateUserId(user.uid);
    userInfo.updateEmail(user.email ?? '');
    userInfo.updateDisplayName(user.displayName ?? '');
    if (mounted) {
      AccountDeletionGate.beforeSync(
        context,
        () => _syncAccount(user, userInfo),
      );
    }

    if (fromNotifications) {
      if (mounted) Navigator.pop(context);
    } else {
      _useIntroVideoChance(isNewUser: isNewUser);
      userInfo.updateAuthDecisionMade(true);
    }
  }

  /// Runs before the login decision, which makes FirstPage choose a screen.
  void _useIntroVideoChance({required bool isNewUser}) {
    if (!GetIt.instance.isRegistered<IntroVideoRepository>()) return;
    GetIt.instance<IntroVideoRepository>().passLogin(
      showStep:
          isNewUser &&
          !kIsWeb &&
          mounted &&
          context.read<AppInformation>().introVideo.onboardingEnabled,
    );
  }

  void _syncAccount(User user, UserInformation userInfo) {
    if (!userInfo.loggedIn || userInfo.userId != user.uid) return;
    unawaited(_persistAuthenticatedUser(user));
    unawaited(
      FcmScheduledNotificationService.migrateLegacyDefaultReminderWithReporting(
        userInformation: userInfo,
      ),
    );
    unawaited(FcmService.onUserSignedIn());
  }

  Future<void> _persistAuthenticatedUser(User user) async {
    try {
      await AuthService.saveUserToFirestore(user);
    } catch (error, stackTrace) {
      await reportAuthenticationError(error, stackTrace);
    }
  }

  void _onSkip() {
    _useIntroVideoChance(isNewUser: true);
    final userInfo = Provider.of<UserInformation>(context, listen: false);
    userInfo.updateAuthDecisionMade(true);
  }

  void _onPopInvoked(bool didPop, Object? result) {
    if (!didPop && !_busy) _show(_AuthView.landing);
  }

  Widget _buildView(UserInformation userInfo) {
    final fromNotifications = widget.fromNotifications;
    Future<void> onSuccess(User user, {bool isNewUser = false}) =>
        _onAuthSuccess(
          user,
          userInfo,
          fromNotifications: fromNotifications,
          isNewUser: isNewUser,
        );
    void onBack() => _show(_AuthView.landing);
    return switch (_view) {
      _AuthView.landing => _AuthLanding(
        key: const ValueKey(_AuthView.landing),
        fromNotifications: fromNotifications,
        onSuccess: onSuccess,
        onSkip: _onSkip,
        onEmail: () => _show(_AuthView.login),
      ),
      _AuthView.login => _LoginForm(
        key: const ValueKey(_AuthView.login),
        onSuccess: onSuccess,
        onBack: onBack,
        onBusy: _setBusy,
        onSignup: () => _show(_AuthView.signup),
      ),
      _AuthView.signup => _SignupForm(
        key: const ValueKey(_AuthView.signup),
        onSuccess: onSuccess,
        onBack: onBack,
        onBusy: _setBusy,
        onLogin: () => _show(_AuthView.login),
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final userInfo = Provider.of<UserInformation>(context, listen: false);
    return PopScope(
      // System back on an email view returns to the landing view first.
      canPop: _view == _AuthView.landing,
      onPopInvokedWithResult: _onPopInvoked,
      child: Scaffold(
        backgroundColor: context.colors.surfaceCanvas,
        body: SafeArea(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: _buildView(userInfo),
          ),
        ),
      ),
    );
  }
}
