---
name: Heuser
description: One-primary-colour design system for the Heuser College mobile app (Flutter, iOS + Android), with the Scorecard as its signature surface.
colors:
  brand: "#881A21"
  on-brand: "#FFFFFF"
  brand-soft: "#ECDADB"
  brand-strong: "#581115"
  brand-fill: "#881A21"
  on-brand-fill: "#FFFFFF"
  brand-fill-strong: "#621318"
  on-brand-accent: "#FAC69E"
  accent: "#A85A1E"
  accent-soft: "#F3E8E0"
  surface: "#FAF8F8"
  surface-alt: "#F2F0F1"
  surface-raised: "#FFFFFF"
  outline: "#C7C3C7"
  outline-soft: "#DCD9DC"
  divider: "#EBE9EB"
  text-primary: "#1B1417"
  text-secondary: "#4D4950"
  text-tertiary: "#8C8C93"
  focus-ring: "#C9989B"
  success: "#2E7D5B"
  warning: "#8F5A00"
  warning-soft: "#FBEFD5"
  danger: "#B3261E"
  info: "#2A5C9A"
  dark-brand: "#CFA3A6"
  dark-brand-soft: "#431419"
  dark-brand-fill: "#74161C"
  dark-brand-fill-strong: "#541014"
  dark-accent: "#CFA483"
  dark-surface: "#181114"
  dark-surface-alt: "#22191B"
  dark-surface-raised: "#2C2024"
  dark-divider: "#2F262A"
  dark-text-primary: "#F2F0F1"
  dark-text-secondary: "#C8C3C6"
  dark-warning: "#F2C96B"
typography:
  display-xl:
    fontFamily: "Barlow Semi Condensed, sans-serif"
    fontSize: "84px"
    fontWeight: 700
    lineHeight: 0.95
    letterSpacing: "-1.5px"
    fontFeature: "tnum"
  display-lg:
    fontFamily: "Barlow Semi Condensed, sans-serif"
    fontSize: "44px"
    fontWeight: 600
    lineHeight: 1.08
    letterSpacing: "-1px"
  display-md:
    fontFamily: "Barlow Semi Condensed, sans-serif"
    fontSize: "36px"
    fontWeight: 600
    lineHeight: 1.1
    letterSpacing: "-0.8px"
  large-title:
    fontFamily: "Barlow Semi Condensed, sans-serif"
    fontSize: "34px"
    fontWeight: 600
    lineHeight: 1.2
    letterSpacing: "-0.6px"
  figure:
    fontFamily: "Barlow Semi Condensed, sans-serif"
    fontSize: "18px"
    fontWeight: 600
    lineHeight: 1.25
    letterSpacing: "0px"
    fontFeature: "tnum"
  headline-lg:
    fontFamily: "Manrope, sans-serif"
    fontSize: "26px"
    fontWeight: 700
    lineHeight: 1.25
    letterSpacing: "-0.4px"
  title-lg:
    fontFamily: "Manrope, sans-serif"
    fontSize: "17px"
    fontWeight: 600
    lineHeight: 1.4
  title-md:
    fontFamily: "Manrope, sans-serif"
    fontSize: "15px"
    fontWeight: 600
    lineHeight: 1.45
  title-sm:
    fontFamily: "Manrope, sans-serif"
    fontSize: "13px"
    fontWeight: 600
    lineHeight: 1.4
    letterSpacing: "0.1px"
  body-md:
    fontFamily: "Manrope, sans-serif"
    fontSize: "14px"
    fontWeight: 400
    lineHeight: 1.45
  body-sm:
    fontFamily: "Manrope, sans-serif"
    fontSize: "12px"
    fontWeight: 400
    lineHeight: 1.35
  label-md:
    fontFamily: "Manrope, sans-serif"
    fontSize: "12px"
    fontWeight: 600
    lineHeight: 1.35
    letterSpacing: "0.3px"
  label-sm:
    fontFamily: "Manrope, sans-serif"
    fontSize: "11px"
    fontWeight: 600
    lineHeight: 1.3
    letterSpacing: "0.6px"
rounded:
  sm: "12px"
  md: "16px"
  lg: "20px"
  xl: "28px"
  pill: "999px"
spacing:
  x1: "4px"
  x2: "8px"
  x3: "12px"
  x4: "16px"
  x5: "20px"
  x6: "24px"
  x7: "28px"
  x8: "32px"
  x10: "40px"
  x12: "48px"
  x16: "64px"
  gutter: "16px"
  section: "24px"
components:
  button-filled:
    backgroundColor: "{colors.brand}"
    textColor: "{colors.on-brand}"
    typography: "{typography.title-md}"
    rounded: "{rounded.md}"
    height: "48px"
    padding: "0 20px"
  button-tonal:
    backgroundColor: "{colors.brand-soft}"
    textColor: "{colors.brand-strong}"
    typography: "{typography.title-md}"
    rounded: "{rounded.md}"
    height: "48px"
    padding: "0 20px"
  score-band:
    backgroundColor: "{colors.brand-fill}"
    textColor: "{colors.on-brand-fill}"
    typography: "{typography.display-xl}"
    padding: "12px 20px 20px"
  now-strip:
    backgroundColor: "{colors.brand-fill-strong}"
    textColor: "{colors.on-brand-fill}"
    typography: "{typography.figure}"
    rounded: "{rounded.md}"
    padding: "12px 16px"
  threshold-mark:
    backgroundColor: "{colors.on-brand-accent}"
    textColor: "{colors.on-brand-accent}"
    typography: "{typography.label-md}"
    width: "2px"
  subject-card:
    backgroundColor: "{colors.surface-raised}"
    textColor: "{colors.text-primary}"
    rounded: "{rounded.lg}"
    padding: "0"
  subject-cell:
    textColor: "{colors.text-primary}"
    typography: "{typography.figure}"
    padding: "8px 12px"
  status-pill:
    backgroundColor: "{colors.brand-soft}"
    textColor: "{colors.brand-strong}"
    typography: "{typography.label-md}"
    rounded: "{rounded.pill}"
    padding: "4px 10px"
  nav-bar:
    backgroundColor: "{colors.surface-raised}"
    textColor: "{colors.brand}"
    typography: "{typography.label-md}"
    height: "64px"
