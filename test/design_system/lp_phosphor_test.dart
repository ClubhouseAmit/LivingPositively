import 'package:flutter_test/flutter_test.dart';
import 'package:lp_phosphor/lp_phosphor.dart';

/// Checks the generated `packages/lp_phosphor` constants against Phosphor
/// 2.1.1 (`@phosphor-icons/web` style.css) for icons the LP-DS screens use.
void main() {
  test('Figma names map to Phosphor 2.1.1 codepoints', () {
    expect(PhosphorIcons.shieldStar.codePoint, 0xec34);
    expect(PhosphorIconsFill.shieldStar.codePoint, 0xec34);
    expect(PhosphorIcons.house.codePoint, 0xe2c2);
    expect(PhosphorIcons.magicWand.codePoint, 0xe6b6);
  });

  test('each class uses its own weight font from lp_phosphor', () {
    expect(PhosphorIcons.house.fontFamily, 'PhosphorRegular');
    expect(PhosphorIconsFill.house.fontFamily, 'PhosphorFill');
    expect(PhosphorIcons.house.fontPackage, 'lp_phosphor');
    expect(PhosphorIconsFill.house.fontPackage, 'lp_phosphor');
  });

  test('glyphs do not mirror in RTL (Figma draws Hebrew screens itself)', () {
    expect(PhosphorIcons.caretRight.matchTextDirection, isFalse);
    expect(PhosphorIconsFill.caretRight.matchTextDirection, isFalse);
  });
}
