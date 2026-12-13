part of '../../../pages/auth_page.dart';

/// Figma sizes and gaps with no `AppSpacing` token. Mobile App file, section
/// "sign in flow" 14663:21268: `01 - Login` and `01 - Email Sign In`.
abstract final class _AuthLayout {
  /// Above the logo (Frame 109 paddingTop).
  static const landingTop = 48.0;

  /// Logo badge (Icon Badge 100×100, radius 26).
  static const logoBadge = 100.0;
  static const logoBadgeRadius = 26.0;

  /// Logo block to the intro rule (Frame 104 itemSpacing).
  static const logoToIntro = 30.0;

  /// Intro rule (Line 1) and text (Frame 178).
  static const introRuleWidth = 120.0;
  static const ruleToIntro = 18.0;
  static const introWidth = 260.0;

  /// Footnote lock icon, and its gap to the text (Frame 106).
  static const noteIcon = 14.0;
  static const noteIconGap = 14.0;

  /// Email fields to the sign-in button, and actions to the error
  /// (Frame 184 itemSpacing).
  static const fieldsToActions = 80.0;
}

/// Spinner while signing in, else the error, else nothing. It sits below the
/// buttons, so it scrolls itself into view: on a small screen or with large
/// text it would otherwise be below the bottom edge.
class _AuthStatus extends StatefulWidget {
  const _AuthStatus({required this.isLoading, required this.errorMessage});

  final bool isLoading;
  final String? errorMessage;

  @override
  State<_AuthStatus> createState() => _AuthStatusState();
}

class _AuthStatusState extends State<_AuthStatus> {
  @override
  void initState() {
    super.initState();
    _reveal();
  }

  @override
  void didUpdateWidget(_AuthStatus oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isLoading != widget.isLoading ||
        oldWidget.errorMessage != widget.errorMessage) {
      _reveal();
    }
  }

  void _reveal() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 200),
        alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isLoading = widget.isLoading;
    final String? errorMessage = widget.errorMessage;
    if (isLoading) {
      // shortcut: Material spinner in the accent color; LP-DS has no loading
      // indicator yet (designer question 3). Replace when it has one.
      return Center(
        child: CircularProgressIndicator(color: context.colors.accentPrimary),
      );
    }
    final message = errorMessage;
    if (message == null) return const SizedBox.shrink();
    // Live region: a screen reader announces the error when it appears.
    return MergeSemantics(
      child: Semantics(
        liveRegion: true,
        child: LpAlert(
          icon: Icons.highlight_off,
          title: message,
          variant: LpAlertVariant.error,
        ),
      ),
    );
  }
}

/// Figma `Toolbar - Top` (back button only) and the page title.
class _EmailHeader extends StatelessWidget {
  const _EmailHeader({required this.title, required this.onBack});

  final String title;

  /// Null disables back (while a request is in flight).
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: AppSpacing.md),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: _BackButton(onPressed: onBack),
        ),
        const SizedBox(height: AppSpacing.xxl),
        Text(
          title,
          style: AppTextStyle.headlineLarge,
          color: context.colors.contentPrimary,
        ),
      ],
    );
  }
}

// shortcut: Figma's outlined round back button comes from another library
// and is not in LP-DS (designer question 2), so it is a hairline ring around
// LpButton.icon, local to this page. Move it to LP-DS if the designer adds it.
class _BackButton extends StatelessWidget {
  const _BackButton({required this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: context.colors.effectHairline),
      ),
      child: SizedBox.square(
        dimension: LpButtonSizes.iconButtonM,
        child: Center(
          child: LpButton.icon(
            icon: PhosphorIcons.arrowLeft, // mirrors in RTL (DESIGN.md 3.10)
            semanticLabel: MaterialLocalizations.of(context).backButtonTooltip,
            onPressed: onPressed,
          ),
        ),
      ),
    );
  }
}
