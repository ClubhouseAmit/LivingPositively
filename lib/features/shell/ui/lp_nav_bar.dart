import 'dart:ui' show ImageFilter, SemanticsRole;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart' show MaterialLocalizations;
import 'package:flutter/widgets.dart' hide Text;

import 'package:mazilon/design_system/tokens/button_sizes.dart';
import 'package:mazilon/design_system/tokens/color_tokens.dart';
import 'package:mazilon/design_system/tokens/spacing.dart';
import 'package:mazilon/design_system/widgets/text.dart';

/// One tab of [LpNavBar]: data, not a widget.
class LpNavTab {
  const LpNavTab({required this.icon, required this.label, this.selectedIcon});

  final IconData icon;
  final String label;

  /// Figma swaps to the filled icon on the selected tab; null keeps [icon].
  final IconData? selectedIcon;
}

/// The LP-DS bottom navigation bar (Figma component set `Mobile` 271:84,
/// page "Navigation bar" 137:19): a frosted pill with equal-width tabs.
///
/// The selected tab is [selectedIndex], state rather than a variant: its
/// icon sits in a content/primary 12% pill and its label turns
/// content/primary. Tabs follow the text direction, so the first one is on
/// the right in Hebrew. The bar takes the width it is given; the caller adds
/// the side margin and the safe area below it.
class LpNavBar extends StatelessWidget {
  const LpNavBar({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onSelected,
  }) : assert(selectedIndex >= 0 && selectedIndex < tabs.length);

  final List<LpNavTab> tabs;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  // Figma measurements, owned here like LpSwitch's.
  static const itemVerticalPadding = 6.0;
  static const iconPillWidth = 56.0;
  static const iconPillHeight = 32.0;
  static const iconSize = 24.0;

  /// Labels grow with the system text size up to this, then ellipsize:
  /// Material's NavigationBar cap. A screen reader still reads the full label.
  static const maxLabelTextScale = 1.3;

  /// Figma's background blur radius is 6.5; a Gaussian sigma is about half.
  static const blurSigma = 3.25;

  static const _shape = StadiumBorder();

  @override
  Widget build(BuildContext context) {
    final AppColorTokens colors = context.colors;
    return ClipPath(
      clipper: const ShapeBorderClipper(shape: _shape),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: DecoratedBox(
          decoration: ShapeDecoration(
            color: colors.surfaceRaisedHighest90,
            shape: StadiumBorder(
              side: BorderSide(color: colors.effectHairline),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            child: Semantics(
              role: SemanticsRole.tabBar,
              container: true,
              explicitChildNodes: true,
              child: Row(
                children: [
                  for (int i = 0; i < tabs.length; i++)
                    Expanded(child: _tab(context, colors, i)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _tab(BuildContext context, AppColorTokens colors, int index) {
    final LpNavTab tab = tabs[index];
    final bool selected = index == selectedIndex;
    return Semantics(
      role: SemanticsRole.tab,
      button: true,
      selected: selected,
      label: _semanticLabel(context, index),
      onTap: () => onSelected(index),
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onSelected(index),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: LpButtonSizes.minTapTarget,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: itemVerticalPadding),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _iconPill(colors, tab, selected),
                const SizedBox(height: AppSpacing.xs),
                MediaQuery.withClampedTextScaling(
                  maxScaleFactor: maxLabelTextScale,
                  child: Text(
                    tab.label,
                    style: AppTextStyle.figmaLabelSmall,
                    color: selected
                        ? colors.contentPrimary
                        : colors.contentSecondary,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// The tab's label, then "Tab 2 of 5" in the app's language, in the
  /// label (not a hint, which iOS skips when Hints are off), as Material's
  /// NavigationBar does. The web reads the position from the tab role
  /// itself; with no MaterialApp above (tests, previews) there is no string.
  String _semanticLabel(BuildContext context, int index) {
    final String label = tabs[index].label;
    if (kIsWeb) return label;
    final String? position = Localizations.of<MaterialLocalizations>(
      context,
      MaterialLocalizations,
    )?.tabLabel(tabIndex: index + 1, tabCount: tabs.length);
    return position == null ? label : '$label\n$position';
  }

  Widget _iconPill(AppColorTokens colors, LpNavTab tab, bool selected) {
    return DecoratedBox(
      decoration: ShapeDecoration(
        color: selected ? colors.contentPrimary12 : null,
        shape: _shape,
      ),
      child: SizedBox(
        width: iconPillWidth,
        height: iconPillHeight,
        child: Center(
          child: Icon(
            selected ? tab.selectedIcon ?? tab.icon : tab.icon,
            size: iconSize,
            color: colors.contentPrimary,
          ),
        ),
      ),
    );
  }
}