---

# Design System: Heuser

Package: `packages/heuser_ds`. Rules for using it are in `.claude/rules/theme-rules.md`;
how to add a component is `.claude/skills/ds-component`. Frontmatter colour values are
the Heuser Classic preset as `HBrandScheme` derives it from `kHeuserPrimary` (`dark-*`
keys are its dark scheme); every other preset produces the same roles with different
values.

## Overview

**Creative North Star: "The Scorecard"**

Heuser keeps a student's standing the way a cricket scorecard keeps an innings: one
brand-coloured scoreboard owns the top of the screen with a single big figure, its
thresholds and what is happening now, and a flat, hairline-ruled batting card of figures
sits beneath it. The system is one colour deep. A college changes its whole look by
changing one hex, and every brand role, light and dark, follows from it.

Density is calm rather than sparse: generous corners (12 to 28), a 4-pt spacing grid, figures
set in a condensed display face with tabular numerals, labels in a friendly grotesque. Depth
comes from colour blocks and hairlines on the signature surfaces, and from soft layered
shadows only on the generic raised components. Behaviour is native iOS on both platforms
(Cupertino as an invisible engine); the look is entirely the Heuser theme.

**Key Characteristics:**
- One primary colour (`kHeuserPrimary` #881A21) derives every brand role in light and dark.
- A brand-filled band under the status bar carries the screen's one big figure.
- Barlow Semi Condensed for display and figures, Manrope for labels and body, tabular numerals in every column.
- Flat, hairline-bordered tables instead of tiles, rings or stacked cards.
- Status colours are fixed and never read as branding; warning is reserved for ladder steps.

## Colors

One brand hue carried at three depths (fill, deeper fill, pastel tint), warm near-neutral
surfaces with a faint tint of that hue, and an apricot partner used only as a highlight on the band.

### Primary
- **Heuser Maroon** (brand, brand-fill): the primary as given. Filled buttons, the active
  nav glyph, focus, and in light mode the scoreboard band itself.
- **Deep Maroon** (brand-fill-strong): the band's deeper step, used for the now/next strip
  and the threshold bar's track. White reads on it at 4.5:1 or better.
- **Blush** (brand-soft): the pastel tint (brand at 84 % white). Tonal buttons, the nav
  pill behind the active tab, brand status pills.
- **Oxblood** (brand-strong): ink on Blush.
- **Night Maroon** (dark-brand-fill): in dark mode the band stays a deep, saturated
  primary (the pale dark-mode `brand` would glare), dark enough for white text.

### Secondary
- **Clay** (accent): Heuser's warm partner (#A85A1E as passed to the preset). Accent fills and the soft hero gradient.
- **Band Apricot** (on-brand-accent): Clay lifted to a bright pastel that reads as small
  text at 4.5:1 on both the band and its deeper step (measured 6.2:1 and 8.4:1 on Heuser
  Classic). Threshold ticks and their labels, and the time in the now strip. Nothing else.

### Neutral
- **Warm Paper** (surface): page background, #FBFBFB tinted 1.2 % towards the primary.
- **Cloud** (surface-alt) and **White** (surface-raised): grouped backgrounds and cards.
- **Hairline** (divider) and **Soft Outline** (outline-soft): table rules and flat card borders.
- **Ink** (text-primary), **Graphite** (text-secondary), **Ash** (text-tertiary): text,
  near-black with a 6 % brand tint.
- Dark mode: near-black surfaces tinted 5 to 8 % towards the primary (never navy).

### Status (fixed across presets)
success #2E7D5B, warning #8F5A00, danger #B3261E (the M3 red family, not the brand red), info
#2A5C9A, each with an `on_*` and a `*_soft`; dark mode uses their pale tones.

### Colour roles (`HColorScheme`, snake_case = remote JSON keys)

brand · on_brand · brand_soft · brand_strong · brand_fill · on_brand_fill · brand_fill_strong · on_brand_accent · accent · on_accent · accent_soft ·
surface · surface_alt · surface_raised · surface_inverse · outline · outline_soft ·
divider · text_primary · text_secondary · text_tertiary · text_inverse ·
success · on_success · success_soft · warning · on_warning · warning_soft ·
danger · on_danger · danger_soft · info · on_info · info_soft ·
hero_gradient_start · hero_gradient_end · overlay · shimmer_base · shimmer_highlight ·
nav_indicator · focus_ring

**Band roles.** `brand_fill` / `on_brand_fill` are for a large brand-coloured surface such
as a header band: equal to `brand` / `on_brand` in light, a deep tone of the primary with
white text in dark. `brand_fill_strong` is its deeper step (`HBrandScheme.fillStrong`:
the fill moved 28 % away from its ink, then nudged until the ink reads at 4.5:1).
`on_brand_accent` is the warm highlight (`HBrandScheme.bandAccent`); on a mid-tone band
where no tint can reach 4.5:1 it falls back to `on_brand_fill`. Secondary text on a band
is `on_brand_fill` at `HOpacity.muted` (0.78), still 4.5:1 on the default presets' fill.
Non-text marks on a band step down from the ink: `HOpacity.half` (0.5) and `soft` (0.32) for the
second and third parts of a split bar, `wash` (0.16) for its track and for the chips behind band
figures. None of these carries text.

**Derivation (`HBrandScheme`, `packages/heuser_ds/lib/src/theme/presets/brand_scheme.dart`).**
Light: `brand` = the primary, darkened only if it falls under 4.5:1 on `surface`;
`brand_soft` = brand at 84 % white; `brand_strong` = brand 35 % towards black until 4.5:1 on
`brand_soft`; `accent_soft` = accent at 86 % white; neutrals are fixed greys mixed 1 to 6 % with
the brand. Dark: `brand` = primary at 60 % white until 4.5:1 on `surface_raised`; `brand_fill`
= primary 15 % towards black until white reads at 4.5:1. An omitted accent is derived by
rotating the primary about 35° towards amber. Status colours never derive.

### Named Rules
**The One Colour Rule.** Every brand role comes from one primary through `HBrandScheme`. A
college changes its look by sending `primary` (and optionally `accent`) in the backend
`mobile_theme`; nobody hand-picks a brand shade.

**The Not-Navy Rule.** Navy is not a brand surface. The default derivation never produces it:
dark surfaces are near-black with a brand tint, and the dark band is a deep tone of the primary.

**The Ladder Amber Rule.** The warning tone appears only for ladder steps: the "Below N%" /
"Flag · N%" label under a subject's name and a subject % below the requirement. Never for
decoration, emphasis or headings.

**The Apricot Mark Rule.** `on_brand_accent` marks thresholds and times on a band, and
nothing else.

Contrast floors (text roles 4.5:1 on all three surfaces, `on_*` roles 4.5:1 on their fills) are
enforced by `packages/heuser_ds/test/unit/presets_contrast_test.dart`.

## Typography

**Display Font:** Barlow Semi Condensed (bundled, OFL), weight 600 to 700
**Body Font:** Manrope (variable 200 to 800, bundled, OFL); on iOS/macOS UI text renders in SF Pro
(Text below 20 pt, Display at 20 and above) with Apple's size-specific tracking
(`HFonts.systemUiOnApple`). Barlow stays everywhere as the brand signature.

**Character:** a condensed, confident scoreboard face for figures against a rounded,
friendly grotesque for everything people read. Styles carry no colour; `HText` applies the tone.

**Text as typed.** Every bundled-font style turns standard ligatures off
(`HTypeScale.bundledFeatures`, `FontFeature.disable('liga')`): Manrope's `liga` would turn "(c)" into "©",
"->" into an arrow, "--" into a dash and " <3 " into a heart, and Barlow's would join "IJ". Server text
(teacher replies, reasons, codes) must read exactly as written. `HText(tabular: true)` adds `tnum` on top
without dropping it. SF Pro on Apple platforms keeps its own defaults (it has no such ligatures).
`packages/heuser_ds/test/unit/h_font_features_test.dart` shapes "(c)" with the real font to pin this.

### Hierarchy
- **Display XL** (700, 84, 0.95, tabular): the one scoreboard figure on a screen (Student
  Today's overall %). Its text scale is clamped at 1.3× and it scales down to fit the band.
- **Display Lg / Md / Sm** (600, 44 / 36 / 30): hero numbers; Md at weight 700 is the "%"
  beside the Display XL figure.
- **Large Title** (600, 34): collapsing navigation titles on top-level screens.
- **Figure** (600, 18, 1.25, tabular): figures in a table and a title set in the display face
  at body size (subject cells, the class in the now strip, often at weight 700).
- **Headline Lg / Md / Sm** (Manrope 700, 26 / 22 / 19): page and section titles.
- **Title Lg / Md / Sm** (600, 17 / 15 / 13): card titles, list tiles, subject names, band captions.
- **Body Lg / Md / Sm** (400, 16 / 14 / 12): reading text, recovery hints, captions.
- **Label Lg / Md / Sm** (600, 14 / 12 / 11; tracking 0.1 / 0.3 / 0.6): buttons, pills, tabs,
  threshold labels, column heads. Sentence case.
- **Mono** (500, 13) and **Picker** (400, 21): references and wheel rows.

### Named Rules
**The Tabular Figures Rule.** Any number that sits in a column or beside another number is
tabular (`displayXl`, `figure`, or `HText(tabular: true)`).

**The One Big Figure Rule.** Display XL appears once per screen, on the band.

## Layout

A 4-pt grid (`HSpace` x1 4 to x16 64, plus x7 28), a 16 page gutter and a 24 section rhythm.
Pages are single-column, native portrait, scrolling under a translucent tab bar.

**The Scorecard composition** (Student Today, `lib/features/student/presentation/`):
1. **The band** runs edge to edge under the status bar (it absorbs the top safe area,
   padded 20 at the sides and bottom, 12 below the status bar), with only its bottom corners
   rounded (28). Status-bar glyphs take the band's own ink.
2. Inside it, top to bottom with 12 between: a caption row (date · programme on one end,
   "Overall attendance" on the other, both muted Title Sm, wrapping at large text), the figure
   row (Display XL + "%", with "N of M classes" beside it), the threshold bar, and the now/next strip.
3. **Below the band**, 16 down and inset by the gutter: the subject table, then today's gate entry line.
4. A Restriction replaces band and table with the reason and the fix. Skeletons match the layout.

**One level down** (Attendance, Homework, a piece of homework): the same band with a back
control and caption. Homework's one big figure is how many pieces are left to hand in, with
the strip naming what is overdue and the next deadline; a marked piece shows its mark as the
figure (`17` in Display XL, `/20` in Display Md at `HOpacity.muted`). Below the band, flat
batting cards group rows by deadline (Overdue, Due this week, Later, No deadline); a row
leads with the subject's code on a `brand_soft` tile and puts the mark, once in, in the
figure face on the right. Overdue reads in danger, never in the ladder amber. At text scale
above 1.3 the status tabs wrap as chips and rows drop the code tile, so nothing truncates.

## Elevation & Depth

Hybrid. The signature surfaces are flat: the band is a colour block, the strip a deeper
block of the same hue, the subject table a flat card with a hairline border. Generic components
use `HElevation`'s layered soft shadows, tinted with `text_primary` at low alpha in light
and deeper black in dark.

### Shadow Vocabulary
- **flat** (none; a 1 px outline carries the edge): flat cards, tables.
- **raised** (`0 2 8` at 6 % + `0 1 2` at 4 %; dark 35 % / 25 %): cards resting on the page.
- **floating** (`0 10 24` at 10 % + `0 2 6` at 5 %): hero cards, floating controls.
- **overlay** (`0 16 40` at 16 % + `0 2 8` at 6 %): sheets, dialogs, toasts.

### Named Rules
**The Flat Scorecard Rule.** Nothing on the band or in the subject table casts a shadow.

## Shapes

Generous, soft corners: sm 12 (chips, small buttons, inputs), md 16 (buttons, list groups,
the now strip), lg 20 (cards, the subject table, dialogs), xl 28 (sheets, hero cards, the
band's bottom edge), pill (status pills, the nav pill, threshold ticks). Sheets round their top
corners only. Hairlines are 1 px in `divider` or `outline_soft`.

## Components

| Group | Components |
|---|---|
| buttons | `HButton` (filled / tonal / outline / ghost / danger; sm 36 · md 48 · lg 56; radius md; loading; icons), `HIconButton` (ghost / tonal / filled / outline; badge dot), `HPressable` (press/hover/focus engine) |
| inputs | `HTextField` (+ `HMasks.cnic`, `pkMobile`, `verificationCode`), `HFieldFrame`, `HSelect` (closes the keyboard before its sheet; the chosen value wraps, never truncates), `HSearchSelect` (paged), `HDatePicker` (iOS date wheel in a sheet, brand selection band), `HTimePicker` (iOS time wheel in a sheet, 12/24 h from the device, `HTimeOfDay` record), `HOtpField` (6 digits / 8 alphanumeric with group dash), `HCheckbox`, `HSwitch` (CupertinoSwitch engine), `HRadio`, `HChip`, `HSegmented` (sliding segmented engine: drag the thumb), `HFilePickerTile` (missing / later / uploading / pending / approved / rejected), `HKeypad` (a one-thumb number pad: `1`–`9`, point, `0`, backspace; 52-high keys that grow with the text; the teacher's marks sheet) |
| surfaces | `HCard` (flat / raised / floating, radius lg, flat cards bordered in `outline_soft`, tappable), `HHeroCard` (soft gradient, inverse), `HScaffold` (`extendBodyBehindNav` for the translucent tab bar), `HLargeTitleScaffold` (collapsing Barlow large title, stretch, pull to refresh, `grouped` background), `HBottomSheet.show` (iOS sheet timing), `HActionSheet.show` (choices + separate Cancel card; destructive in danger), `HContextMenu` (long-press: card dips on a spring, haptic, actions in an `HActionSheet`), `HDialog.show` / `confirm` (iOS alert motion) |
| feedback | `HStatusPill` + `HTone` (one line; a label too long for the space ellipsises rather than overflow), `HBadge`, `HToast` (one at a time, de-duplicated), `HSkeleton` / `HSkeletonBox`, `HEmptyState`, `HSpinner` (iOS activity indicator, static under reduce motion), `HProgressBar` (spring-driven; custom `color` / `trackColor`), `HCountdown`, `HSliverRefresh` (iOS sliver refresh: ticks reveal as you pull, haptic at the trigger), `HPrivacyCover` (frosted cover for the app lock / app switcher), `HSplashReveal` (white mark on launch maroon `#881A21`, `#74161C` when the device is dark, matching the native splash on both platforms; lifts and dissolves into the app; skipped on warm start and reduced motion; never navy) |
| navigation | `HAppBar` (CupertinoNavigationBar: centred title, brand back chevron with optional previous title, blur + hairline on scroll), `HContextSwitch` ("whose screen is this": an initials avatar, a title and a caption in a pill, with a chevron only when `onPressed` opens a chooser; `surface` tone is `surface_raised` with an `outline_soft` hairline, `band` tone is `brand_fill_strong` with band ink and the caption at `HOpacity.muted`; text wraps and the pill grows, golden at 1× and 2×; the parent portal's child switcher and every portal's role switcher), `HNavBar` (translucent blurred bar, min height 64, `brand_soft` spring pill, outline → filled glyph, re-tap pops to root; `maxLabelScale` caps label text size and, above it, long-press shows `HNavLargeContent`, the full-size icon + label bubble, as the iOS large content viewer: the bubble follows the finger across tabs and lifting selects the tab under it, or nothing off the bar), `HNavLargeContent` (that bubble), `HStepper`, `HTabs` (sliding segmented engine) |
| data | `HBarcode` (server SVG on a fixed white panel with a quiet zone, value printed under it: the one surface that ignores the theme, so gate scanners read it in dark mode), `HListTile` (CupertinoListTile engine; `additionalInfo`, `destructive`) + `HDivider`, `HListSection` (inset-grouped / `.plain`) + `HListRow`, `HKeyValue` / `HKeyValueGroup`, `HTimeline`, `HStageBar` (done / now / next / ended), `HSplitBar` (a whole in proportional parts on one rounded track, by tone or explicit colour; `total` leaves the rest as empty track; `thick` for a headline figure on a band; zero parts left out; one semantics label), `HFeeTable`, `HAvatar`, `HPhotoViewer` (full-screen photos: swipe between them, pinch or double-tap to zoom with paging locked while zoomed, tap to hide the bars; Close, "3 of 6", `HPhotoAction`s and the caption on a scrim; near-black backdrop and white ink in every preset, the second surface with `HBarcode` that ignores the colour roles; images come from an `itemBuilder`) |
| foundation | `HText` (+ `HTextStyle`, `HTextTone`; `tabular` for figures in columns, `strike` for a cancelled item), `HIcon` + `HIcons` (CupertinoIcons set; outline + `*Fill` pairs for tabs), `HHaptics`, `HAnimate` (`hFadeInUp`, `hScaleIn`, `hPop`, `hShake`, `hStaggered`), `HPage` (native push + edge swipe-back), `HFadePage` (root swaps; parallax when covered), `HSheetPage` (page sheet) + `HSheetScope` + `HSheetBackdrop`, `HStepTransition` (iOS step slide), `HScrollBehavior`, `HSpringBuilder` (interruptible spring for one value), `HSystemChrome` (status/nav bar style from the theme) |

Every component has a Widgetbook use-case (`apps/widgetbook`) and a golden in
`packages/heuser_ds/test/goldens` rendered across 4 presets × light/dark
(`goldenPresetMatrix`); inputs and buttons also at 1.3× and 2× text.

### Score Band (signature)
`ScoreBand` (`lib/features/student/presentation/widgets/score_band.dart`): `brand_fill`
background, `on_brand_fill` ink, secondary lines at `HOpacity.muted`. The figure has a
spoken label ("92 percent") and excludes the glyphs.

### Threshold Bar (signature)
`ThresholdBar`: an 8-high `HProgressBar` filled in `on_brand_fill` over a `brand_fill_strong`
track, inside a 20-high row. Each threshold (the requirement and the ladder step below it) is a
2-wide `on_brand_accent` tick inside a 4-wide pill outlined in `brand_fill`, overhanging the bar so
it reads over fill and track alike, with a Label Md tabular figure centred under it in apricot.
The label row's height comes from an invisible label, so it grows with text size.

### Now / Next Strip (signature)
`DayStrip`: `brand_fill_strong`, radius md, padded 16 × 12. The current class is a Figure-700
title with its time right-aligned in `on_brand_accent` ("until 10:50"); the next class follows
in muted Body Md. No eyebrow or "NOW" / "NEXT" labels: the time and its position say which is
which. Changed / extra / online classes get `HStatusPill`s. On an empty or finished day it says
so and names the next class in muted Body Sm. It re-reads the clock every minute.

### Subject Table (signature)
`SubjectsCard`: a flat `HCard` (white, radius lg, `outline_soft` border, no padding, clipped).
A Title Md "By subject" heading, then Subject · Held · Present · % with Label Sm secondary
column heads, 1 px `divider` rules above and below the head and under every row, cells padded
12 × 8, figures right-aligned Figure tabular, the % at weight 700. A row at risk carries its
ladder label on its own line under the name, Label Sm in warning: "Below N%" for a current
shortfall and/or "Flag · N%" for an open flag with its trigger level, joined by " · ", so every
labelled row has the same shape. Its % turns warning only when below the requirement; a pending
subject shows a dash in tertiary and "counts after N more classes". One recovery line in
secondary Body Md follows, then "What the lines mean": a Label Md title in secondary and one
Body Sm secondary line per ladder step, in the backend `standing.ladder` SOP wording verbatim
(older payloads without a ladder fall back to the open flags' own text). Above 1.35× text the table reflows into stacked rows (name, then "85 held · 78
present" and the %) so no subject name breaks mid-word.

### Attendance (Scorecard, one level down)
`lib/features/student/presentation/attendance/`, opened from Today's caption, figure or "By subject".
`StandingBand` is the Today band with a back control and a subject-or-overall caption (Title Md),
the same Display XL figure and threshold bar, and a `brand_fill_strong` strip whose first line
(Figure 700) says what is needed and the rest (muted Body Sm) what can still be missed or must be
attended, from the backend's own figures. Below it, flat hairline cards: gate today (two Figure 700
times), "Your subjects" (name, ladder label, "69 of 82 · attend the next 5" and the %, each row a link;
above 1.35× text the % moves beside the name and the detail takes the full width), Career Readiness
apart from the subjects, the month calendar, lates and bunks, and the Leave link. Calendar cells show
the date (Figure, text scale clamped at 1.5×) and a 6-pt dot in the day's weakest mark: success for
present, danger for absent / bunked / suspended, info for Excused, `text_secondary` for late (warning
stays reserved for ladder steps); a ring instead of a dot while the register is still open. Today is
ringed in `brand`, the selected day sits on `brand_fill`. An Excused mark names its source on an info
line (leave links to Leave; an Exemption gives department and reason), once per day when every class
shares it. The subject page adds "Week by week" (a 2-pt `brand` line over a dashed `outline`
requirement rule, labelled in `text_tertiary`) and "Every class" with filter chips (empty ones hide)
and twenty rows before "Show all".

### The student's record (one level down from Me)
`lib/features/student/presentation/records/`, reached from Me → "Your record" (Overview, Subject changes,
Appeals with a "N to appeal" count), from Today's Restriction view (Your overview; Appeals while suspended) and
from Attendance's conduct card. Plain large-title pages of flat hairline cards, like Leave and Counselling.
**Overview** (`student-portal/overview/` + `me/profile/`): a flat header card (initials avatar, name, "Student ID",
programme · year · campus), "Your subjects" (each with its teacher from the section name and lab group; rows open
the subject's attendance), the Section 19 note and "Ask to change a subject or teacher", then contact details. It
stays readable under every Restriction: a `danger_soft` notice names it first (reason, since, Appeals while
suspended) and the links to the closed parts of the portal disappear. **Appeals** (§49.2): "What you can appeal"
(the decision, "To the Dean by Tue 1 Dec", an out-of-time line, "Appeal this" opening a text sheet) and "Your
appeals" (consequence, status pill, filed / to / decision-by lines, the grounds on a `surface_alt` block).
**Subject changes** (Part B): the window card, "Make a request" only while the window is open with nothing in
progress, and each request with a short status pill (In progress / Approved / Refused / Withdrawn) above the
backend's own wording, the decision with its rule, any appeal, and Withdraw / Appeal to the Dean. The
**New request** page sheet is the prescribed form: four radio categories with hints, the subject pickers the
category needs, the §19 note on an `info_soft` card, and the reason. **Conduct** on Attendance: a suspension in
force in danger, each probation with a status pill, period, conditions and exit requirements and a "Letter" button
(the PDF in the system viewer), past suspensions, and the Appeals link. A subject's "Steps reached" lists the
notices emailed for each step ("Email to parent (name) · sent 26 Nov"); a tap shows the notice as sent.

### The parent's portal (Scorecard, per Ward)
`lib/features/parent/presentation/`, tabs Today · Attendance · Results · Inbox · Me (`PortalShellSpec.parent`).
Every screen is about one Ward. The child switcher is an `HContextSwitch`: on Today and Attendance it sits
at the top of the band in `band` tone; on Results and Me it heads the page in `surface` tone; with one Ward
it is a plain label, a Ward who has left reads "Left college · read only". The choice is remembered.
**Today** is the student's band (the Ward's overall %, threshold bar, now/next strip), then, in order, the
read-only notice (a `info_soft` card) for a Ward who has left, the status banner, "Needs you", "The day",
the subject table (its recovery line about the Ward by first name) and "Steps the college has taken" as an
`HTimeline` in the warning tone (ladder steps; lifted ones neutral), three newest with "All steps".
**Status banner**: a flat card in `danger_soft` (suspension) or `warning_soft` (probation is a ladder step)
with a solid status pill, the ground as Title Md, then Rule, Since, Until and "Lifted when" / "To come off
probation" as label-over-value pairs, probation conditions as a list, and the college's "what it means"
line; never the internal reason. **Needs you**: rows on a flat card, each a 32 tinted tile (danger for
documents due, brand for a meeting, info for leave waiting), title and one secondary line, chevron.
**The day**: an "On a college trip" info pill with the times (Figure) and department for an off-campus
Exemption, gate In / Out as two Figure 700 values, trips coming up, and "This week's timetable".
**Attendance** is the student's Attendance page with the band's lines worded about the Ward ("Zain can miss
16 classes…"), no lates/bunks card (a Guardian hears of those only at a parent-level step), "Not in class"
in the calendar (danger, square dot like a bunk), and Leave & absences on a flat link card. Leave reuses
the student's page with "Asked by", "Send documents" (tonal sm button, the deadline in danger) on an
uninformed absence, and no asking once the Ward has left. Pages on the plain surface group their links on a
flat hairline `LinkCard`; Me keeps the grouped list sections.

### The teacher's portal (Scorecard, per class)
`lib/features/teacher/presentation/`, tabs Today · Classes · Homework · Inbox · Me (`PortalShellSpec.teacher`).
**Today** is the band with the date and campus, the one big figure (classes still to teach today, "of N classes
left"), a search control for students and the shared now / next strip; then "Needs you" (marks not sent yet in
danger, registers to take and hand-ins to mark in brand, questions in info: a 32 tinted tile, title, one secondary
line, chevron) and "Today's classes" (start in Figure 700, end muted, the class label without the section's teacher,
room · N students, "Covering" and the register's pill). **The register** is a band one level down (back row, class,
date · slot · room · kind muted, the present count in Display XL with "present / of N on the list", and a
`brand_fill_strong` strip with what is still to mark in Figure 700 and the rest of the count muted), the rule in force
on a flat card (read-only reasons on `info_soft` with a lock), then the students in two flat hairline cards that never
swap rows while marking: "To mark" and "Not in class". A row is name, ID and gate time, then the marks as one
radio group of equal 48-high cells (`surface_raised` with an `outline_soft` border; the chosen cell takes the
mark's soft fill and ink: success for Present, danger for Bunk and Not in college, info for Excused, neutral for
Late; the warning tone stays with ladder steps). An Exemption shows Excused | Came back and its line in info
("Department — Category: note · 10:10–10:40, by Name. Not in the %."); a locked row a pill and the server's reason;
a Hold "Called to office". Above 1.3× text the cells wrap. The pinned bar holds the send status (sending, "Sent at
08:12" in success, "Saved on this phone…" with the offline glyph, "Not sent: reason" in danger) over "Everyone else
present" (tonal) and "Send N marks" (filled), stacked above 1.3×. **Homework** rows lead with the subject code on a
`brand_soft` tile and put "N to mark" in the figure face in brand; the detail groups hand-ins (To mark, Marked, Not
handed in) with the mark as `17/20` in Figure 700, and marking opens a sheet.

## Do's and Don'ts

### Do:
- **Do** derive every brand role from one primary through `HBrandScheme`; send `primary` / `accent` in `mobile_theme` to rebrand.
- **Do** put a screen's one big figure on a `brand_fill` band with `on_brand_fill` ink and `HOpacity.muted` (0.78) for secondary lines.
- **Do** use `brand_fill_strong` for a block that sits on the band, and `on_brand_accent` for the thresholds and times on it.
- **Do** set every column figure in the display face with tabular numerals, right-aligned.
- **Do** rule tables with 1 px `divider` hairlines on a flat card, and reflow them into stacked rows at large text.
- **Do** put a row's ladder label on its own line under the name, and quote the SOP's own wording for what each line means.
- **Do** clamp the Display XL figure's text scale (1.3×) and let it scale down to fit, while the rest of the screen grows freely.

### Don't:
- **Don't** use navy as a brand surface, or tint dark surfaces navy.
- **Don't** use the warning tone for anything but ladder steps.
- **Don't** use apricot (`on_brand_accent`) for anything but threshold marks and times.
- **Don't** put eyebrow or kicker labels above the now/next strip or the figure.
- **Don't** shadow the band, the strip or the subject table.
- **Don't** hand-pick a literal colour, text style, inset, radius or duration in app code; read `context.h` and the `H*` tokens.

## Presets (`HPresets.builtIn`)

| id | How it is built | Light band (fill / strong) | Dark band (fill / strong) |
|---|---|---|---|
| `heuser_classic` (default, fallback) | `HBrandScheme.preset(primary: kHeuserPrimary #881A21, accent: #A85A1E)` | `#881A21` / `#621318` | `#74161C` / `#541014` |
| `navy_night` | `copyWith` over Heuser Classic: brand `#00172E`, soft `#DCDDE8`, surface `#F5F5F7`; dark brand `#9FB3D9` | `#00172E` | `#00172E` |
| `apricot_dawn` | `copyWith`: brand `#A8541A`, soft `#FFEBD8`, cream surfaces `#FFFBF7`; dark brand `#FFBC7D`, surfaces `#1A1410` | `#A8541A` | `#7A3D13` |
| `mint_calm` | `copyWith`: brand `#2E7D5B`, soft `#D7F0E4`, surfaces `#F7FBF9`; dark brand `#8FD6B4`, surfaces `#0B1A14` | `#2E7D5B` | `#1F5A40` |

Every preset computes its `brand_fill_strong` and `on_brand_accent` with `HBrandScheme.fillStrong`
/ `bandAccent`. Full values: `packages/heuser_ds/lib/src/theme/presets/`.

**Adding a preset:** prefer `HBrandScheme.preset(primary: …)`; new file under
`packages/heuser_ds/lib/src/theme/presets/` → add to `HPresets.builtIn` (`preset_registry.dart`)
→ add the id to the backend `BUILTIN_MOBILE_PRESETS` → `make update-goldens` → add a row here.

## Resolution (admin policy + user preference)

`GET /api/v1/site-branding/` returns a `mobile_theme` block:

```json
{
  "active_preset": "heuser_classic",
  "allow_user_override": true,
  "presets": [
    {"id": "school_blue", "label": "School Blue",
     "primary": "#2A5C9A", "accent": "#A85A1E",
     "light": {"brand_soft": "#DCE8F7"},
     "dark":  {}}
  ]
}
```

`MobileThemeCodec.decode` (`packages/heuser_ds/lib/src/theme/remote/mobile_theme_codec.dart`) is
lenient: a preset with a valid `primary` hex is rebuilt from that one colour (plus optional
`accent`) through `HBrandScheme` before any per-role override in `light` / `dark` applies; unknown
keys are ignored, bad hex dropped, a missing side or role falls back to the built-in preset with
the same id (else Heuser Classic), presets with invalid ids dropped, unknown `active_preset` →
`null`. `resolveTheme` (`lib/app/theme/theme_resolver.dart`) then picks: user's preset **if**
`allow_user_override` and it still exists → admin's `active_preset` → Heuser Classic; brightness
from the user's mode (system → OS). `ThemeCubit` loads the cached policy before the first frame
and refreshes from the network afterwards, so the admin's theme shows on a cold start.

## Tokens (Dart reference)

| Token | Values |
|---|---|
| `HSpace` | 4-pt grid: x1 4 · x2 8 · x3 12 · x4 16 · x5 20 · x6 24 · x7 28 · x8 32 · x10 40 · x12 48 · x16 64; `gutter` 16, `section` 24; `page`, `card` (16), `hero` (20) insets; `gap*`/`hgap*` boxes |
| `HRadius` | sm 12 · md 16 · lg 20 · xl 28 · pill 999; `sheet` (top corners xl) |
| `HOpacity` | `muted` 0.78: secondary text on a fill with no muted role of its own (the band) |
| `HElevation` | flat (outline only) · raised · floating · overlay, tinted with `text_primary` in light, black-deep in dark |
| `HMotion` | fast 120 ms · standard 220 · slow 360 · emphasized 480 · page 500 (Cupertino push) · sheet 450; curves `easeOut`, `enter`, `exit`, `spring` and the iOS set `iosEase` (fastEaseInToSlowEaseOut), `decelerate`, `accelerate`, `iosSheet`; `enabled=false` under reduce-motion (every duration collapses to 0) |
| `HSprings` | `snappy` 300 ms (presses, toggles, thumbs) · `smooth` 450 ms (sheets, layout, progress) · `bouncy` 500 ms / 0.2 (success, badges, toasts) · `gentle` 600 ms / 0.1 (hero settle); driven by `HSpringBuilder` |
| `HTypeScale` | `displayXl` 84 · display Lg/Md/Sm 44/36/30 · `largeTitle` 34 · `figure` 18 (Barlow Semi Condensed) · headline Lg/Md/Sm 26/22/19 · title Lg/Md/Sm 17/15/13 · body Lg/Md/Sm 16/14/12 · label Lg/Md/Sm 14/12/11 · mono 13 · picker 21 (Manrope / SF Pro) |
| `HFonts` | `ui` Manrope (variable), `display` BarlowSemiCondensed; both bundled in the package (OFL); `systemUiOnApple` |

## Motion

- Press: scale 0.97 over `fast`; hover/pressed tint = 6–12 % of `text_primary`.
- Entrances: `hFadeInUp` (fade + 12 px rise, `standard`, `enter` curve);
  lists stagger 40 ms per item (max 8).
- Transitions: drill-downs push with `HPage` (iOS parallax, edge swipe-back
  that follows the finger, on every platform); detail pages that should cover
  the tab bar are pushed on the root navigator. Self-contained tasks open as
  `HSheetPage` page sheets (the page behind recedes; drag down to dismiss).
  Root swaps (splash, signed out ↔ in) fade with `HFadePage`. Form steps use
  `HStepTransition`. Tab switches are instant, as on iOS.
- Feedback: `hPop` for success, `hShake` for validation errors, haptics via
  `HHaptics` (selection / tap / success / error).
- Springs: anything a finger can interrupt (presses, toggles, thumbs, pills,
  progress) moves on an `HSprings` spring through `HSpringBuilder`, so a change
  mid-flight keeps its velocity instead of restarting a tween. This is the
  iOS feel; fixed-duration tweens are for entrances and fades only.
- Reduce motion: `MediaQuery`/`accessibilityFeatures.disableAnimations` flips
  `HMotion.enabled`; presets and spinners render static and springs snap.

## Accessibility

- Every control is announced **once**: a component that sets a semantics
  label hides the text that repeats it (`HPressable.excludeChildSemantics`,
  `Semantics(excludeSemantics: true)`), and labelled toggles merge their
  visible label and description into one node.
  `packages/heuser_ds/test/unit/semantics_test.dart` pins this for buttons,
  chips, switches, checkboxes and the stepper.
- Meaning carried by colour or an icon is also spoken: task state on tracker
  tiles, unread inbox items, the stage bar's "Stage n of m: …" summary, the
  scoreboard figure's percentage. Ladder risk is written ("Below 85%", "Flag · 90%"), not only coloured.
- `HNavBar(maxLabelScale:)` caps tab-label text size (five labels truncate past about 1.3×);
  above the cap, long-pressing a tab shows `HNavLargeContent`, its icon and label at full size,
  as the iOS large content viewer. The bubble follows the finger across tabs and lifting selects
  the tab under it (nothing when lifted off the bar). The bubble is `surface_raised`, radius lg,
  `outline_soft` border, the floating shadow in light only, max width 256.
- Layouts grow with the text scale (no fixed heights around text: use min
  heights plus padding); inputs, buttons, chips, the segmented control, the
  nav bar and the stage bar have 2.0× goldens, pages have 200 % widget tests.
  Tables reflow into stacked rows above 1.35×.
- A visually hidden engine input (the OTP field's transparent `TextField`)
  stays in the semantics tree as one labelled text field; the cells it draws
  are excluded. Sheets lift above the keyboard (`viewInsets`).
- Toasts are announced (live region; explicit announcement on iOS) and their
  action is a real button with a 48 dp target.
- Icon-only buttons require `semanticsLabel`; decorative overlays (splash,
  lock screen backdrop) are excluded from semantics.

## Cupertino as the engine (no Material)

The app uses Flutter's Cupertino library for **behaviour**: route physics and
edge swipe-back, page sheets, pickers, large titles, inset-grouped lists,
text editing, refresh. It never uses it for **style**: the Heuser theme drives
every visible value, so the app feels native without looking like stock iOS.
**Material is not used at all**, on iOS or Android.

- The root is `CupertinoApp.router` (`lib/app/app.dart`), themed by
  `cupertinoThemeFrom(HThemeData)`
  (`packages/heuser_ds/lib/src/theme/bridge/cupertino_bridge.dart`):
  brand as primary, translucent `surface` bars, every text style from
  `HTypeScale` (large nav titles in Barlow). `HThemeScope` also installs it
  explicitly as a `CupertinoTheme`, plus a `DefaultSelectionStyle` (brand
  caret, `brandSoft` selection).
- Text editing: `HTextField` / `HOtpField` run on
  `CupertinoTextField.borderless` inside `HFieldFrame` (iOS caret, magnifier
  and toolbar on both platforms).
- `HScaffold` is widgets-only: it lifts the bottom bar with the keyboard, runs
  the body under the translucent tab bar (adding its height to the body's
  bottom padding) and hosts the `ScrollNotificationObserver` the Cupertino nav
  bars use.
- `HBottomSheet` is a `CupertinoModalPopupRoute` with a drag-to-dismiss
  gesture on a spring; dialogs, action sheets and page sheets are Cupertino
  routes too.
- `CupertinoColors` and `CupertinoDynamicColor` are banned: every Cupertino
  widget is given explicit `h.colors`.
- `scripts/check-imports.sh` fails on any `material.dart` import and on
  Cupertino imports outside the DS bridge, components and foundation (and
  `lib/app/app.dart`). The app's `uses-material-design` is off, so the
  Material icon font is not bundled.
