import 'package:flutter/material.dart' show Icons;
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter/widgets.dart' hide Text;
import 'package:flutter_test/flutter_test.dart';
import 'package:mazilon/design_system/tokens/button_sizes.dart';
import 'package:mazilon/design_system/tokens/color_tokens.dart';
import 'package:mazilon/design_system/tokens/colors.dart';
import 'package:mazilon/design_system/tokens/spacing.dart';
import 'package:mazilon/design_system/widgets/empty_state.dart';
import 'package:mazilon/design_system/widgets/lp_button.dart';

/// Figma's block width (273:121).
const _figmaWidth = 350.0;

/// No `MaterialApp` or `Theme`: only `Directionality` and the color tokens.
Widget _host(
  Widget child, {
  AppColorTokens colors = AppColorTokens.light,
  TextDirection direction = TextDirection.ltr,
}) {
  return Directionality(
    textDirection: direction,
    child: AppColorScope(
      tokens: colors,
      child: Center(
        child: SizedBox(width: _figmaWidth, child: child),
      ),
    ),
  );
}

Color? _textColor(WidgetTester tester, String text) =>
    tester.renderObject<RenderParagraph>(find.text(text)).text.style?.color;

List<Color?> _fills(WidgetTester tester) => [
  for (final box in tester.widgetList<DecoratedBox>(
    find.descendant(
      of: find.byType(EmptyState),
      matching: find.byType(DecoratedBox),
    ),
  ))
    (box.decoration as BoxDecoration).color,
];

void main() {
  int primary = 0;
  int secondary = 0;

  Widget block() => EmptyState(
    icon: Icons.shield_outlined,
    title: 'Title',
    body: 'Short description',
    actionLabel: 'Main CTA',
    onAction: () => primary++,
    secondaryActionLabel: 'Secondary link',
    onSecondaryAction: () => secondary++,
  );

  setUp(() => primary = secondary = 0);

  // Expected values written out from AppColors, not read back from the
  // token sets, so a token wired to the wrong constant fails.
  const expected = {
    false: (
      AppColors.surfaceRaised,
      AppColors.accentContainer,
      AppColors.contentPrimary,
      AppColors.contentSecondary,
      AppColors.accentPrimary,
    ),
    true: (
      AppColors.darkSurfaceRaised,
      AppColors.darkAccentContainer,
      AppColors.darkContentPrimary,
      AppColors.darkContentSecondary,
      AppColors.darkAccentPrimary,
    ),
  };

  for (final MapEntry(key: dark, value: (surface, circle, title, body, link))
      in expected.entries) {
    testWidgets('colors in ${dark ? 'dark' : 'light'}', (tester) async {
      await tester.pumpWidget(
        _host(
          block(),
          colors: dark ? AppColorTokens.dark : AppColorTokens.light,
        ),
      );
      final List<Color?> fills = _fills(tester);
      expect(fills.first, surface);
      expect(fills, contains(circle));
      expect(_textColor(tester, 'Title'), title);
      expect(_textColor(tester, 'Short description'), body);
      expect(_textColor(tester, 'Secondary link'), link);
    });
  }

  testWidgets('both actions call their own callback', (tester) async {
    await tester.pumpWidget(_host(block()));
    await tester.tap(find.text('Main CTA'));
    expect((primary, secondary), (1, 0));
    await tester.tap(find.text('Secondary link'));
    expect((primary, secondary), (1, 1));
  });

  testWidgets('RTL keeps the block centered and the main action full width', (
    tester,
  ) async {
    await tester.pumpWidget(_host(block(), direction: TextDirection.rtl));
    final Rect card = tester.getRect(find.byType(EmptyState));
    expect(tester.getCenter(find.text('Title')).dx, card.center.dx);
    expect(
      tester.getSize(find.byType(LpButton).first).width,
      card.width - 2 * AppSpacing.xxl,
    );
    await tester.tap(find.text('Secondary link'));
    expect(secondary, 1);
  });

  testWidgets('the link keeps Figma spacing and a 48 tap area', (
    tester,
  ) async {
    await tester.pumpWidget(_host(block()));
    final Rect card = tester.getRect(find.byType(EmptyState));
    final Rect main = tester.getRect(find.byType(LpButton).first);
    final Rect link = tester.getRect(find.byType(LpButton).last);
    expect(link.height, LpButtonSizes.minTapTarget);
    // Touching, not overlapping: the link's tap area starts where the main
    // button ends.
    expect(link.top, main.bottom);
    // Figma: the visible 32 link sits 8 under the button and 20 above the
    // block's bottom edge.
    expect(link.top + EmptyState.linkInset - main.bottom, AppSpacing.sm);
    expect(card.bottom - (link.bottom - EmptyState.linkInset), AppSpacing.xl);
    // A tap in the invisible band just under the main button is the link's.
    await tester.tapAt(Offset(link.center.dx, link.top + 2));
    expect((primary, secondary), (0, 1));
  });

  testWidgets('with enlarged text the link keeps Figma gaps to its face', (
    tester,
  ) async {
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(textScaler: TextScaler.linear(2)),
        child: _host(block()),
      ),
    );
    final Rect card = tester.getRect(find.byType(EmptyState));
    final Rect main = tester.getRect(find.byType(LpButton).first);
    final Rect link = tester.getRect(find.byType(LpButton).last);
    // No inset: the full gap and padding sit outside the link's tap area,
    // so its taller face can't reach the button or the edge.
    expect(link.top - main.bottom, AppSpacing.sm);
    expect(card.bottom - link.bottom, AppSpacing.xl);
  });

  testWidgets('hidden parts take no space; emoji replaces the icon', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(const EmptyState(emoji: '🛡️', title: 'Title')),
    );
    expect(find.text('🛡️'), findsOneWidget);
    expect(find.byType(Icon), findsNothing);
    expect(find.text('Main CTA'), findsNothing);
  });

  testWidgets('a screen reader hears the title as a header', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(_host(block()));
    expect(
      tester.getSemantics(find.text('Title')),
      matchesSemantics(label: 'Title', isHeader: true),
    );
    expect(find.bySemanticsLabel('Main CTA'), findsOneWidget);
    handle.dispose();
  });
}
