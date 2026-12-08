import 'package:flutter/cupertino.dart';
import 'package:heuser_ds/src/components/buttons/h_icon_button.dart';
import 'package:heuser_ds/src/foundation/h_text.dart';
import 'package:heuser_ds/src/theme/bridge/cupertino_bridge.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';
import 'package:heuser_ds/src/tokens/h_spacing.dart';

/// Top bar: back button, centred title (+ subtitle), trailing actions.
///
/// Built on `CupertinoNavigationBar` for native behaviour: a translucent,
/// blurred bar that gains its hairline only once content scrolls under it,
/// and (between `HPage` routes) the title and back label fly into each other
/// on push and follow the finger on swipe-back. Every colour and text style
/// comes from the H theme.
class HAppBar extends StatelessWidget {
  /// Creates an app bar.
  const HAppBar({
    this.title,
    this.subtitle,
    this.titleWidget,
    this.leading,
    this.showBack,
    this.onBack,
    this.actions = const [],
    this.centerTitle = true,
    this.backLabel = 'Back',
    this.previousTitle,
    super.key,
  });

  /// Title text.
  final String? title;

  /// Small line under the title.
  final String? subtitle;

  /// Custom title widget (overrides [title]).
  final Widget? titleWidget;

  /// Custom leading widget (overrides the back button).
  final Widget? leading;

  /// Force the back button on/off; defaults to "can pop".
  final bool? showBack;

  /// Back handler; defaults to `Navigator.maybePop`.
  final VoidCallback? onBack;

  /// Trailing widgets (usually [HIconButton]s).
  final List<Widget> actions;

  /// Kept for API compatibility: titles are always centred, as on iOS.
  final bool centerTitle;

  /// Accessible label of the back button.
  final String backLabel;

  /// Title of the page behind, shown next to the back chevron (iOS style).
  /// Without it only the chevron shows.
  final String? previousTitle;

  /// Bar height excluding the status bar.
  static const double height = 44;

  @override
  Widget build(BuildContext context) {
    final h = context.h;
    final c = h.colors;
    final canPop = showBack ?? Navigator.of(context).canPop();
    final lead =
        leading ??
        (canPop
            ? Semantics(
                label: backLabel,
                button: true,
                excludeSemantics: true,
                child: CupertinoNavigationBarBackButton(
                  color: c.brand,
                  previousPageTitle: previousTitle,
                  onPressed: onBack ?? () => Navigator.of(context).maybePop(),
                ),
              )
            : null);
    final middle =
        titleWidget ??
        (title == null && subtitle == null
            ? null
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (title != null)
                    HText(
                      title!,
                      style: HTextStyle.titleLg,
                      maxLines: 1,
                      align: TextAlign.center,
                    ),
                  if (subtitle != null)
                    HText(
                      subtitle!,
                      style: HTextStyle.bodySm,
                      tone: HTextTone.secondary,
                      maxLines: 1,
                      align: TextAlign.center,
                    ),
                ],
              ));
    return CupertinoNavigationBar(
      automaticallyImplyLeading: false,
      automaticallyImplyMiddle: false,
      leading: lead,
      middle: middle,
      trailing: actions.isEmpty
          ? null
          : Row(mainAxisSize: MainAxisSize.min, children: actions),
      backgroundColor: c.surface.withValues(alpha: kHBarOpacity),
      border: Border(bottom: BorderSide(color: c.divider, width: 0)),
      brightness: c.brightness,
      padding: const EdgeInsetsDirectional.symmetric(horizontal: HSpace.x2),
      // Our pages may host several bars (nested navigators); explicit hero
      // flights are opted into per route by HPage.
      transitionBetweenRoutes: false,
    );
  }
}
