---
name: Metsilon (Mazilon)
description: A supportive mental health app providing crisis plan tools, gratitude lists, and positive reflection.
version: 1.0.0
tags: [mental-health, wellness, support, minimal]
colorTokens:
  accentPrimary: "0xFFB44FDD"
  darkAccentPrimary: "0xFFB968D9"
  accentContainer: "0xFFE8DDFF"
  surfaceCanvas: "0xFFF4EFE8"
  surfaceRaised: "0xFFFBF9F6"
  contentPrimary: "0xFF16264A"
  statusSuccess: "0xFF256C41"
  statusDanger: "0xFFB3261E"
  darkLogoOutline: "0xFFFFFFFF"
borderRadii:
  button: 20
  card: 16
  input: 10
  badge: 50
  dashedAddSlot: 24
shadows:
  sheet: { color: "0x14000000", offset: [0, -11], blur: 28 }
  card: { color: "0x7AF1EDEA", offset: [0, 3], blur: 11 }
  active: { color: "0x990F2851", offset: [0, 4], blur: 12 }
---

# Metsilon (Mazilon) Design System (DESIGN.md)

This file defines the core design philosophy, styling tokens, and base reusable components of the Metsilon application. It serves as the primary instructions file for developers and AI agents generating or modifying UI components.

---

## 1. Product & Principles

### Product Purpose & Audience

Metsilon (Mazilon) serves individuals in highly vulnerable or distressed moments by providing personal safety planning, gratitude journaling, positive self-reflection, and low-friction emergency contact access. In these moments of limited attention and emotional bandwidth, the interface acts as a supportive companion.

### Brand Personality & Tone

- **Calm & Safe:** The interface should feel steady, steadying, and warm rather than clinical, complex, or attention-seeking.
- **Practical & Low-Pressure:** It must prioritize action over styling, minimizing mental load and clutter in crisis moments.

### Core Design Principles

1.  **Crisis First:** Emergency contact access must remain reachable and prominent in every app state.
2.  **Single Clear Next Action:** Distressed users are guided by one primary action, avoiding walls of choices or dense text blocks.
3.  **Predictable & Responsive:** Layouts must behave consistently across Hebrew (RTL), English (LTR), text scaling, and various screen widths.
4.  **Local Alignment:** All component behavior and styling must align with established boundaries in the codebase.

---

## 1A. LP-DS migration (in progress)

The app is moving to the LP-DS Figma design gradually. The existing
design-system widgets (`Button`, `Card`, `Text`, `Sheet`, …) are already on
screens, so **an existing arm or shared line of an existing widget is never
edited to the new look**: that would change screens nobody migrated.

> This section is the working approach while #441 is discussed. If #441 settles
> differently, this section changes to match it.
>
> No script checks these rules (AGENTS.md section 0 is the only checked set).
> They are enforced in review: a PR that breaks one needs a reason in its
> description.

### How each widget is built

