import 'package:flutter/widgets.dart' hide Text;
import 'package:flutter/widgets.dart' as flutter show Text;

import 'package:mazilon/design_system/tokens/button_sizes.dart';
import 'package:mazilon/design_system/tokens/color_tokens.dart';
import 'package:mazilon/design_system/tokens/spacing.dart';
import 'package:mazilon/design_system/widgets/lp_button.dart';
import 'package:mazilon/design_system/widgets/text.dart';

/// The LP-DS empty-state block (Figma component set `Card` 273:138, its
/// "Empty state block" looks): a round icon, a title, a short body, a main
/// action and a text-link action below it, centered on a raised surface.
///
/// Named for what it is, not Figma's `Card`: the existing `Card` is a
/// different widget. Figma's RTL/LTR looks are the ambient [Directionality].
/// Every part is optional, as Figma's `Show …` switches; the circle holds
/// either [icon] (Figma's default, `use icon`) or [emoji] (Figma's hidden
/// `emoji` layer), exactly one.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    this.icon,
    this.emoji,
    this.title,
    this.body,
    this.actionLabel,
    this.onAction,
    this.secondaryActionLabel,
    this.onSecondaryAction,
  });

  final IconData? icon;
  final String? emoji;

  /// Figma `title`. Null hides it, as Figma's `Show title`.
  final String? title;

  /// Figma `body`. Null hides it, as Figma's `Show description`.
  final String? body;

  /// Figma `button`, full width. Null hides it, as Figma's `show button`.
  final String? actionLabel;
  final VoidCallback? onAction;

  /// Figma `button-text` under the main action. Null hides it, as Figma's
  /// `show link`.
  final String? secondaryActionLabel;
  final VoidCallback? onSecondaryAction;

  // Figma measurements, owned here like LpAlert's.
  static const radius = 24.0;
  static const circleSize = 56.0;
  static const iconSize = 28.0;
  static const emojiSize = 26.0;

  /// The link's 48 tap area is 8 taller than Figma's 32 link on each side.
  /// That 8 is laid over Figma's own gap and padding around the link, so
  /// the block keeps Figma's spacing and the tap area still overlaps
  /// nothing else. Only at normal text size: enlarged text makes the link
  /// taller than 32, and the inset would push it against the button.
  static const linkInset =
      (LpButtonSizes.minTapTarget - LpButtonSizes.textButtonHeight) / 2;

  @override
  Widget build(BuildContext context) {
    // In build, not the initializer: check_guidelines' text scan reads an
    // initializer assert as an unclosed method.
    assert((icon == null) != (emoji == null), 'pass icon or emoji, not both');
    final AppColorTokens colors = context.colors;
    final bool link = secondaryActionLabel != null;
    // shortcut: any enlarged text drops the inset, though it holds up to
    // about 1.3x; measure the link's real height if that 16 matters.
    final double inset = link && MediaQuery.textScalerOf(context).scale(1) <= 1
        ? linkInset
        : 0;
    return Semantics(
      container: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surfaceRaised,
          borderRadius: BorderRadius.circular(radius),
        ),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.xxl,
            AppSpacing.xl,
            AppSpacing.xxl,
            AppSpacing.xl - inset,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _circle(colors),
              if (title != null || body != null) ...[
                const SizedBox(height: AppSpacing.md),
                _texts(colors),
              ],
              if (actionLabel != null || link) ...[
                SizedBox(
                  height: actionLabel == null
                      ? AppSpacing.md - inset
                      : AppSpacing.md,
                ),
                _actions(inset),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _circle(AppColorTokens colors) {
    return ExcludeSemantics(
      child: Container(
        width: circleSize,
        height: circleSize,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: colors.accentContainer,
          shape: BoxShape.circle,
        ),
        child: icon != null
            ? Icon(icon, size: iconSize, color: colors.accentPrimary)
            : flutter.Text(
                emoji!,
                style: const TextStyle(fontSize: emojiSize),
              ),
      ),
    );
  }

  /// Figma's frame holding title and body. Its RTL look spaces them 12, its
  /// LTR look 8; 8 is used until the designer says which is meant.
  Widget _texts(AppColorTokens colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title != null)
          // Its own node, or the header flag spreads to the whole block.
          Semantics(
            container: true,
            header: true,
            child: Text(
              title!,
              style: AppTextStyle.titleLarge,
              color: colors.contentPrimary,
              textAlign: TextAlign.center,
            ),
          ),
        if (title != null && body != null)
          const SizedBox(height: AppSpacing.sm),
        if (body != null)
          Text(
            body!,
            style: AppTextStyle.bodySmall,
            color: colors.contentSecondary,
            textAlign: TextAlign.center,
          ),
      ],
    );
  }

  Widget _actions(double inset) {
    return Column(
      children: [
        if (actionLabel != null)
          // Figma's main button is accent-filled: LpButton's emphasis look.
          LpButton(
            label: actionLabel!,
            onPressed: onAction,
            variant: LpButtonVariant.emphasis,
          ),
        // At normal text size the link's tap area's top 8 is Figma's 8 gap.
        if (actionLabel != null && secondaryActionLabel != null)
          SizedBox(height: AppSpacing.sm - inset),
        if (secondaryActionLabel != null)
          LpButton(
            label: secondaryActionLabel!,
            onPressed: onSecondaryAction,
            variant: LpButtonVariant.textAccent,
          ),
      ],
    );
  }
}
