part of '../../../pages/auth_page.dart';

/// Figma `01 - Login`: logo, intro, sign-in choices and the guest option.
class _AuthLanding extends StatefulWidget {
  final bool fromNotifications;
  final Future<void> Function(User user) onSuccess;
  final VoidCallback onSkip;
  final VoidCallback onEmail;

  const _AuthLanding({
    super.key,
    required this.fromNotifications,
    required this.onSuccess,
    required this.onSkip,
    required this.onEmail,
  });

  @override
  State<_AuthLanding> createState() => _AuthLandingState();
}

class _AuthLandingState extends LPExtendedState<_AuthLanding>
    with _SocialSignIn<_AuthLanding> {
  bool _isLoading = false;
  String? _errorMessage;

  @override
  Future<void> Function(User) get _socialSuccessCallback => widget.onSuccess;
  @override
  void _setSocialLoading(bool v) => setState(() => _isLoading = v);
  @override
  void _setSocialError(String? msg) => setState(() => _errorMessage = msg);

  List<Widget> _buildChoices() {
    final enabled = !_isLoading;
    return [
      if (AuthService.isGoogleSignInAvailable) ...[
        LpButton(
          label: appLocale.authGoogleButton,
          iconAsset: 'assets/icons/google.svg',
          keepIconColors: true, // brand colors (DESIGN.md 3.10)
          variant: LpButtonVariant.raised,
          iconPosition: LpIconPosition.end,
          onPressed: enabled ? _signInWithGoogle : null,
        ),
        const SizedBox(height: AppSpacing.lg),
      ],
      // Hidden unless the build sets APPLE_SIGN_IN_ENABLED (iOS only).
      if (AuthService.isAppleSignInAvailable) ...[
        LpButton(
          label: appLocale.authAppleButton,
          iconAsset: 'assets/icons/apple.svg',
          variant: LpButtonVariant.raised,
          iconPosition: LpIconPosition.end,
          onPressed: enabled ? _signInWithApple : null,
        ),
        const SizedBox(height: AppSpacing.lg),
      ],
      LpButton(
        label: appLocale.authEmailSignIn,
        icon: PhosphorIcons.envelope,
        variant: LpButtonVariant.raised,
        iconPosition: LpIconPosition.end,
        onPressed: enabled ? widget.onEmail : null,
      ),
      const SizedBox(height: AppSpacing.lg),
      if (widget.fromNotifications)
        LpButton(
          label: appLocale.closeButton(''),
          variant: LpButtonVariant.text,
          onPressed: () => Navigator.pop(context),
        )
      else
        LpButton(
          label: appLocale.authSkip,
          variant: LpButtonVariant.text,
          onPressed: enabled ? widget.onSkip : null,
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final showStatus = _isLoading || _errorMessage != null;
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
          sliver: SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: _AuthLayout.landingTop),
                _LandingHero(intro: appLocale.authLandingIntro),
                const Spacer(),
                const SizedBox(height: AppSpacing.xxxl),
                if (showStatus) ...[
                  _AuthStatus(
                    isLoading: _isLoading,
                    errorMessage: _errorMessage,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                ],
                ..._buildChoices(),
                if (!widget.fromNotifications) ...[
                  const SizedBox(height: AppSpacing.xxl),
                  _GuestNote(text: appLocale.authGuestNote),
                ],
                const SizedBox(height: AppSpacing.lg),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _LandingHero extends StatelessWidget {
  const _LandingHero({required this.intro});

  final String intro;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surfaceRaised,
            border: Border.all(color: colors.effectHairline),
            borderRadius: BorderRadius.circular(_AuthLayout.logoBadgeRadius),
          ),
          child: const SizedBox.square(
            dimension: _AuthLayout.logoBadge,
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: LivingPositivelyLogo(),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xxl),
        // Figma's wordmark and Hebrew tagline, exported as one vector.
        Semantics(
          label: 'Living Positively',
          child: SvgPicture.asset(
            'assets/images/lp_wordmark.svg',
            colorFilter: ColorFilter.mode(
              colors.contentPrimary,
              BlendMode.srcIn,
            ),
          ),
        ),
        const SizedBox(height: _AuthLayout.logoToIntro),
        SizedBox(
          width: _AuthLayout.introRuleWidth,
          height: AppSpacing.hairline,
          child: ColoredBox(color: colors.contentSecondary),
        ),
        const SizedBox(height: _AuthLayout.ruleToIntro),
        SizedBox(
          width: _AuthLayout.introWidth,
          child: Text(
            intro,
            color: colors.contentPrimary,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

/// Figma Frame 106: what staying without an account means.
class _GuestNote extends StatelessWidget {
  const _GuestNote({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: colors.effectHairline)),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: AppSpacing.sm),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              PhosphorIcons.lock,
              size: _AuthLayout.noteIcon,
              color: colors.contentSecondary,
            ),
            const SizedBox(width: _AuthLayout.noteIconGap),
            Expanded(
              child: Text(
                text,
                style: AppTextStyle.bodySmall,
                color: colors.contentSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