Rules inside every widget (from #441, after shadcn/ui + CVA): a new *behavior*
is a new widget, a new *look* is a new variant key. Variants and sizes are
enums, with defaults in the constructor. State (`pressed`, `disabled`, `index`,
`checked`) is a prop, never a variant key. An icon is a slot on the widget
(`Widget?` / `IconData?`), not a separate `IconButton` class. Every value comes
from a token.

Which file the work goes in depends on the case:

| Case | Example | Where |
|---|---|---|
| **Redesign of an existing control**: Figma changes more than color (geometry, borders, pressed behavior, sizes, dark mode) | `Button` → `LpButton` | New `lp_<name>.dart`, class `Lp<Name>`, built from Figma. When the last screen moves over, delete the old widget and rename `Lp<Name>` → `<Name>`. |
| **New control** with no old version | `Chip`, `Tabs`, `ListRow` | `<name>.dart`, plain name, no `Lp` prefix. |
| **Color-only new look** on an existing control | `Alert` `info` / `warning` / `success`, if Figma only changes colors | Extend the existing file: one new enum value and one new `switch` arm. Existing arms unchanged; the default stays today's look. |

If you can't tell whether a change is color-only, it isn't: use the first row.
The color-only row also needs the widget to read its colors from
`context.colors` already (§2.1). Most existing widgets read light-only
`AppColors` constants, so a new arm there would ignore dark mode: use the
first row instead.

`LpButton` is the reference for the first row.

### Phase 1 — widgets (now)

- Build the widgets above from the Figma file, not from an existing widget's
  look.
- Do not put the new widgets on screens yet, and do not migrate screens.
- A human decides when phase 1 is done.

### Phase 2 — screens (later, one at a time)

- Migrate a whole screen in one change: when done, the screen uses only the
  new design (`Lp*` widgets, new controls, new variant keys), not a mix of old
  and new.
- One screen per change, and only the screen you were asked to migrate.
- If a screen needs a component the new design has no widget for yet, stop and
  ask: build the widget first (phase 1 work), do not hand-roll it in the screen.
- An old widget or variant is deleted once no screen uses it.
- **Known gap: keyboard.** The design-system widgets (old and LP-DS) can't
  be reached with Tab or activated with Space/Enter; the Material widgets
  most screens use today can. Screen readers are unaffected (each widget sets
  its semantics). Before a migrated screen ships on web, add keyboard support
  to every design-system widget in one change, with a focus look from the
  designer.

Which new widgets exist and which screens use them is read from the code
(`lib/design_system/widgets/`, and grep for `Lp` in a screen), not listed here,
so it cannot go stale.

### External references

When Figma does not settle how a component should behave, two libraries are
references for **patterns only**:

- [shadcn/ui](https://ui.shadcn.com/docs/components): which components exist,
  their usual variants, and accessibility behavior (focus, keyboard, screen
  reader).
- [CVA](https://cva.style): the shape of a component's options — a fixed set of
  variants as enums, defaults, all styling decided inside the widget.

Order of authority: LP-DS Figma, then this file's tokens, then these
references. Never take from them: values (colors, radii, spacing), Tailwind
class names, npm packages, or CVA's `class`/`className` escape hatch. A
design-system widget has no "extra style" parameter; spacing around it is the
caller's `Padding` with an `AppSpacing` token, and a genuinely new look is a
new variant.

---

## 2. Design Tokens

### 2.1 Colors

Source of truth: the LP-DS Figma file, page **Colors**, frame "Variables
Documentation - Color Tokens" (node 88:332). Every Figma variable is an
`AppColors` constant in `lib/design_system/tokens/colors.dart`: the light-mode
value under the camelCased Figma name, the dark-mode value under the same name
prefixed with `dark`. Alpha variants carry the opacity in the hex alpha byte.

**New code asks for a color by name and never checks the mode:**

```dart
color: context.colors.surfaceSunken,
```

`context.colors` (`lib/design_system/tokens/color_tokens.dart`) is
`AppColorTokens`, the Figma tokens for the current mode. `appBuilder`
(`lib/features/shell/ui/app_builder.dart`) sets it once on every app root
from the mode `MaterialApp` resolved from the user's setting. A token missing
from `AppColorTokens` is added there (to both `light` and `dark`) by the
first widget that needs it. `AppColors.darkX` is read only where the sets are
built (AGENTS.md 0.16). `Theme.of(context).colorScheme` is for Material's own
widgets, not LP-DS ones. A test or preview wraps its widget in
`AppColorScope`; without one, `context.colors` fails in debug.

| Figma token | `AppColors` (light / dark) | Light | Dark |
| :-- | :-- | :-- | :-- |
| `accent/container` | `accentContainer` / `darkAccentContainer` | `#E8DDFF` | `#4F378B` |
| `accent/highlight` | `accentHighlight` / `darkAccentHighlight` | `#F2ED4E` | `#D8D34A` |
| `accent/muted` | `accentMuted` / `darkAccentMuted` | `#DC9BF6` | `#DD89FF` |
| `accent/on-container` | `accentOnContainer` / `darkAccentOnContainer` | `#22005D` | `#EADDFF` |
| `accent/pressed` | `accentPressed` / `darkAccentPressed` | `#963CBA` | `#A94DCE` |
| `accent/primary` | `accentPrimary` / `darkAccentPrimary` | `#B44FDD` | `#B968D9` |
| `accent/wash` | `accentWash` / `darkAccentWash` | `#EFE9FE` | `#2C2440` |
| `action/emergency` | `actionEmergency` / `darkActionEmergency` | `#33373D` | `#7C838E` |
| `content/on-accent` | `contentOnAccent` / `darkContentOnAccent` | `#FFFFFF` | `#2A1A5E` |
| `content/on-emergency` | `contentOnEmergency` / `darkContentOnEmergency` | `#FFFFFF` | `#FFFFFF` |
| `content/on-inverse` | `contentOnInverse` / `darkContentOnInverse` | `#F5EFF7` | `#322F35` |
| `content/placeholder` | `contentPlaceholder` / `darkContentPlaceholder` | `#5C6066` | `#7A736B` |
| `content/primary` | `contentPrimary` / `darkContentPrimary` | `#16264A` | `#F2EDE6` |
| `content/primary 12%` | `contentPrimary12` / `darkContentPrimary12` | `#16264A @12%` | `#F2EDE6 @12%` |
| `content/secondary` | `contentSecondary` / `darkContentSecondary` | `#596271` | `#C0B9B2` |
| `content/tertiary` | `contentTertiary` / `darkContentTertiary` | `#B6BCC6` | `#6A635C` |
| `effect/hairline` | `effectHairline` / `darkEffectHairline` | `#D5CAC1` | `#4F4740` |
| `effect/highlight` | `effectHighlight` / `darkEffectHighlight` | `#FFFFFF @55%` | `#FFFFFF @16%` |
| `effect/scrim` | `effectScrim` / `darkEffectScrim` | `#000000 @32%` | `#000000 @60%` |
| `effect/shadow` | `effectShadow` / `darkEffectShadow` | `#16264A @7%` | `#000000 @50%` |
| `nav/inactive` | `navInactive` / `darkNavInactive` | `#8A8E97` | `#8A8279` |
| `notifications/error-bg` | `notificationsErrorBg` / `darkNotificationsErrorBg` | `#FFF5F7` | `#FDC4D0` |
| `notifications/error-content` | `notificationsErrorContent` / `darkNotificationsErrorContent` | `#C7364C` | `#7A212F` |
| `notifications/info-bg` | `notificationsInfoBg` / `darkNotificationsInfoBg` | `#F3F7FF` | `#5C81CB` |
| `notifications/success-bg` | `notificationsSuccessBg` / `darkNotificationsSuccessBg` | `#EEFFF9` | `#94F4D2` |
| `notifications/success-content` | `notificationsSuccessContent` / `darkNotificationsSuccessContent` | `#009C63` | `#006942` |
| `notifications/warning-bg` | `notificationsWarningBg` / `darkNotificationsWarningBg` | `#FFFAEA` | `#FFF1C4` |
| `notifications/warning-content` | `notificationsWarningContent` / `darkNotificationsWarningContent` | `#994200` | `#662C00` |
| `plan/professional` | `planProfessional` / `darkPlanProfessional` | `#3A5BA9` | `#B4C5FF` |
| `plan/professional-container` | `planProfessionalContainer` / `darkPlanProfessionalContainer` | `#DBE1FF` | `#22407F` |
| `plan/support` | `planSupport` / `darkPlanSupport` | `#206A50` | `#8CD6B4` |
| `plan/support-container` | `planSupportContainer` / `darkPlanSupportContainer` | `#A8F2CF` | `#0C4A34` |
| `plan/trigger` | `planTrigger` / `darkPlanTrigger` | `#8F4B45` | `#FFB4AB` |
| `plan/trigger-container` | `planTriggerContainer` / `darkPlanTriggerContainer` | `#FFDAD5` | `#5F1F1B` |
| `plan/warning` | `planWarning` / `darkPlanWarning` | `#8B5000` | `#FFB77C` |
| `plan/warning-container` | `planWarningContainer` / `darkPlanWarningContainer` | `#FFDCC2` | `#5C3600` |
| `plan/wellness` | `planWellness` / `darkPlanWellness` | `#6A4FBF` | `#D0BCFF` |
| `plan/wellness-container` | `planWellnessContainer` / `darkPlanWellnessContainer` | `#E8DDFF` | `#4F378B` |
| `status/danger` | `statusDanger` / `darkStatusDanger` | `#B3261E` | `#F2B8B5` |
| `status/danger-container` | `statusDangerContainer` / `darkStatusDangerContainer` | `#F9DEDC` | `#8C1D18` |
| `status/success` | `statusSuccess` / `darkStatusSuccess` | `#256C41` | `#7FE0A5` |
| `status/success-container` | `statusSuccessContainer` / `darkStatusSuccessContainer` | `#A8F2C0` | `#1E5236` |
| `surface/backdrop` | `surfaceBackdrop` / `darkSurfaceBackdrop` | `#DFDAD3` | `#0E0D0C` |
| `surface/canvas` | `surfaceCanvas` / `darkSurfaceCanvas` | `#F4EFE8` | `#161412` |
| `surface/disabled` | `surfaceDisabled` / `darkSurfaceDisabled` | `#EBE4DA @75%` | `#241B1B` |
| `surface/featured` | `surfaceFeatured` / `darkSurfaceFeatured` | `#14264C` | `#2A2438` |
| `surface/inverse` | `surfaceInverse` / `darkSurfaceInverse` | `#322F35` | `#E9E1DA` |
| `surface/raised` | `surfaceRaised` / `darkSurfaceRaised` | `#FBF9F6` | `#221F1C` |
| `surface/raised-high` | `surfaceRaisedHigh` / `darkSurfaceRaisedHigh` | `#FFFFFF` | `#2B2725` |
| `surface/raised-highest` | `surfaceRaisedHighest` / `darkSurfaceRaisedHighest` | `#F2EBE4` | `#363230` |
| `surface/raised-highest 90` | `surfaceRaisedHighest90` / `darkSurfaceRaisedHighest90` | `#F2EBE4 @90%` | `#363230 @90%` |
| `surface/sunken` | `surfaceSunken` / `darkSurfaceSunken` | `#D1CBC2` | `#4D4A47` |
| `surface/sunken more` | `surfaceSunkenMore` / `darkSurfaceSunkenMore` | `#BAB5AD` | `#4D4A47` |
| `surface/white` | `surfaceWhite` / `darkSurfaceWhite` | `#FFFFFF` | `#FFFFFF` |
| `surface/white 75` | `surfaceWhite75` / `darkSurfaceWhite75` | `#FFFFFF @75%` | `#FFFFFF @75%` |

**Theme mapping** (`lib/util/async/app_theme.dart`, same in both modes):
`primary` → accent/primary · `primaryContainer`, `secondary` → accent/container ·
`tertiary` → status/success · `surface` → surface/raised · `onSurface` →
content/primary · `onSurfaceVariant` → content/secondary · `error` →
status/danger · `outline` → content/secondary (it is read as muted text;
content/tertiary is under 4.5:1) · `outlineVariant`, dividers, input
borders → effect/hairline · `surfaceContainerHighest` → surface/raised-highest ·
scaffold → surface/canvas · cards → surface/raised-high. Figma has no
`on-danger` / `on-success` token yet, so `onError` / `onTertiary` use
content/on-accent.

**Known contrast gaps (shipped as designed, tracked in #433):**
- `content/on-accent` on `accent/primary` — the primary button label — is
  4.12:1 (light) / 4.29:1 (dark), under WCAG AA's 4.5:1 for normal text.
- `LpButton` emphasis labels with `surface/white`, as the Figma dark screens
  do, not `content/on-accent`: 4.12:1 (light) / 3.47:1 (dark).
- `notifications/success-content` on `notifications/success-bg` (`LpAlert`
  success text) is 3.42:1 (light), under 4.5:1.
- `LpAlert` info text (content/primary) on `notifications/info-bg` is 3.3:1
  (dark), under 4.5:1.
- `effect/hairline` as an idle input border is 1.6:1 (light) / 1.4:1 (dark),
  under WCAG 1.4.11's 3:1 for component boundaries. Fine for dividers.
- `LpSwitch` off: the `surface/sunken more` track on `surface/canvas` is
  1.8:1 (light) / 2.1:1 (dark), and the `surface/white` knob on the track
  is 2.0:1 in light (8.8:1 in dark), under WCAG 1.4.11's 3:1. Asked the
  designer. Disabled is fainter (1.3:1 / 1.4:1) but WCAG exempts it.
- `LpTextField` idle box on `surface/sunken`: the placeholder label
  (`content/placeholder`) is 3.9:1 (light) / 1.9:1 (dark), and a filled
  field's label (`content/secondary`) is 3.8:1 in light, under WCAG AA's
  4.5:1 for normal text. It dropped when `surface/sunken` changed for the
  Toggle. Asked the designer.

#### Legacy aliases (do not use in new code)

The pre-#431 names still compile and now point at Figma tokens. They will be
deleted once nothing reads them.

| Legacy | Now | Legacy (dark) | Now |
| :-- | :-- | :-- | :-- |
| `primary` | `accentPrimary` | `darkPrimary` | `darkAccentPrimary` |
| `onPrimary`, `onError`, `onSuccess` | `contentOnAccent` | `darkOnPrimary`, `darkOnError`, `darkOnSuccess` | `darkContentOnAccent` |
| `secondary` | `accentContainer` | `darkSecondary` | `darkAccentContainer` |
| `onSecondary` | `accentOnContainer` | `darkOnSecondary` | `darkAccentOnContainer` |
| `surface` | `surfaceRaised` | `darkSurface`, `darkNavBackground` | `darkSurfaceRaised` |
| `white` | `surfaceRaisedHigh` | `darkSurfaceContainer` | `darkSurfaceRaisedHigh` |
| `pageBackground` | `surfaceCanvas` | `darkPageBackground` | `darkSurfaceCanvas` |
| `onSurface` | `contentPrimary` | `darkOnSurface` | `darkContentPrimary` |
| `error` | `statusDanger` | `darkError` | `darkStatusDanger` |
| `success` | `statusSuccess` | `darkSuccess` | `darkStatusSuccess` |
| `neutralLight` | `effectHairline` | `darkOutline` | `darkContentSecondary` |
| `neutralDark` | `contentSecondary` | | |
| `mutedForeground` | `contentSecondary` | | |

#### Not yet in Figma

| Token | Value | Purpose |
| :-- | :-- | :-- |
| `progressTrack` | `0xFFD9D9D9` | Inactive progress-dot fill (same in both modes) |
| `suggestionCardOutline` | `0xFF01B99F` | Dashed border on an unselected onboarding-suggestion card (same in both modes) |
| `darkLogoOutline` | `0xFFFFFFFF` | Lower-letter outline in the dark-mode logo only; artwork exception, not a text foreground |
| `pdfTint` | `0xfaf6fd` | PDF-export tint, kept byte-identical |

### 2.2 Typography (Font Family: Heebo, Rubik in Hebrew)

The font family depends on the app language, as in the Figma variable
`font/family/FontFamily`:

| App language | Family | `AppTypeScale` |
|---|---|---|
| Hebrew | **Rubik** | `hebrewFamily` |
| English, Arabic, none | **Heebo** | `family` |

Both are bundled in `fonts/` at weights 400, 500, 600, 700 and 800 under the
SIL Open Font License (`fonts/Heebo-OFL.txt`, `fonts/Rubik-OFL.txt`). Sizes
and weights are the same in both languages.

Tokens carry no `fontFamily`. `AppTypeScale.familyFor(locale)` picks it, and
only two places call it: the design-system `Text` / `TextField`, and the
theme (`buildLightTheme(locale)` / `buildDarkTheme(locale)`). Every other
widget inherits the family from the theme — **never write
`fontFamily: 'Heebo'` in a widget**, or it stays Heebo in Hebrew.

`main.dart` passes the app language to the theme. Widgets that still
hard-code `fontFamily: 'Heebo'` stay Heebo in Hebrew until they move to the
design-system widgets or drop that line.

Source of truth: the LP-DS Figma file, page **Typography** (node 7:193). Every
Figma text style is an `AppTypeScale` token in
`lib/design_system/tokens/type_scale.dart`, camelCased from its Figma name
(`Heading/H1` → `AppTypeScale.headingH1`).

Where the line height below says *auto*, Figma uses the font's own line height:
1.46875 × size for Heebo, 1.185 × for Rubik. The token leaves `height` unset,
and Flutter renders the same thing. So Hebrew lines are shorter than English
ones — by design: Figma's Hebrew text fields hug Title/Base 16px to 19px and
Body/XSmall 14px to 17px. A fixed line height is set as `height`.

| Figma style | `AppTypeScale` | Size / weight | Line height |
|---|---|---|---|
| Display/Huge ExtraBold | `displayHugeExtraBold` | 68 / 800 | 74 |
| Display/Huge Regular | `displayHugeRegular` | 68 / 400 | 74 |
| Display/Hero ExtraBold | `displayHeroExtraBold` | 34 / 800 | 44 |
| Display/Hero regular | `displayHeroRegular` | 34 / 400 | 44 |
| Heading/H1 | `headingH1` | 28 / 500 | auto |
| Heading/H2 | `headingH2` | 22 / 600 | auto |
| Heading/H3 | `headingH3` | 20 / 700 | auto |
| Heading/H4 | `headingH4` | 17 / 700 | auto |
| Title/Large | `titleLarge` | 17 / 600 | auto |
| Title/Base | `titleBase` | 16 / 400 | auto |
| Title/Base Bold | `titleBaseBold` | 16 / 700 | 20 |
| Title/Small | `titleSmall` | 15 / 600 | auto |
| Title/Small Bold | `titleSmallBold` | 15 / 700 | auto |
| Title/Small Bold Uppercase | `titleSmallBoldUppercase` | 12 / 600, uppercase | auto |
| Body/Large | `bodyLarge` | 17 / 400 | auto |
| Body/Base | `bodyBase` | 16 / 400 | auto |
| Body/Base Medium | `bodyBaseMedium` | 16 / 500 | auto |
| Body/Base Paragraph | `bodyBaseParagraph` | 16 / 400 | 22 |
| Body/Small | `bodySmall` | 15 / 400 | auto |
| Body/Small Paragraph | `bodySmallParagraph` | 15 / 400 | 20 |
| Body/XSmall | `bodyXSmall` | 14 / 400 | auto |
| Label/Large | `labelLarge` | 14 / 600 | auto |
| Label/Large Uppercase | `labelLargeUppercase` | 14 / 600, uppercase | auto |
| Label/Base | `labelBase` | 13 / 600 | auto |
| Label/Small | `labelSmall` | 12 / 600 | auto |
| Caption/Base | `captionBase` | 13 / 400 | auto |
| Caption/Small | `captionSmall` | 12 / 400, letter spacing 0.06 | 18 |
| Caption/Micro | `captionMicro` | 10 / 600, letter spacing 0.05 | 16 |

`TextStyle` has no text-case setting, so for the two *Uppercase* styles the
caller upper-cases the string.

#### Material slots

`_appTextTheme` in `lib/util/async/app_theme.dart` points Material's
`ThemeData.textTheme` slots at these tokens, and `AppTextStyle` in
`lib/design_system/widgets/text.dart` uses the same mapping. Call sites use
`Theme.of(context).textTheme.<slot>` or `AppTextStyle.<slot>`. Do not declare
`fontSize` directly on a screen. No `.sp`: these sizes are the literal design
values; device-independent scaling is `MediaQuery.textScaler`'s job, not a
second scaling system stacked on top (see the code doc comment for why).

| Material slot | Role in the app | `AppTypeScale` token |
|---|---|---|
| `headlineLarge` | Screen title headers | `headingH1` |
| `headlineMedium` | Section title headers | `headingH2` |
| `headlineSmall` | | `headingH3` |
| `titleLarge` | Highlight text inside cards | `titleLarge` |
| `titleMedium` | | `bodyBaseMedium` |
| `titleSmall` | Textfield inputs (Figma text fields use Title/Base) | `titleBase` |
| `labelLarge` | Buttons (Figma buttons use Title/Small) | `titleSmall` |
| `bodyLarge` | Standard paragraphs | `bodyBase` |
| `bodyMedium` | | `bodySmall` |
| `bodySmall` | Muted hints | `bodyXSmall` |
| `labelSmall` | Helper labels | `captionMicro` |

Material and Figma use some of the same names for different things (Material's
`bodyLarge` is Figma's `Body/Base`, not `Body/Large`). `AppTypeScale` always
means the Figma style.

`AppTextStyle.figmaLabelLarge` is Figma's Label/Large (14 / 600) and has no
Material slot, since Material's `labelLarge` is already Title/Small. The theme
doesn't use it, so no existing screen changes. `Chip` uses it.

### 2.3 Border Radii

- **`Radius: 20.0` (Standard Buttons):** Circular rounding for all action buttons.
- **`Radius: 16.0` (Card Containers):** Standard containers for list items and self-affirmation cards. (A one-off `15.0` variant exists on a single legacy element — treat `16.0` as the token; it accounts for 288 of the 289 card corner radii in the source file.)
- **`Radius: 24.0` (Dashed Add-Slot Pill):** Fixed corner radius for the shared dashed add-slot pill. Implemented as `AppRadii.dashedAddSlot`; preserves the established corner profile and dash cadence as text scales.
- **`Radius: 10.0` (Input Fields):** Rounded corners for text fields.
- **`Radius: 50.0` (Round Badges):** Fully rounded capsule widgets or floating action overlays.

### 2.4 Shadows & Elevation

Defined in `lib/design_system/tokens/shadows.dart` as `AppShadows`.

- **Bottom Nav / Bottom Sheets** (`AppShadows.sheet`): `color: 0x14000000`, `offset: (0, -11)`, `blurRadius: 28`.
- **Default Card** (`AppShadows.card`): `color: 0x7AF1EDEA`, `offset: (0, 3)`, `blurRadius: 11`. Also used by form-field containers and raised buttons. Matches Figma effect style `2`.
- **Active / Highlight Card** (`AppShadows.active`): `color: 0x990F2851`, `offset: (0, 4)`, `blurRadius: 12`.

These agree with the `shadows` block in this file's frontmatter, which is the source of truth. The Default Card entry previously read `0x0F0E2851`, `(0, 4)`, blur `10` here while the frontmatter said otherwise; the frontmatter value is the one that matches the design file.

---

## 3. Base Reusable Components

Describe and construct layout features using these reusable primitives instead of coding custom layouts:

### 3.1 Text Wrappers

`Text` (`lib/design_system/widgets/text.dart`) is the preferred way to render tokenized text. Import it with `import 'package:mazilon/design_system/widgets/text.dart';`, hide Flutter's `Text` at the widgets/material import, and select the matching `AppTextStyle` token, for example: `Text('label', style: AppTextStyle.bodyLarge)`.

For the remaining ~6 DESIGN.md text categories that do not yet have named `AppTextStyle` tokens, use a §2.2 token via `Theme.of(context).textTheme.<slot>` with Flutter's `Text` (prefix the Flutter import), or `myText(content, style, align)` (deprecated; it no longer adds anything, since the theme applies the font family) for one-off text. Do not hand-write `fontSize`/`fontWeight`. `myAutoSizedText(content, style, align, maxFontSize, [maxLines = 20])` is for one-off text that doesn't fit a token, but `myAutoSizedText` is `@Deprecated` (`lib/util/styles.dart:252`) — its `maxFontSize` argument silently overrides `style.fontSize` whenever `maxLines` is left unbounded, which is how #359's off-screen-button bug happened. Prefer Flutter's `Text`/`myText` at a §2.2 size over reaching for it.

### 3.2 Action Buttons

The LP-DS button (`LpButton`, with `LpButton.icon` and the `text` variant, in
`lib/design_system/widgets/lp_button.dart`) is the new-design button. The
`textAccent` variant is Figma `button-text` with `purple` on: accent/primary,
accent/pressed while held, accent/muted disabled. `iconPosition:
LpIconPosition.end` puts the icon after the label, as Figma's login buttons
draw it (left of Hebrew text). `iconAsset: 'assets/icons/<name>.svg'` takes
a custom SVG icon (§3.10) in place of `icon`, tinted like the label;
`keepIconColors: true` leaves it untinted (`google.svg`). Both options are for
the pill button only: text variants assert against `iconAsset` and an end icon
until a screen needs them (Figma's `button-text` has a `plus` SVG slot). See §1A
for when screens may use it. Until a screen is migrated, it keeps the widgets
below.

- **Primary Confirmation Button:**
  Prefer `Button` (`lib/design_system/widgets/button.dart`) with the `primary` variant: `Button(label: 'Confirm', onPressed: onConfirm, variant: ButtonVariant.primary)`.
- **Secondary / Reset / Cancel Button:**
  Prefer `Button` with the `destructive` variant: `Button(label: 'Cancel', onPressed: onCancel, variant: ButtonVariant.destructive)`.
- **Legacy Primary / Reset / Cancel Widgets:**
  `ConfirmationButton(context, function, text, style)`, `CancelButton`, and `ResetButton` remain for existing call sites, but `Button` replaces them for new work. `Button` defaults to full width; set `fullWidth: false` when the surrounding layout owns the width.
- **Generic Icon Button:**
  `Button` has no icon variant yet. Continue to use `myTextButton(function, icon, color, {tooltip})` for this role.
- **Inline Text Link (tertiary action):**
  `Button` has no link variant yet. Continue to use `LinkButton(function, icon, label, color, {designFontSize, iconSize, gap, minHeight})` for this role.
  Coloured text with a leading icon and no button chrome — for tertiary
  actions such as "add your own" or "other suggestions". The icon is the
  first child so `Directionality` mirrors it to the reading-start side.
  _Note:_ padding and the minimum tap target are reset so the control matches
  the design's 32px text box; Material's default 48px minimum would inflate
  surrounding spacing. That is a deliberate trade against the 48px
  touch-target guideline — use `Button`/`myTextButton` where a
  full-size target matters.

### 3.3 Cards & List Items

Implemented by `Card` (`lib/design_system/widgets/card.dart`), the
design system's platform-agnostic card — use it instead of Material's
`Card` (hide Material's name at the import) or a hand-rolled `Container`.

- **Default Card:**
  `Card`'s own default: background `AppColors.white`, radius `AppRadii.card`
  (16.0), padding `AppSpacing.lg` (16.0), shadow `AppShadows.card`. Updated
  2026-09-19 from `AppColors.surface` to `AppColors.white` — a deliberate
  design change, not a legacy value.
- **Default Muted Card:**
  A container with background `AppColors.surface`, rounded corners 15.0, padding 16.0, and a thin border `Border.all(color: AppColors.neutralLight)`.
- **Active Selection Card:**
  A container with background `AppColors.surface`, rounded corners 15.0, padding 16.0, highlighted border `Border.all(color: AppColors.secondary, width: 2.0)`, and drop shadow `0x990F2851` (offset (0,4), blur 12).

### 3.3a Sheets

`Sheet` (`lib/design_system/widgets/sheet.dart`) is a bottom panel: top
corners `AppRadii.card`, padding `AppSpacing.lg`, shadow `AppShadows.sheet`.
Present it with `showSheet(context: context, sheet: Sheet(child: …))`.
Hide Flutter's names at the import if the file also uses Material.

### 3.4 Input Fields / Text Fields

- **Text Form Field:**
  Inputs must have a height of 40.0, rounded corners 10.0, outline border `OutlineInputBorder(borderSide: BorderSide(color: AppColors.neutralLight))`.
  The width must be dynamically wrapped inside `formFieldWidth(context)` to prevent overflow on mobile.

- **LP-DS text field:** `LpTextField` (`lib/design_system/widgets/lp_text_field.dart`)
  is the new-design field (§1A phase 1, not on screens yet). Two constructors,
  one per Figma component:
  - `LpTextField(label:, icon:, errorText:, enabled:)` is Figma `Input Field`.
    It's a 56-high box with radius 18. While the field is empty and
    unfocused, the label sits inside it (Body/Large, content/placeholder).
    Once focused or filled, the label moves above the value (Caption/Micro).
    The value is Caption/Base. The fill and border change with the field's
    state: idle and filled are surface/sunken with an effect/hairline border,
    focused is surface/raised with an accent/primary border, error is
    status/danger at 5% with a status/danger border, and disabled is
    surface/disabled. In the error state, the message shows under the box.
    The icon at the end is decorative. With `clearIcon:`/`clearLabel:` a
    clear button takes its place while the field is focused and has text,
    in the error state too, so the user can clear the field and start
    again (tapping it calls `onChanged('')`). An empty `errorText`
    draws the error look with no message under it.
  - `LpTextField.line(placeholder:, size:, clearIcon:, clearLabel:)` is Figma
    `text field`. It's bare text on the canvas with a content/tertiary
    placeholder. `m` is Body/Base under an effect/hairline separator. `s`
    (Figma `sub header`) is 14 with no separator. The optional clear button
    shows while the field is focused and has text.
  - Neither has a copy/paste menu or selection handles yet, because those
    widgets are Material or Cupertino. Tapping to place the cursor,
    double-tapping to select, and keyboard shortcuts work.

### 3.5 Headers & Progress

- **Linear Step Indicator:**
  Use `LinearProgressIndicator` with height 4.0, background color `AppColors.neutralLight`, and progress value color `AppColors.primary`.
- **Dot Step Indicator (wizard flows):**
  Use `StepDotsIndicator(context, stepCount:, currentStep:, {dotWidth, dotHeight, gap})`.
  One pill per step, 18x8 with fully rounded ends, filled `AppColors.primary`
  up to and including the current step and `AppColors.progressTrack` beyond.
  The onboarding wizard's design specifies discrete dots rather than the
  continuous bar above; centre them on the screen (not between the flanking
  controls) as the design does.
- **Page Header Group:**
  A `Column` containing a `LinearProgressIndicator` (if in a wizard), a spacer, a Heading Large text (`fontSize: 28.0`, aligned right for RTL), and a small Caption text (`fontSize: 14.0`, `color: AppColors.neutralDark`, aligned right).

### 3.6 Navigation Bar

- **Bottom Navigation Bar:**
  A custom `BottomNavigationBar` with background color `AppColors.surface` (light mode) or `AppColors.darkNavBackground` (dark mode), item labels, and active item tint `AppColors.primary`.
- **LP-DS bottom nav (not on screens yet):** `LpNavBar(tabs:, selectedIndex:,
  onSelected:)` (`lib/features/shell/ui/lp_nav_bar.dart`, app chrome per
  #441), Figma `Mobile` (page "Navigation bar"). Each tab is an `LpNavTab`
  (`icon` or `iconAsset`, `label`, optional `selectedIcon`: Phosphor Regular
  and Fill, e.g. `house`; `iconAsset` for a custom icon from `assets/icons/`):
  Figma's Help tab is `assets/icons/sos.svg`, the same selected or not,
  drawn at 32 so its glyph is 24 as in Figma. A stadium pill:
  surface/raised highest 90% with a 1px effect/hairline border and a
  backdrop blur, padding 8 × 4, tabs sharing the width. A tab is a 24 icon
  in a 56×32 pill over its label in Label/Small (`figmaLabelSmall`), 4
  apart, 6 above and below (at least 48 high). The selected tab's pill is
  content/primary 12%, its label content/primary and its icon the
  `selectedIcon` (Figma's filled weight); the others have no pill and a
  content/secondary label. Icons are content/primary. Tabs follow the text
  direction (first tab on the right in Hebrew). No centre or floating
  action: the facelift screens have none. The caller adds the side margin
  (Figma: 12 on a 390 screen) and the bottom safe area. For screen
  readers the bar has the tab bar role and each tab the tab role, a button
  with its selected state announced. Each tab's label is followed by its
  position, "Tab 2 of 5" in the app's language (from
  `MaterialLocalizations`), in the label rather than a hint so iOS reads it
  with Hints off; the web skips it because the tab role carries the
  position. Labels grow with the system text size up to 1.3×, then
  ellipsize (Material's cap); a screen reader still reads them whole.
  Copy this for any new tab-like widget. The Material bar in
  `lib/menu.dart` stays until the switch is decided; then rename
  `LpNavBar` → `NavBar`.

### 3.7 Selection controls (LP-DS)

New-design widgets (§1A phase 1, not on screens yet). Each takes exactly
its Figma size, with no extra tap area around it (both pass WCAG 2.2 AA's
24px minimum). Figma has no disabled look for either yet, so their
callbacks are required.

- **Checkbox:** `LpCheckbox(value:, onChanged:, semanticLabel:, variant:)`
  (`lib/design_system/widgets/lp_checkbox.dart`), Figma `check-box-base`.
  `square` (28, radius 8, default) or `rounded` (24 circle, the one Figma
  `List` uses). Checked is content/primary with a surface/canvas check. Idle
  is a content/primary border (square) or effect/hairline border (rounded).
  A box only: the row with its text belongs to the caller. The existing
  `Checkbox` stays on existing screens.
- **Chip:** `Chip(label:, pressed:, onPressed:)`
  (`lib/design_system/widgets/chip.dart`), Figma `chip`. 36 high, radius
  16. Idle is surface/raised with an effect/hairline border. Pressed (on) is
  accent/primary with a surface/white label. Figma's `chip empty` (the
  dashed "add" pill) is an add action, not a chip, and isn't built yet.
- **Checkbox block:** `CheckboxBlock(title:, description:, checked:,
  onChanged:)` (`lib/design_system/widgets/checkbox_block.dart`), Figma
  `Checkbox-block` (3:70). A square `LpCheckbox`, 8 apart from the title in
  16/400 content/primary (Figma names the style Title/Base but sets 16/400)
  over an optional description in Label/Small content/secondary. No fill or
  border: screens stack several inside their own card. 4 above and below,
  with no 48 minimum: Figma's screens have it 41 high (Rubik), which stays
  above WCAG 2.2 AA's 24. The whole block is the tap target and one checkbox
  to a screen reader (title and description as its label). Checked changes only
  the box. A null `onChanged` disables it at 50% opacity (Figma has no
  disabled look). Figma's hidden "Edit" link is on no screen and isn't built.
- **List row:** `ListRow(title:, checked:, onChanged:, actionIcon:,
  actionLabel:, onAction:)` (`lib/design_system/widgets/list_row.dart`),
  Figma `List` (its `checked` and `to do` looks). surface/raised card,
  radius 20, 0.5 effect/hairline border, 16 side padding. A rounded
  `LpCheckbox`, then the title in Body/Large
  (`AppTextStyle.figmaBodyLarge`), then an optional icon button that the row
  builds at Figma's size s (the caller picks only the icon). A one-line row
  at the default text size is always 57 high, checked or not, with or
  without the button; a longer title or much larger text grows it. Tapping
  anywhere on the card but the button toggles it. Figma's `empty state` and `edit` looks
  are a text entry, not a checklist row, and aren't built yet (#450).
- **Switch:** `LpSwitch(value:, onChanged:, semanticLabel:)`
  (`lib/design_system/widgets/lp_switch.dart`), Figma `Toggle`. A 64×28
  pill track with a 38×24 surface/white knob, 2 in from the edge. On is
  accent/primary with the knob at the end (it mirrors in RTL), off is
  surface/sunken more. A null `onChanged` disables it: surface/sunken more
  track, knob kept in place, whole switch at 50% opacity. Figma (2026-11-22)
  puts sunken more on disabled only and leaves off on surface/sunken; the
  app uses it for off too, for contrast, as a likely Figma slip. The
  visible track is 28 high; the tap area adds 10 above and below to reach
  48. The existing `Switch` stays on existing screens.


### 3.8 Alerts (LP-DS)

- **Alert:** `LpAlert(icon:, title:, message:, variant:, trailingIcon:,
  onTap:)` (`lib/design_system/widgets/lp_alert.dart`), Figma
  `notification-item` (page "Notification"). An inline banner, not a toast:
  `info` (default), `warning`, `error`, `success`. Background
  `notifications/<variant>-bg`, with text and icons in
  `notifications/<variant>-content` (info uses content/primary). Radius 8,
  padding 12 × 8. A 16 icon, by default Figma's per variant (`info`,
  `alert_triangle`, `close_circle_new`, `check_circle_empty` SVGs; `icon:`
  swaps in a Phosphor icon, `iconAsset:` another `assets/icons/` SVG, as
  `LpButton`), then the title in
  Label/Small (`AppTextStyle.figmaLabelSmall`) over the message in
  Caption/Small (`figmaCaptionSmall`), 4 apart. Either may be null, not both.
  `showChevron` is Figma's hidden-by-default chevron (`chevron_right.svg`,
  24 in a 32 box, mirrored in RTL). With
  `onTap` the whole banner is one button. A screen reader reads the title and
  message as one node; the icons are decorative. Two choices are pending the
  designer: warning text uses `warning-content` (Figma uses `error-content`
  there), and all four use the 12 / 8 spacing (Figma's info has 8 / 4). The
  old `Alert` stays on existing screens.

### 3.9 Empty state (LP-DS)

- **Empty state:** Figma `Card` (273:138) is `EmptyState(icon: | emoji:,
  title:, body:, actionLabel:, onAction:, secondaryActionLabel:,
  onSecondaryAction:)` (`lib/design_system/widgets/empty_state.dart`), not
  the existing `Card`. surface/raised, radius 24, padding 24 × 20, no
  shadow, all centered with 12 between parts. A 56 accent/container circle
  holds a 28 accent/primary icon or a 26 emoji (exactly one). Title in
  Title/Large (17/600, content/primary) over the body in 14/400
  content/secondary, 8 apart (Figma's RTL look has 12; pending the
  designer). Then a full-width `LpButton` emphasis and an `LpButton` textAccent
  below it, 8 apart. Every part but the circle is optional, as Figma's
  `Show …` switches. The link keeps its 48 tap area without adding height:
  the extra 8 above and below it lies over Figma's 8 gap and the bottom
  padding, so the block measures as in Figma and the tap areas don't
  overlap. With enlarged system text the link grows taller than 32, so the
  block uses the full 8 gap and 20 padding outside the tap area instead.

### 3.10 Icons (LP-DS)

- **Phosphor** (the Figma "icons" page, Phosphor 2.1.1) comes from the local
  package `packages/lp_phosphor`, named as in Figma: `ShieldStar` →
  `PhosphorIcons.shieldStar` (Regular) or `PhosphorIconsFill.shieldStar`
  (Fill), both const `IconData`. Use the weight Figma shows. Pass it straight
  into a widget's `IconData` slot (`LpButton.icon`, `ListRow`, `LpTextField`,
  `LpAlert`, `LpNavTab`). Every Phosphor icon is already there: using a new one needs no
  step.
- **Only Regular and Fill** are bundled, the two weights LP-DS uses. Release
  builds shrink a weight's font to the glyphs used, but only if at least one
  glyph of that weight is used: an unused weight ships whole (~0.5 MB). To add
  a weight, follow `packages/lp_phosphor/README.md`, in the same change as its
  first use. (Why a local package: `phosphor_flutter` no longer compiles on
  Flutter 3.47, and every Phosphor package on pub.dev bundles all six
  weights.)
- **RTL:** the app runs in Hebrew and Arabic (right to left) and English
  (left to right). An icon mirrors on its own when Flutter's Material set
  mirrors its equivalent: arrows and carets (not refresh/sync), send,
  backspace, bulleted lists, half star, trend lines, text indent (full list in
  `packages/lp_phosphor/tool/generate.dart`; when in doubt, follow Material).
  Write them as in the left-to-right design (`caretRight` for "next"); they
  point left on Hebrew screens. Do not pick `caretLeft` from the Hebrew Figma
  frame: it would point backwards in English. Every other icon keeps its
  shape, as Figma draws it; `question` deliberately doesn't mirror (Hebrew
  uses "?"). A directional custom SVG (`chevron_right.svg`) takes
  `SvgPicture.asset(…, matchTextDirection: true)`.
- **Custom icons** (Figma icons outside Phosphor 2.1.1) are SVGs in
  `assets/icons/`, named after the Figma name in snake_case (no leading dot or
  folder): `.alert triangle` → `alert_triangle.svg`. Show them with
  `SvgPicture.asset(…, colorFilter: ColorFilter.mode(context.colors.<token>,
  BlendMode.srcIn))`, except `google.svg`, which keeps its brand colors (no
  color filter). Only the ones a screen or LP-DS component uses are exported:
  `sos`, `apple`, `google` (Fill, as the screens use them), `plus`,
  `greatfull` (`category/greatfull`), `chevron_right`, `info`,
  `alert_triangle`, `close_circle_new`, `check_circle_empty`. To add one,
  export it from Figma as SVG (32 × 32 frame) into `assets/icons/`.
- A screen migrated to LP-DS uses only Phosphor and `assets/icons/` icons,
  no Material `Icons.*`. Do not bulk-replace Material icons on screens not yet
  migrated (same reason as §1A for widgets). No `AppIcons` wrapper class.
---

## 4. Theme Integration Code

The theme is wired in `lib/util/async/app_theme.dart`: `buildLightTheme()` /
`buildDarkTheme()` build `ThemeData` from `appLightColorScheme` /
`appDarkColorScheme`, and both read only Figma-named `AppColors` tokens (see the
theme mapping in §2.1). `main.dart` picks between them from the user's dark-mode
setting (`UserInformation.usesDarkModeAt`: always light, always dark, or
scheduled) — not from the OS brightness.

`AppColors.darkLogoOutline` is intentionally not assigned to `ThemeData` or
`ColorScheme`. `LivingPositivelyLogo` reads it directly because it applies only
to the dark-mode artwork contour; regular dark-mode text continues to use
`AppColors.darkContentPrimary`.

---

## 5. Design Guardrails & Don'ts

To preserve brand styling and prevent layout drift, ensure your AI agent code generation adheres to the following rules:

### 5.1 Color Anti-Patterns

- **Don't** hardcode raw hex values (e.g. `Color(0xFF...)` or `Colors.red`) directly in page widgets. Always reference semantic slots in `Theme.of(context).colorScheme` or use a Figma-named `AppColors` token (§2.1) — not a legacy alias.
- **Don't** use arbitrary background colors. Scaffold backdrops must use `AppColors.surfaceCanvas` (light mode) or `AppColors.darkSurfaceCanvas` (dark mode).

### 5.2 Component Spacing & Layout

- **Don't** stack more than two CTA buttons on a screen. Keep options minimal and clear.
- **Don't** hardcode form field widths. Always use the responsive `formFieldWidth(context)` wrapper.
- **Don't** nest card layouts inside other cards; use simple, clean list elements to maintain visual clarity.
- **Don't** design custom drop shadows. Only use drop shadows defined in the shadow tokens section via the `AppShadows` library.
