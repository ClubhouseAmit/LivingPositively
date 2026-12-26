import 'package:flutter/widgets.dart' hide Text;
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter_test/flutter_test.dart';
import 'package:mazilon/design_system/tokens/color_tokens.dart';
import 'package:mazilon/design_system/tokens/colors.dart';
import 'package:mazilon/design_system/widgets/text.dart';
import 'package:mazilon/design_system/widgets/chip.dart';

/// No `MaterialApp` or `Theme`: only `Directionality` and the color tokens.
Widget _host(Widget child, {AppColorTokens colors = AppColorTokens.light}) {
  return Directionality(
    textDirection: TextDirection.ltr,
    child: AppColorScope(
      tokens: colors,
      child: Center(child: child),
    ),
  );
}

BoxDecoration _decoration(WidgetTester tester) {
  return tester
          .widget<DecoratedBox>(
            find.descendant(
              of: find.byType(Chip),
              matching: find.byType(DecoratedBox),
            ),
          )
          .decoration
      as BoxDecoration;
}

Color? _labelColor(WidgetTester tester) =>
    tester.widget<Text>(find.byType(Text)).color;

RenderParagraph _paragraph(WidgetTester tester) =>
    tester.renderObject<RenderParagraph>(find.byType(RichText));

/// A paragraph stretched past its text paints the text at its top-start
/// corner, so its box must be exactly its text (then centering the box
/// centers the letters) and centered in the chip.
void _expectLabelCentered(WidgetTester tester) {
  final RenderParagraph p = _paragraph(tester);
  expect(p.size, p.getDryLayout(BoxConstraints.loose(p.size)));
  expect(
    tester.getCenter(find.byType(RichText)),
    tester.getCenter(find.byType(Chip)),
  );
}

void main() {
  testWidgets('fires onPressed with no Material ancestor', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      _host(Chip(label: 'Walk', pressed: false, onPressed: () => taps++)),
    );
    await tester.tap(find.text('Walk'));
    expect(taps, 1);
  });

  testWidgets('fails loudly with no AppColorScope above', (tester) async {
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Chip(label: 'Walk', pressed: false, onPressed: () {}),
      ),
    );
    expect(tester.takeException(), isAssertionError);
  });

  testWidgets('a screen reader hears toggled and can press it', (
    tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    var taps = 0;
    await tester.pumpWidget(
      _host(Chip(label: 'Walk', pressed: true, onPressed: () => taps++)),
    );
    expect(
      tester.getSemantics(find.byType(Chip)),
      matchesSemantics(
        label: 'Walk',
        isButton: true,
        hasEnabledState: true,
        isEnabled: true,
        hasToggledState: true,
        isToggled: true,
        hasTapAction: true,
      ),
    );
    tester.semantics.tap(find.semantics.byLabel('Walk'));
    expect(taps, 1);
    handle.dispose();
  });

  testWidgets('idle is raised with a hairline border', (tester) async {
    await tester.pumpWidget(
      _host(Chip(label: 'Walk', pressed: false, onPressed: () {})),
    );
    final BoxDecoration d = _decoration(tester);
    expect(d.color, AppColors.surfaceRaised);
    expect((d.border! as Border).top.color, AppColors.effectHairline);
    expect(_labelColor(tester), AppColors.contentPrimary);
  });

  testWidgets('pressed uses the dark accent tokens under dark colors', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(
        Chip(label: 'Walk', pressed: true, onPressed: () {}),
        colors: AppColorTokens.dark,
      ),
    );
    final BoxDecoration d = _decoration(tester);
    expect(d.color, AppColors.darkAccentPrimary);
    expect((d.border! as Border).top.color, AppColors.darkAccentPrimary);
    expect(_labelColor(tester), AppColors.darkSurfaceWhite);
  });

  testWidgets('is 36 high with a 14px label centered on its own line', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(Chip(label: 'Walk', pressed: false, onPressed: () {})),
    );
    // The test font's 14px line is shorter than the 20 left inside the
    // padding, as Rubik's is, so the 36 floor applies.
    expect(tester.getSize(find.byType(Chip)).height, Chip.height);
    expect(_paragraph(tester).text.style!.fontSize, 14);
    _expectLabelCentered(tester);
  });

  testWidgets('keeps the label centered when given a wider width', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(
        SizedBox(
          width: 200,
          child: Chip(label: 'Walk', pressed: false, onPressed: () {}),
        ),
      ),
    );
    _expectLabelCentered(tester);
  });

  testWidgets('nearby text is not read as part of the chip', (tester) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    try {
      await tester.pumpWidget(
        _host(
          Semantics(
            container: true,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Pick what helps'),
                Chip(label: 'Walk', pressed: true, onPressed: () {}),
              ],
            ),
          ),
        ),
      );
      expect(
        find.semantics.byLabel('Walk').evaluate().single,
        matchesSemantics(
          label: 'Walk',
          isButton: true,
          hasEnabledState: true,
          isEnabled: true,
          hasToggledState: true,
          isToggled: true,
          hasTapAction: true,
        ),
      );
      expect(
        find.semantics.byLabel('Pick what helps').evaluate().single,
        matchesSemantics(label: 'Pick what helps'),
      );
    } finally {
      handle.dispose();
    }
  });
}
