import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart' show DefaultMaterialLocalizations;
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lp_phosphor/lp_phosphor.dart';
import 'package:mazilon/design_system/tokens/color_tokens.dart';
import 'package:mazilon/design_system/tokens/colors.dart';
import 'package:mazilon/features/shell/ui/lp_nav_bar.dart';

// Figma `Mobile` (271:84) tabs: Phosphor icons, and the custom SOS SVG.
const List<LpNavTab> _tabs = [
  LpNavTab(
    icon: PhosphorIcons.house,
    selectedIcon: PhosphorIconsFill.house,
    label: 'Home',
  ),
  LpNavTab(icon: PhosphorIcons.clipboardText, label: 'My Plan'),
  LpNavTab(icon: PhosphorIcons.magicWand, label: 'Tools'),
  LpNavTab(iconAsset: 'assets/icons/sos.svg', label: 'Help'),
];

/// No `MaterialApp` or `Theme`: only `Directionality` and the color tokens.
Widget _host({
  int selected = 0,
  ValueChanged<int>? onSelected,
  AppColorTokens colors = AppColorTokens.light,
  TextDirection direction = TextDirection.ltr,
}) {
  return Directionality(
    textDirection: direction,
    child: AppColorScope(
      tokens: colors,
      child: Align(
        alignment: Alignment.bottomCenter,
        child: SizedBox(
          width: 366,
          child: LpNavBar(
            tabs: _tabs,
            selectedIndex: selected,
            onSelected: onSelected ?? (_) {},
          ),
        ),
      ),
    ),
  );
}

/// The icon pill fills, one per tab, in tab order.
List<Color?> _pills(WidgetTester tester) => [
  for (final Element e
      in find
          .descendant(
            of: find.byType(LpNavBar),
            matching: find.byType(DecoratedBox),
          )
          .evaluate()
          .skip(1)) // the bar itself
    ((e.widget as DecoratedBox).decoration as ShapeDecoration).color,
];

Color? _barFill(WidgetTester tester) =>
    ((tester
                    .widgetList<DecoratedBox>(
                      find.descendant(
                        of: find.byType(LpNavBar),
                        matching: find.byType(DecoratedBox),
                      ),
                    )
                    .first)
                .decoration
            as ShapeDecoration)
        .color;

/// The bar's outline: the stadium shape's side.
Color _border(WidgetTester tester) =>
    ((tester
                        .widgetList<DecoratedBox>(
                          find.descendant(
                            of: find.byType(LpNavBar),
                            matching: find.byType(DecoratedBox),
                          ),
                        )
                        .first
                        .decoration
                    as ShapeDecoration)
                .shape
            as StadiumBorder)
        .side
        .color;

List<Color?> _iconColors(WidgetTester tester) => [
  for (final Icon icon in tester.widgetList<Icon>(find.byType(Icon)))
    icon.color,
];

SvgPicture _sos(WidgetTester tester) =>
    tester.widget<SvgPicture>(find.byType(SvgPicture));

Color? _labelColor(WidgetTester tester, String label) => tester
    .widget<RichText>(
      find.descendant(
        of: find.text(label),
        matching: find.byType(RichText),
      ),
    )
    .text
    .style
    ?.color;

