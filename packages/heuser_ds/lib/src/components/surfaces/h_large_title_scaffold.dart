import 'package:flutter/cupertino.dart';
import 'package:heuser_ds/src/components/feedback/h_sliver_refresh.dart';
import 'package:heuser_ds/src/components/surfaces/h_scaffold.dart';
import 'package:heuser_ds/src/foundation/h_pages.dart';
import 'package:heuser_ds/src/theme/bridge/cupertino_bridge.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';
import 'package:heuser_ds/src/tokens/h_spacing.dart';

/// A top-level page with an iOS large title: the title (in the brand display
/// face) sits big above the content and collapses into a blurred bar as you
/// scroll; it stretches on overscroll. Optional pull to refresh.
///
/// Content is given as [slivers] (or plain [children], laid out in a padded
/// list). Set [grouped] for settings-style pages built from `HListSection`s.
class HLargeTitleScaffold extends StatelessWidget {
  /// Creates the page.
  const HLargeTitleScaffold({
    required this.title,
    this.slivers = const [],
    this.children,
    this.leading,
    this.actions = const [],
    this.onRefresh,
    this.previousTitle,
    this.showBack,
    this.onBack,
    this.backLabel = 'Back',
    this.bottomBar,
    this.grouped = false,
    this.padding = const EdgeInsets.fromLTRB(
      HSpace.gutter,
      HSpace.x2,
      HSpace.gutter,
      HSpace.x6,
    ),
    this.controller,
    this.refreshLabel,
    super.key,
  });

  /// The large title.
  final String title;

  /// Content slivers (ignored when [children] is given).
  final List<Widget> slivers;

  /// Plain content, laid out in a list with [padding].
  final List<Widget>? children;

  /// Custom leading (overrides the back button).
  final Widget? leading;

  /// Trailing bar actions.
  final List<Widget> actions;

  /// Pull to refresh; the indicator spins until it completes.
  final Future<void> Function()? onRefresh;

  /// Title of the page behind (shown by the back chevron).
  final String? previousTitle;

  /// Force the back button on/off; defaults to "can pop".
  final bool? showBack;

  /// Back handler; defaults to `Navigator.maybePop`.
  final VoidCallback? onBack;

  /// Accessible label of the back button.
  final String backLabel;

  /// Pinned bottom content (CTA).
  final Widget? bottomBar;

  /// Grouped background (`surfaceAlt`) for `HListSection` pages.
  final bool grouped;

  /// Padding around [children].
  final EdgeInsetsGeometry padding;

  /// Scroll controller.
  final ScrollController? controller;

  /// Screen-reader label while refreshing.
  final String? refreshLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.h.colors;
    final bg = grouped ? c.surfaceAlt : c.surface;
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
    final content = children == null
        ? slivers
        : [
            SliverPadding(
              padding: padding,
              sliver: SliverList.list(children: children!),
            ),
          ];
    return HScaffold(
      backgroundColor: bg,
      safeAreaBody: false,
      bottomBar: bottomBar,
      body: CustomScrollView(
        controller: controller ?? HSheetScope.scrollControllerOf(context),
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        slivers: [
          CupertinoSliverNavigationBar(
            largeTitle: Text(title),
            automaticallyImplyLeading: false,
            leading: lead,
            trailing: actions.isEmpty
                ? null
                : Row(mainAxisSize: MainAxisSize.min, children: actions),
            backgroundColor: bg.withValues(alpha: kHBarOpacity),
            border: Border(bottom: BorderSide(color: c.divider, width: 0)),
            brightness: c.brightness,
            // The refresh control needs the overscroll; only stretch the
            // title on pages without one.
            stretch: onRefresh == null,
            transitionBetweenRoutes: false,
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: HSpace.x2,
            ),
          ),
          if (onRefresh != null)
            HSliverRefresh(onRefresh: onRefresh!, semanticsLabel: refreshLabel),
          ...content,
          // Clears the home indicator and a translucent tab bar.
          const SliverSafeArea(top: false, sliver: SliverToBoxAdapter()),
        ],
      ),
    );
  }
}
