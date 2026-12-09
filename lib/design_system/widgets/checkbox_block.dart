import 'package:flutter/widgets.dart' hide Text;

import 'package:mazilon/design_system/tokens/color_tokens.dart';
import 'package:mazilon/design_system/tokens/spacing.dart';
import 'package:mazilon/design_system/widgets/lp_checkbox.dart';
import 'package:mazilon/design_system/widgets/text.dart';

/// The LP-DS checkbox block (Figma component set `Checkbox-block` 3:70, page
/// "Checkbox" 3:2): a square checkbox beside a title and an optional
/// description. No fill or border of its own; screens stack 3–5 of them
/// inside their own card.
///
/// Checked is [checked] and disabled is a null [onChanged]: state, not
/// variants. Figma's four variants are LTR/RTL × checked, one look, so there
/// is no variant enum. Checked changes only the box. The whole block is the
/// tap target, Figma's height with no 48 minimum, and one checkbox to a
/// screen reader.
/// Figma's hidden "Edit" link is used on no screen, so it isn't built.
class CheckboxBlock extends StatelessWidget {
  const CheckboxBlock({
    super.key,
    required this.title,
    this.description,
    required this.checked,
    required this.onChanged,
  });

  final String title;

  /// The grey line under the title. Null: title only.
  final String? description;

  final bool checked;
  final ValueChanged<bool>? onChanged;

  // Figma has no disabled look; this matches LpSwitch's.
  static const disabledOpacity = 0.5;

  @override
  Widget build(BuildContext context) {
    final ValueChanged<bool>? onChanged = this.onChanged;
    final VoidCallback? toggle = onChanged == null
        ? null
        : () => onChanged(!checked);
    final String? description = this.description;
    return Semantics(
      // Its own node, so nearby text isn't read as part of its name.
      container: true,
      checked: checked,
      enabled: toggle != null,
      label: description == null ? title : '$title\n$description',
      onTap: toggle,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        excludeFromSemantics: true,
        onTap: toggle,
        child: Opacity(
          opacity: toggle == null ? disabledOpacity : 1,
          child: _content(context.colors, description),
        ),
      ),
    );
  }

  Widget _content(AppColorTokens colors, String? description) {
    // No 48 minimum: Figma's blocks are 41 on screens (above WCAG's 24).
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        // Figma tops the box with the title; a lone title sits centered.
        crossAxisAlignment: description == null
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          // The block handles the tap; the box only draws.
          IgnorePointer(
            child: LpCheckbox(
              value: checked,
              onChanged: _noop,
              semanticLabel: title,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              // Hug the text, or a bounded parent stretches the block.
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Figma's style is named Title/Base but set to 16/400.
                Text(
                  title,
                  color: colors.contentPrimary,
                  textAlign: TextAlign.start,
                ),
                if (description != null)
                  Text(
                    description,
                    style: AppTextStyle.figmaLabelSmall,
                    color: colors.contentSecondary,
                    textAlign: TextAlign.start,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static void _noop(bool _) {}
}