void main() {
  testWidgets('a tap reports the tab index with no Material ancestor', (
    tester,
  ) async {
    int? tapped;
    await tester.pumpWidget(_host(onSelected: (i) => tapped = i));
    await tester.tap(find.text('Tools'));
    expect(tapped, 2);
    await tester.tap(find.text('Help'));
    expect(tapped, 3);
    await tester.tap(find.text('Home'));
    expect(tapped, 0);
  });

  testWidgets('light: frosted bar, selected tab in a content/primary pill', (
    tester,
  ) async {
    await tester.pumpWidget(_host(selected: 1));
    expect(_barFill(tester), AppColors.surfaceRaisedHighest90);
    expect(_border(tester), AppColors.effectHairline);
    expect(_iconColors(tester), everyElement(AppColors.contentPrimary));
    expect(_pills(tester), [null, AppColors.contentPrimary12, null, null]);
    expect(_labelColor(tester, 'My Plan'), AppColors.contentPrimary);
    expect(_labelColor(tester, 'Home'), AppColors.contentSecondary);
  });

  testWidgets('dark uses the dark tokens', (tester) async {
    await tester.pumpWidget(_host(colors: AppColorTokens.dark));
    expect(_barFill(tester), AppColors.darkSurfaceRaisedHighest90);
    expect(_border(tester), AppColors.darkEffectHairline);
    expect(_iconColors(tester), everyElement(AppColors.darkContentPrimary));
    expect(_pills(tester), [AppColors.darkContentPrimary12, null, null, null]);
    expect(_labelColor(tester, 'Home'), AppColors.darkContentPrimary);
    expect(_labelColor(tester, 'Tools'), AppColors.darkContentSecondary);
  });

  testWidgets('the bar blurs what is behind it at Figma\'s radius', (
    tester,
  ) async {
    await tester.pumpWidget(_host());
    expect(
      tester.widget<BackdropFilter>(find.byType(BackdropFilter)).filter,
      ImageFilter.blur(
        sigmaX: LpNavBar.blurSigma,
        sigmaY: LpNavBar.blurSigma,
      ),
    );
  });

  testWidgets('the selected tab shows its filled icon, if it has one', (
    tester,
  ) async {
    await tester.pumpWidget(_host());
    expect(find.byIcon(PhosphorIconsFill.house), findsOneWidget);
    expect(find.byIcon(PhosphorIcons.house), findsNothing);
    await tester.pumpWidget(_host(selected: 1));
    expect(find.byIcon(PhosphorIcons.house), findsOneWidget);
    expect(find.byIcon(PhosphorIcons.clipboardText), findsOneWidget);
  });

  // Expected values written out from AppColors, as in the tests above.
  for (final (dark, selected, primary, pill, label) in [
    (false, false, AppColors.contentPrimary, null, AppColors.contentSecondary),
    (
      false,
      true,
      AppColors.contentPrimary,
      AppColors.contentPrimary12,
      AppColors.contentPrimary,
    ),
    (
      true,
      false,
      AppColors.darkContentPrimary,
      null,
      AppColors.darkContentSecondary,
    ),
    (
      true,
      true,
      AppColors.darkContentPrimary,
      AppColors.darkContentPrimary12,
      AppColors.darkContentPrimary,
    ),
  ]) {
    testWidgets(
      'the SOS tab draws its SVG in content/primary '
      '(${dark ? 'dark' : 'light'}, ${selected ? 'selected' : 'not selected'})',
      (tester) async {
        await tester.pumpWidget(
          _host(
            selected: selected ? 3 : 0,
            colors: dark ? AppColorTokens.dark : AppColorTokens.light,
          ),
        );
        expect(
          _sos(tester).colorFilter,
          ColorFilter.mode(primary, BlendMode.srcIn),
        );
        // The 32 SVG frame holds a 24 glyph, Figma's size.
        expect(tester.getSize(find.byType(SvgPicture)), const Size.square(32));
        expect(_pills(tester).last, pill);
        expect(_labelColor(tester, 'Help'), label);
      },
    );
  }

  testWidgets('tabs share the width, and each is at least 48 high', (
    tester,
  ) async {
    await tester.pumpWidget(_host());
    for (final LpNavTab tab in _tabs) {
      final Size size = tester.getSize(
        find.ancestor(
          of: find.text(tab.label),
          matching: find.byType(GestureDetector),
        ),
      );
      expect(size.width, (366 - 16) / 4);
      expect(size.height, greaterThanOrEqualTo(48));
    }
  });

  testWidgets('right-to-left puts the first tab on the right', (tester) async {
    await tester.pumpWidget(_host(direction: TextDirection.rtl));
    expect(
      tester.getCenter(find.text('Home')).dx,
      greaterThan(tester.getCenter(find.text('Tools')).dx),
    );
  });

  testWidgets('a screen reader hears each tab and which one is selected', (
    tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    int? tapped;
    await tester.pumpWidget(_host(selected: 1, onSelected: (i) => tapped = i));
    expect(
      tester.getSemantics(find.text('My Plan')),
      matchesSemantics(
        label: 'My Plan',
        isButton: true,
        hasSelectedState: true,
        isSelected: true,
        hasTapAction: true,
      ),
    );
    expect(
      tester.getSemantics(find.text('Home')),
      matchesSemantics(
        label: 'Home',
        isButton: true,
        hasSelectedState: true,
        hasTapAction: true,
      ),
    );
    expect(
      tester.getSemantics(find.text('Help')),
      matchesSemantics(
        label: 'Help',
        isButton: true,
        hasSelectedState: true,
        hasTapAction: true,
      ),
    );
    tester.semantics.tap(find.semantics.byLabel('Tools'));
    expect(tapped, 2);
    handle.dispose();
  });

  testWidgets('with the app localizations, a tab says its position', (
    tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await tester.pumpWidget(
      Localizations(
        locale: const Locale('en'),
        delegates: const [
          DefaultWidgetsLocalizations.delegate,
          DefaultMaterialLocalizations.delegate,
        ],
        child: _host(selected: 1),
      ),
    );
    expect(
      tester.getSemantics(find.text('My Plan')),
      matchesSemantics(
        // In the label, not a hint: iOS skips hints when Hints are off.
        label: 'My Plan\nTab 2 of 4',
        isButton: true,
        hasSelectedState: true,
        isSelected: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
  });

  testWidgets('labels stop growing at 1.3x the system text size', (
    tester,
  ) async {
    tester.platformDispatcher.textScaleFactorTestValue = 3;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(_host());
    final BuildContext label = tester.element(find.text('Home'));
    expect(MediaQuery.textScalerOf(label).scale(10), 13);
  });

  testWidgets('a tab with both an icon and an SVG fails loudly', (
    tester,
  ) async {
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: AppColorScope(
          tokens: AppColorTokens.light,
          child: LpNavBar(
            tabs: const [
              LpNavTab(
                icon: PhosphorIcons.house,
                iconAsset: 'assets/icons/sos.svg',
                label: 'Both',
              ),
            ],
            selectedIndex: 0,
            onSelected: (_) {},
          ),
        ),
      ),
    );
    expect(tester.takeException(), isAssertionError);
  });

  testWidgets('fails loudly with no AppColorScope above', (tester) async {
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: LpNavBar(tabs: _tabs, selectedIndex: 0, onSelected: (_) {}),
      ),
    );
    expect(tester.takeException(), isAssertionError);
  });
}
