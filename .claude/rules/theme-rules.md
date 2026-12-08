# Theme rules

The look of this app is a bespoke design system (`packages/heuser_ds`), not
Material and not stock iOS. Cupertino supplies native behaviour underneath it;
Material is not used at all. These rules keep it that way; `scripts/check-imports.sh`,
`scripts/check-ds-goldens.sh` and the goldens enforce most of them in CI.

## 1. Tokens only

- Never write a literal `Color(0x…)`, `Colors.*`, `TextStyle(...)`,
  `EdgeInsets.all(12)`, `BorderRadius.circular(8)` or `Duration(milliseconds: …)`
  in `lib/` or `apps/`. Read them from the theme:
  `final h = context.h;` then `h.colors.brand`, `h.type.titleMd`,
  `HSpace.x4`, `HRadius.md`, `h.motion.standard`.
- Spacing is a 4-pt grid (`HSpace.x1 … x10`, `gutter`, `section`). Radii are
  `sm 12 / md 16 / lg 20 / xl 28 / pill`. If a design needs a value that is not
  a token, add the token to the DS (with a golden) rather than inlining it.
- Colour roles are semantic (`brand`, `brandSoft`, `surfaceRaised`,
  `textSecondary`, `dangerSoft`…). Never pick a role because it "looks right";
  pick the one that means what the element is.

## 2. Cupertino is the engine, Material is not used

- `package:flutter/material.dart` is imported nowhere (app, DS, Widgetbook,
  tests). The root is `CupertinoApp.router`; text fields run on
  `CupertinoTextField`; `HScaffold` and `HBottomSheet` are built on the widgets
  layer and Cupertino routes. `scripts/check-imports.sh` fails on any Material
  import.
- `package:flutter/cupertino.dart` may be imported only in
  `packages/heuser_ds/lib/src/{theme/bridge,components,foundation}/**` and
  `lib/app/app.dart`. Everywhere else import `package:flutter/widgets.dart` and
  `package:heuser_ds/heuser_ds.dart`.
- Cupertino is the engine for behaviour: routes and swipe-back, sheets,
  pickers, navigation bars and large titles, grouped lists, text editing,
  refresh. Wrap it in an H component; never use it directly in `lib/`.
- Never use `CupertinoColors.*` or `CupertinoDynamicColor`: Cupertino widgets
  default to iOS system blue/greys, which is what would make the app look like
  a copy of iOS. Pass explicit `h.colors` to every one (`check-imports.sh`).
- `cupertino_bridge.dart` exists so engine widgets we cannot restyle (nav bar
  text, picker rows, selection handles) still match. It is derived from
  `HThemeData`; never the other way round.
- Third-party widgets that ship Material defaults (e.g.
  `infinite_scroll_pagination` indicators) must be given H builders for every
  slot so no Material widget ever renders.

## 3. One primary, derived roles, contrast

- Every brand role is derived from one primary colour (`kHeuserPrimary`,
  Heuser maroon) by `HBrandScheme`: `brand`, `onBrand`, `brandSoft`,
  `brandStrong`, `brandFill`, `onBrandFill`, `brandFillStrong`,
  `onBrandAccent`, the focus ring and the faint tint on neutral surfaces, in
  light and dark. `primary` in the backend `mobile_theme` restyles all of
  them; never hand-pick one brand role on its own.
- Tints come from `HBrandScheme`: `brandSoft` is the brand mixed 84 % toward
  white, `accentSoft` the accent 86 %. Status tints (`successSoft`,
  `warningSoft`, `dangerSoft`, `infoSoft`) are fixed per scheme.
- Navy is not a brand surface. `navy_night` is an optional user preset, not
  the brand; nothing in the default look is navy.
- Text roles must reach 4.5:1 against the surface they are documented for;
  `onBrand`/`onAccent`/`onBrandFill` against their fills likewise, and
  `onBrandAccent` on `brandFill` and `brandFillStrong`. The preset and brand
  scheme tests assert this.
- Danger stays the M3 red family (`#B3261E`), distinct from the brand red, so
  an error never reads as branding.

## 4. Presets and remote themes

- A preset is `HPreset{id, label, light, dark, fonts?}` in
  `packages/heuser_ds/lib/src/theme/presets/`. Adding one: new file →
  register in `preset_registry.dart` → add the id to the backend
  `BUILTIN_MOBILE_PRESETS` → `make update-goldens` → row in DESIGN.md.
- The admin's `mobile_theme` (from `GET /api/v1/site-branding/`) is decoded
  leniently (`mobile_theme_codec.dart`): a missing role falls back to the
  built-in preset with the same id, else to Heuser Classic; an invalid hex is
  dropped. The app must never crash or go blank because of a theme payload.
- Resolution order is in `app/theme/theme_resolver.dart` and must stay pure:
  remote policy → user preference (only if `allow_user_override`) → system
  brightness.

## 5. Every component is catalogued and golden-tested

- A new `h_<name>.dart` under `packages/heuser_ds/lib/src/components/` needs
  `apps/widgetbook/lib/use_cases/<name>_use_case.dart` and
  `packages/heuser_ds/test/goldens/h_<name>_golden_test.dart` rendering it in
  every preset × light/dark (use `goldenPresetMatrix`). Inputs and buttons
  also render at text scale 1.3 and 2.0.
- Goldens are generated on the pinned Flutter in CI (`mac_mini_m2`). Locally on
  Windows run `make goldens`; platform goldens are disabled so fonts render
  identically.

## 6. Motion

- Durations/curves come from `h.motion` (`fast 120`, `standard 220`,
  `slow 360`, `emphasized 480`, `page 500`, `sheet 450`; iOS curves `iosEase`,
  `decelerate`, `accelerate`, `iosSheet`). Respect `MediaQuery.disableAnimations`.
- Anything a finger can interrupt (press, toggle, thumb, pill, progress) moves
  on an `HSprings` spring via `HSpringBuilder`, never a fixed-duration tween.
  `HSpringBuilder` is the one sanctioned `AnimationController` in the DS.
- Routes are `HPage` (pushes: native parallax + edge swipe-back), `HFadePage`
  (root swaps) or `HSheetPage` (page sheets); never `CustomTransitionPage`.
  Steps use `HStepTransition`. A page that could lose work on swipe-back wraps
  itself in a `PopScope` that routes leaving through its bloc. Micro-
  interactions use the `HAnimate` presets built on flutter_animate. Never
  hand-roll an `AnimationController` for something those cover.
- Haptics through `HHaptics` only (`selection`, `success`, `error`). Haptics
  that Cupertino engine widgets fire themselves (picker ticks, context-menu
  open) are fine.
