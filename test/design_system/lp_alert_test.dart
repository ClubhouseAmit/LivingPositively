import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter/widgets.dart' hide Text;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lp_phosphor/lp_phosphor.dart';
import 'package:mazilon/design_system/tokens/color_tokens.dart';
import 'package:mazilon/design_system/tokens/colors.dart';
import 'package:mazilon/design_system/widgets/lp_alert.dart';

/// No `MaterialApp` or `Theme`: only `Directionality` and the color tokens.
Widget _host(Widget child, {AppColorTokens colors = AppColorTokens.light}) {
  return Directionality(
    textDirection: TextDirection.ltr,
    child: AppColorScope(
      tokens: colors,
      child: Center(child: SizedBox(width: 343, child: child)),
    ),
  );
}

Color _background(WidgetTester tester) {
  final box = tester.widget<DecoratedBox>(
    find
        .descendant(
          of: find.byType(LpAlert),
          matching: find.byType(DecoratedBox),
        )
        .first,
  );
  return (box.decoration as BoxDecoration).color!;
}

/// The `assets/icons/` SVGs drawn, by asset name, with their color filter.
Map<String, ColorFilter?> _svgs(WidgetTester tester) => {
  for (final SvgPicture svg in tester.widgetList<SvgPicture>(
    find.byType(SvgPicture),
  ))
    (svg.bytesLoader as SvgAssetLoader).assetName: svg.colorFilter,
};

ColorFilter _tint(Color color) => ColorFilter.mode(color, BlendMode.srcIn);

Color? _textColor(WidgetTester tester, String text) =>
    tester.renderObject<RenderParagraph>(find.text(text)).text.style?.color;

void main() {
  // Expected values written out from AppColors, not read back from the
  // token sets, so a token wired to the wrong constant fails.
  const expected = {
    (LpAlertVariant.info, false): (
      AppColors.notificationsInfoBg,
      AppColors.contentPrimary,
    ),
    (LpAlertVariant.warning, false): (
      AppColors.notificationsWarningBg,
      AppColors.notificationsWarningContent,
    ),
    (LpAlertVariant.error, false): (
      AppColors.notificationsErrorBg,
      AppColors.notificationsErrorContent,
    ),
    (LpAlertVariant.success, false): (
      AppColors.notificationsSuccessBg,
      AppColors.notificationsSuccessContent,
    ),
    (LpAlertVariant.info, true): (
      AppColors.darkNotificationsInfoBg,
      AppColors.darkContentPrimary,
    ),
    (LpAlertVariant.warning, true): (
      AppColors.darkNotificationsWarningBg,
      AppColors.darkNotificationsWarningContent,
    ),
    (LpAlertVariant.error, true): (
      AppColors.darkNotificationsErrorBg,
      AppColors.darkNotificationsErrorContent,
    ),
    (LpAlertVariant.success, true): (
      AppColors.darkNotificationsSuccessBg,
      AppColors.darkNotificationsSuccessContent,
    ),
  };

  // Figma's default icon per severity.
  const svgs = {
    LpAlertVariant.info: 'assets/icons/info.svg',
    LpAlertVariant.warning: 'assets/icons/alert_triangle.svg',
    LpAlertVariant.error: 'assets/icons/close_circle_new.svg',
    LpAlertVariant.success: 'assets/icons/check_circle_empty.svg',
  };

  for (final MapEntry(key: (variant, dark), value: (bg, fg))
      in expected.entries) {
    testWidgets('${variant.name} in ${dark ? 'dark' : 'light'}', (
      tester,
    ) async {
      await tester.pumpWidget(
        _host(
          LpAlert(
            variant: variant,
            title: 'Title',
            message: 'Message',
            showChevron: true,
          ),
          colors: dark ? AppColorTokens.dark : AppColorTokens.light,
        ),
      );
      expect(_background(tester), bg);
      expect(_textColor(tester, 'Title'), fg);
      expect(_textColor(tester, 'Message'), fg);
      expect(_svgs(tester), {
        svgs[variant]!: _tint(fg),
        'assets/icons/chevron_right.svg': _tint(fg),
      });
      expect(find.byType(Icon), findsNothing);
    });
  }

  testWidgets('icons take Figma sizes; the chevron mirrors in RTL', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(const LpAlert(title: 'Title', showChevron: true)),
    );
    final [SvgPicture icon, SvgPicture chevron] = tester
        .widgetList<SvgPicture>(find.byType(SvgPicture))
        .toList();
    expect((icon.width, icon.height), (16.0, 16.0));
    expect(icon.matchTextDirection, isFalse);
    expect((chevron.width, chevron.height), (24.0, 24.0));
    expect(chevron.matchTextDirection, isTrue);
  });

  testWidgets('a Phosphor icon swaps the default one', (tester) async {
    await tester.pumpWidget(
      _host(
        const LpAlert(
          variant: LpAlertVariant.success,
          icon: PhosphorIcons.shieldStar,
          title: 'Title',
        ),
      ),
    );
    final Icon icon = tester.widget<Icon>(find.byType(Icon));
    expect(icon.icon, PhosphorIcons.shieldStar);
    expect(icon.size, 16);
    expect(icon.color, AppColors.notificationsSuccessContent);
    expect(find.byType(SvgPicture), findsNothing);
  });

  testWidgets('iconAsset swaps in another custom SVG, tinted', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(
        const LpAlert(
          variant: LpAlertVariant.error,
          iconAsset: 'assets/icons/sos.svg',
          title: 'Title',
        ),
      ),
    );
    expect(_svgs(tester), {
      'assets/icons/sos.svg': _tint(AppColors.notificationsErrorContent),
    });
    expect(find.byType(Icon), findsNothing);
  });

  testWidgets('no chevron unless asked, as in Figma', (tester) async {
    await tester.pumpWidget(_host(const LpAlert(title: 'Title')));
    expect(_svgs(tester).keys, ['assets/icons/info.svg']);
  });

  testWidgets('a screen reader hears title and message as one node', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      _host(
        const LpAlert(
          title: 'Saved',
          message: 'Your plan is up to date',
        ),
      ),
    );
    expect(
      find.bySemanticsLabel('Saved\nYour plan is up to date'),
      findsOneWidget,
    );
    expect(
      tester.getSemantics(find.byType(LpAlert)),
      isSemantics(isButton: false, hasTapAction: false),
    );
    handle.dispose();
  });

  testWidgets('with onTap it is one labeled button, tappable anywhere', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    var taps = 0;
    await tester.pumpWidget(
      _host(
        LpAlert(
          title: 'Settings',
          message: 'Open settings',
          showChevron: true,
          onTap: () => taps++,
        ),
      ),
    );
    await tester.tap(find.text('Open settings'));
    await tester.tap(find.byType(SvgPicture).last); // the chevron
    expect(taps, 2);
    // The text and the tap are on the same node: no unlabeled button stop.
    final Finder node = find.bySemanticsLabel('Settings\nOpen settings');
    expect(node, findsOneWidget);
    expect(
      tester.getSemantics(node),
      isSemantics(
        label: 'Settings\nOpen settings',
        isButton: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
  });

  testWidgets('a title alone is enough', (tester) async {
    await tester.pumpWidget(
      _host(const LpAlert(title: 'Only a title')),
    );
    expect(find.text('Only a title'), findsOneWidget);
    expect(find.byType(LpAlert), findsOneWidget);
  });
}
