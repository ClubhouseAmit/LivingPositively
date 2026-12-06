# lp_phosphor

The Phosphor icons on the LP-DS Figma icons page, as const `IconData`.
Phosphor **2.1.1** (the version the Figma page matches), **Regular and Fill
only**, the two weights LP-DS screens use.

```dart
import 'package:lp_phosphor/lp_phosphor.dart';

LpButton.icon(icon: PhosphorIcons.shieldStar, ...)      // Figma ShieldStar, Regular
LpButton.icon(icon: PhosphorIconsFill.shieldStar, ...)  // Figma ShieldStar, Fill
```

## Using a new icon

There's nothing to add: every Phosphor 2.1.1 icon is already here. Take the
Figma name, lower-case the first letter, and pick the class for the weight
Figma shows (`ShieldStar`, Fill → `PhosphorIconsFill.shieldStar`). Release
builds keep only the glyphs the app uses.

If the Figma icon isn't Phosphor (no match here, e.g. `sos`, `Apple`,
`Google`), it's a custom icon: export it as an SVG into `assets/icons/`
(DESIGN.md §3.10).

## Why only two weights

Flutter shrinks an icon font to the glyphs the code uses, but only if the code
uses at least one glyph from that font. A weight nobody uses ships whole, about
0.5 MB each. So this package carries only the weights LP-DS uses. If Figma
starts using another weight, add it (below) in the same change as its first use.

## Right-to-left

An icon mirrors in right-to-left layouts (`matchTextDirection: true`) when
Flutter's Material set mirrors its equivalent: every `arrow…` and `caret…`
icon except refresh/sync (`arrowsClockwise`, `arrowsCounterClockwise`), plus
send (`paperPlaneRight`, `paperPlaneTilt`), `backspace`, bulleted lists,
`starHalf`, trend and chart lines, call and flight arrows, and text indent.
The full list, with the Material name for each, is in `tool/generate.dart`;
when in doubt, follow Material.

Write them as in the left-to-right design: `caretRight` for "next" points
right in English and left in Hebrew and Arabic. Every other icon keeps its
shape, as Figma draws it. Deliberate exceptions: `question` doesn't mirror
(Material mirrors `help` for Arabic's "؟"; Hebrew, the main language, uses
"?"), and neither do `listNumbers` (its digits would read backwards), media
controls or sign-in/out, as in Material.

## Updating or adding a weight

1. Download the release that matches the Figma page:
   `npm pack @phosphor-icons/web@2.1.1`, then unpack it (`tar xzf
   phosphor-icons-web-2.1.1.tgz`). This gives a `package/` folder.
2. To add a weight, add a line to `_weights` in `tool/generate.dart` and a font
   entry in `pubspec.yaml`.
3. From this folder: `dart run tool/generate.dart <path to package/>`. It copies
   the fonts and rewrites `lib/src/*.g.dart`.

Fonts and icon data: Phosphor Icons, MIT (see `LICENSE`).
