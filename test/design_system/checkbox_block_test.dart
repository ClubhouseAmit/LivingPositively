import 'package:flutter/widgets.dart' hide Text;
import 'package:flutter/rendering.dart' show RenderParagraph, SemanticsAction;
import 'package:flutter_test/flutter_test.dart';
import 'package:mazilon/design_system/tokens/color_tokens.dart';
import 'package:mazilon/design_system/tokens/colors.dart';
import 'package:mazilon/design_system/tokens/spacing.dart';
import 'package:mazilon/design_system/widgets/checkbox_block.dart';
import 'package:mazilon/design_system/widgets/lp_checkbox.dart';
import 'package:mazilon/design_system/widgets/text.dart';

// A phone-width column, like the Figma screens.
const _screenWidth = 350.0;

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
        child: SizedBox(width: _screenWidth, child: child),
      ),
    ),
  );
}

RenderParagraph _paragraph(WidgetTester tester, String text) =>
    tester.renderObject(find.text(text));

void main() {
  testWidgets('tapping the title, description or box toggles', (
    tester,
  ) async {
    final values = <bool>[];
    await tester.pumpWidget(
      _host(
        CheckboxBlock(
          title: 'Physical activity',
          description: '15–30 min',
          checked: false,
          onChanged: values.add,
        ),
      ),
    );
    await tester.tap(find.text('Physical activity'));
    await tester.tap(find.text('15–30 min'));
    // The block takes the tap; the box itself ignores pointers.
    await tester.tap(find.byType(LpCheckbox), warnIfMissed: false);
    expect(values, [true, true, true]);
  });

  testWidgets('a checked block reports false and shows a checked box', (
    tester,
  ) async {
    final values = <bool>[];
    await tester.pumpWidget(
      _host(
        CheckboxBlock(title: 'Music', checked: true, onChanged: values.add),
      ),
    );
    expect(tester.widget<LpCheckbox>(find.byType(LpCheckbox)).value, isTrue);
    await tester.tap(find.text('Music'));
    expect(values, [false]);
  });

  testWidgets('a null onChanged dims it to half opacity', (tester) async {
    await tester.pumpWidget(
      _host(
        const CheckboxBlock(title: 'Music', checked: false, onChanged: null),
      ),
    );
    expect(
      tester.widget<Opacity>(find.byType(Opacity)).opacity,
      CheckboxBlock.disabledOpacity,
    );
  });

  // The test font makes both contents 28 high, like the box, so the block is
  // 4 + 28 + 4 with no 48 minimum, in a host that could give it 600.
  for (final String? description in [null, 'Dopamine']) {
    testWidgets('hugs its content at 36 high, description: $description', (
      tester,
    ) async {
      final values = <bool>[];
      await tester.pumpWidget(
        _host(
          CheckboxBlock(
            title: 'Music',
            description: description,
            checked: false,
            onChanged: values.add,
          ),
        ),
      );
      final Rect r = tester.getRect(find.byType(CheckboxBlock));
      expect(r.height, LpCheckbox.squareSize + 2 * AppSpacing.xs);
      await tester.tapAt(r.bottomRight - const Offset(2, 2));
      expect(values, [true]);
    });
  }

  testWidgets('a lone title is centered with the box', (tester) async {
    await tester.pumpWidget(
      _host(CheckboxBlock(title: 'Music', checked: false, onChanged: (_) {})),
    );
    final double middle = tester.getCenter(find.byType(CheckboxBlock)).dy;
    expect(tester.getCenter(find.byType(LpCheckbox)).dy, middle);
    expect(tester.getCenter(find.text('Music')).dy, middle);
  });

  testWidgets('with a description: box and title top 4 in, 8 apart', (
    tester,
  ) async {
    // Large text, so the text, not the box, sets the height.
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(textScaler: TextScaler.linear(2)),
        child: _host(
          CheckboxBlock(
            title: 'Music',
            description: 'Dopamine',
            checked: false,
            onChanged: (_) {},
          ),
        ),
      ),
    );
    final Rect block = tester.getRect(find.byType(CheckboxBlock));
    final Rect box = tester.getRect(find.byType(LpCheckbox));
    final Rect title = tester.getRect(find.text('Music'));
    final Rect desc = tester.getRect(find.text('Dopamine'));
    expect(box.top - block.top, AppSpacing.xs);
    expect(title.top - block.top, AppSpacing.xs);
    expect(block.bottom - desc.bottom, AppSpacing.xs);
    expect(title.left - box.right, AppSpacing.sm);
  });

  testWidgets('a screen reader hears one checkbox with title and description', (
    tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    final values = <bool>[];
    await tester.pumpWidget(
      _host(
        CheckboxBlock(
          title: 'Music',
          description: 'Dopamine',
          checked: true,
          onChanged: values.add,
        ),
      ),
    );
    expect(
      tester.getSemantics(find.byType(CheckboxBlock)),
      matchesSemantics(
        label: 'Music\nDopamine',
        hasCheckedState: true,
        isChecked: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    // The box's own node is folded in, so only one tap target exists.
    expect(
      find.semantics.byPredicate(
        (node) => node.getSemanticsData().hasAction(SemanticsAction.tap),
      ),
      findsOneWidget,
    );
    tester.semantics.tap(find.semantics.byLabel('Music\nDopamine'));
    expect(values, [false]);
    handle.dispose();
  });

  testWidgets('nearby text is not read as part of the checkbox', (
    tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await tester.pumpWidget(
      _host(
        Semantics(
          container: true,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Pick what helps'),
              CheckboxBlock(title: 'Music', checked: true, onChanged: (_) {}),
            ],
          ),
        ),
      ),
    );
    expect(find.semantics.byLabel('Music'), findsOneWidget);
    expect(find.semantics.byLabel('Pick what helps'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('a disabled block reads as disabled with no tap action', (
    tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await tester.pumpWidget(
      _host(
        const CheckboxBlock(title: 'Music', checked: false, onChanged: null),
      ),
    );
    expect(
      tester.getSemantics(find.byType(CheckboxBlock)),
      matchesSemantics(
        label: 'Music',
        hasCheckedState: true,
        hasEnabledState: true,
      ),
    );
    handle.dispose();
  });

  testWidgets('light: 16px primary title, 12px secondary description', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(
        CheckboxBlock(
          title: 'Music',
          description: 'Dopamine',
          checked: false,
          onChanged: (_) {},
        ),
      ),
    );
    final RenderParagraph title = _paragraph(tester, 'Music');
    final RenderParagraph desc = _paragraph(tester, 'Dopamine');
    expect(title.text.style!.fontSize, 16);
    expect(title.text.style!.color, AppColors.contentPrimary);
    expect(desc.text.style!.fontSize, 12);
    expect(desc.text.style!.color, AppColors.contentSecondary);
    expect(
      tester.widget<LpCheckbox>(find.byType(LpCheckbox)).variant,
      LpCheckboxVariant.square,
    );
  });

  testWidgets('dark: uses the dark tokens', (tester) async {
    await tester.pumpWidget(
      _host(
        CheckboxBlock(
          title: 'Music',
          description: 'Dopamine',
          checked: false,
          onChanged: (_) {},
        ),
        colors: AppColorTokens.dark,
      ),
    );
    expect(
      _paragraph(tester, 'Music').text.style!.color,
      AppColors.darkContentPrimary,
    );
    expect(
      _paragraph(tester, 'Dopamine').text.style!.color,
      AppColors.darkContentSecondary,
    );
  });

  testWidgets('in RTL the box is on the right of the title', (tester) async {
    await tester.pumpWidget(
      _host(
        CheckboxBlock(title: 'לשמוע מוזיקה', checked: false, onChanged: (_) {}),
        direction: TextDirection.rtl,
      ),
    );
    expect(
      tester.getCenter(find.byType(LpCheckbox)).dx,
      greaterThan(tester.getCenter(find.text('לשמוע מוזיקה')).dx),
    );
  });

  testWidgets('a long title and large text wrap without overflow', (
    tester,
  ) async {
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(textScaler: TextScaler.linear(2)),
        child: _host(
          CheckboxBlock(
            title: 'Time with the people you love, or with pets',
            description: 'Oxytocin · 15–30 min, 3–5/week',
            checked: false,
            onChanged: (_) {},
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  });
}
