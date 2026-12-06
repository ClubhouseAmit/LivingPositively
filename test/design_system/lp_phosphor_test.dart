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

  test('icons Material mirrors mirror in RTL, others keep their shape', () {
    expect(PhosphorIcons.caretRight.matchTextDirection, isTrue);
    expect(PhosphorIconsFill.arrowLeft.matchTextDirection, isTrue);
    expect(PhosphorIcons.paperPlaneRight.matchTextDirection, isTrue); // send
    expect(PhosphorIcons.arrowClockwise.matchTextDirection, isTrue); // redo
    // Refresh/sync, sign-out, numbered list, question and media don't.
    expect(PhosphorIcons.arrowsClockwise.matchTextDirection, isFalse);
    expect(PhosphorIcons.signOut.matchTextDirection, isFalse);
    expect(PhosphorIcons.listNumbers.matchTextDirection, isFalse);
    expect(PhosphorIcons.question.matchTextDirection, isFalse);
    expect(PhosphorIcons.skipForward.matchTextDirection, isFalse);
  });
}
