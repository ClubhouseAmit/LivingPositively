import 'package:flutter/widgets.dart' hide Text;
import 'package:flutter_svg/flutter_svg.dart';

import 'package:mazilon/design_system/tokens/button_sizes.dart';
import 'package:mazilon/design_system/tokens/color_tokens.dart';
import 'package:mazilon/design_system/tokens/spacing.dart';
import 'package:mazilon/design_system/widgets/text.dart';

/// The four looks of Figma `notification-item`, from its `severity`
/// property. Figma's `heb` looks are the same four mirrored; the ambient
/// [Directionality] does that.
enum LpAlertVariant { info, warning, error, success }

/// The LP-DS inline alert (Figma component set `notification-item` 88:1889,
/// page "Notification"): a tinted banner with an icon, a title and a
/// message, and an optional trailing icon (Figma's chevron).
///
/// Beside the old `Alert`, which reads light-only `AppColors` (DESIGN.md §1A).
/// Each variant draws Figma's own icon unless [icon] or [iconAsset] swaps it. Tappable only
/// when [onTap] is set.
class LpAlert extends StatelessWidget {
  const LpAlert({
    super.key,
    this.icon,
    this.iconAsset,
    this.title,
    this.message,
    this.variant = LpAlertVariant.info,
    this.showChevron = false,
    this.onTap,
  });

  /// Figma's instance-swap icon slot. With [iconAsset] also null, the
  /// variant's Figma icon (the `info`, `alert_triangle`, `close_circle_new`
  /// or `check_circle_empty` SVG); a Phosphor icon (DESIGN.md §3.10) swaps it.
  final IconData? icon;

  /// A custom SVG icon from `assets/icons/` in place of the variant's,
  /// drawn in the content color, as `LpButton.iconAsset`.
  final String? iconAsset;

  /// Figma's `title` (Label/Small). Null hides it, as Figma's `Show title`.
  final String? title;

  /// Figma's `subtitle` (Caption/Small). Null hides it.
  final String? message;

  final LpAlertVariant variant;

  /// Figma's `Show chevron icon`, off by default: its `chevron_right` SVG,
  /// which points left in RTL.
  final bool showChevron;

  final VoidCallback? onTap;

  // Figma measurements, owned here like LpCheckbox's.
  static const radius = 8.0;
  static const iconSize = 16.0;

  ({Color background, Color content, String svg}) _look(
    AppColorTokens colors,
  ) => switch (variant) {
    // Figma draws info text in content/primary; it has no info-content.
    LpAlertVariant.info => (
      background: colors.notificationsInfoBg,
      content: colors.contentPrimary,
      svg: 'assets/icons/info.svg',
    ),
    // Figma paints warning text with error-content and only the chevron
    // with warning-content; warning-content is used throughout until the
    // designer confirms which is meant.
    LpAlertVariant.warning => (
      background: colors.notificationsWarningBg,
      content: colors.notificationsWarningContent,
      svg: 'assets/icons/alert_triangle.svg',
    ),
    LpAlertVariant.error => (
      background: colors.notificationsErrorBg,
      content: colors.notificationsErrorContent,
      svg: 'assets/icons/close_circle_new.svg',
    ),
    LpAlertVariant.success => (
      background: colors.notificationsSuccessBg,
      content: colors.notificationsSuccessContent,
      svg: 'assets/icons/check_circle_empty.svg',
    ),
  };

  @override
  Widget build(BuildContext context) {
    // In build, not the initializer: check_guidelines' text scan reads an
    // initializer assert as an unclosed method.
    assert(title != null || message != null, 'an alert needs some text');
    assert(icon == null || iconAsset == null, 'pass icon or iconAsset');
    final (:background, :content, :svg) = _look(context.colors);
    final Widget banner = DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Padding(
        // Figma's info look has 8 at the end and a 4 gap; the other three
        // have 12 and 8. One layout for all four, the majority's.
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        child: Row(
          children: [
            Expanded(child: _content(content, svg)),
            if (showChevron) ...[
              const SizedBox(width: AppSpacing.sm),
              ExcludeSemantics(
                child: SizedBox.square(
                  dimension: LpButtonSizes.iconButtonS,
                  child: Center(
                    child: _svgIcon(
                      'assets/icons/chevron_right.svg',
                      LpButtonSizes.iconButtonIconS,
                      content,
                      mirror: true,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
    if (onTap == null) return Semantics(container: true, child: banner);
    // One node: the button carries the text, so a screen reader stops once.
    return MergeSemantics(
      child: Semantics(
        button: true,
        onTap: onTap,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          excludeFromSemantics: true,
          onTap: onTap,
          child: banner,
        ),
      ),
    );
  }

  /// Figma `.notification-content`: the icon, then title over message.
  Widget _content(Color color, String svg) {
    return MergeSemantics(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExcludeSemantics(
            child: icon == null
                ? _svgIcon(iconAsset ?? svg, iconSize, color)
                : Icon(icon, size: iconSize, color: color),
          ),
          const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null)
                  Text(
                    title!,
                    style: AppTextStyle.figmaLabelSmall,
                    color: color,
                  ),
                if (title != null && message != null)
                  const SizedBox(height: AppSpacing.xs),
                if (message != null)
                  Text(
                    message!,
                    style: AppTextStyle.figmaCaptionSmall,
                    color: color,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// A custom LP-DS icon from `assets/icons/` (DESIGN.md §3.10). Its 32
  /// frame scales to [size], as Figma scales the instance.
  static Widget _svgIcon(
    String asset,
    double size,
    Color color, {
    bool mirror = false,
  }) => SvgPicture.asset(
    asset,
    width: size,
    height: size,
    matchTextDirection: mirror,
    colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
  );
}
