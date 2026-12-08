import 'package:flutter/widgets.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';

/// Page frame: surface background, optional `HAppBar`-style top bar, body,
/// an optional bottom bar pinned above the keyboard/safe area (the place for
/// the primary CTA) and an optional bottom navigation.
///
/// Built on the widgets layer only (no Material): it lifts the bottom bar
/// with the keyboard, can run the body under a translucent [bottomNav]
/// (adding the nav's height to the body's bottom padding), and hosts the
/// [ScrollNotificationObserver] that Cupertino navigation bars listen to for
/// their scroll-under hairline.
class HScaffold extends StatelessWidget {
  /// Creates a scaffold.
  const HScaffold({
    required this.body,
    this.appBar,
    this.bottomBar,
    this.bottomNav,
    this.backgroundColor,
    this.resizeToAvoidBottomInset = true,
    this.safeAreaBody = true,
    this.extendBodyBehindNav = false,
    super.key,
  });

  /// Content.
  final Widget body;

  /// Top bar (typically `HAppBar`).
  final Widget? appBar;

  /// Pinned bottom content (CTA row). Receives safe-area padding.
  final Widget? bottomBar;

  /// Bottom navigation (typically `HNavBar`); drawn below [bottomBar].
  final Widget? bottomNav;

  /// Page background; defaults to `surface`.
  final Color? backgroundColor;

  /// Shrink the page for the keyboard.
  final bool resizeToAvoidBottomInset;

  /// Apply a safe area to the body's sides and bottom when no bars exist.
  final bool safeAreaBody;

  /// Let the body run under the (translucent) [bottomNav]; the nav's height
  /// is added to the body's bottom padding so scroll views can still reach
  /// their last item.
  final bool extendBodyBehindNav;

  @override
  Widget build(BuildContext context) {
    final h = context.h;
    final bg = backgroundColor ?? h.colors.surface;
    final media = MediaQuery.of(context);
    // The keyboard covers the nav, so only the part above it lifts content.
    final keyboard = resizeToAvoidBottomInset ? media.viewInsets.bottom : 0.0;
    final hasBottom = bottomBar != null || bottomNav != null;

    Widget page = Column(
      children: [
        ?appBar,
        Expanded(
          child: safeAreaBody
              ? SafeArea(top: appBar == null, bottom: !hasBottom, child: body)
              : body,
        ),
        if (bottomBar != null)
          ColoredBox(
            color: bg,
            child: SafeArea(
              top: false,
              bottom: bottomNav == null && keyboard == 0,
              child: bottomBar!,
            ),
          ),
      ],
    );

    if (bottomNav != null) {
      page = keyboard > 0
          // While typing the nav sits under the keyboard; don't reserve it.
          ? page
          : CustomMultiChildLayout(
              delegate: _NavLayout(extend: extendBodyBehindNav),
              children: [
                LayoutId(
                  id: _Slot.body,
                  child: _NavPadded(child: page),
                ),
                LayoutId(id: _Slot.nav, child: bottomNav!),
              ],
            );
    }

    return ScrollNotificationObserver(
      child: ColoredBox(
        color: bg,
        child: Padding(
          padding: EdgeInsets.only(bottom: keyboard),
          child: MediaQuery.removeViewInsets(
            context: context,
            removeBottom: keyboard > 0,
            child: page,
          ),
        ),
      ),
    );
  }
}

enum _Slot { body, nav }

/// Body constraints that carry the nav height, read by [_NavPadded].
class _NavConstraints extends BoxConstraints {
  const _NavConstraints({
    required this.navHeight,
    required double width,
    required double height,
  }) : super(
         minWidth: width,
         maxWidth: width,
         minHeight: height,
         maxHeight: height,
       );

  final double navHeight;

  @override
  bool operator ==(Object other) =>
      other is _NavConstraints &&
      other.navHeight == navHeight &&
      super == other;

  @override
  int get hashCode => Object.hash(super.hashCode, navHeight);
}

/// Lays the nav at the bottom first, then the body either above it or (when
/// [extend]) full height under it.
class _NavLayout extends MultiChildLayoutDelegate {
  _NavLayout({required this.extend});

  final bool extend;

  @override
  void performLayout(Size size) {
    final navSize = layoutChild(
      _Slot.nav,
      BoxConstraints.tightFor(width: size.width),
    );
    positionChild(_Slot.nav, Offset(0, size.height - navSize.height));
    final bodyHeight = extend ? size.height : size.height - navSize.height;
    layoutChild(
      _Slot.body,
      _NavConstraints(
        navHeight: extend ? navSize.height : 0,
        width: size.width,
        height: bodyHeight,
      ),
    );
    positionChild(_Slot.body, Offset.zero);
  }

  @override
  bool shouldRelayout(_NavLayout oldDelegate) => oldDelegate.extend != extend;
}

/// Adds the nav height (when the body runs under it) to the body's bottom
/// padding, so slivers and safe areas clear the translucent bar.
class _NavPadded extends StatelessWidget {
  const _NavPadded({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final nav = constraints is _NavConstraints ? constraints.navHeight : 0.0;
      if (nav == 0) {
        // The nav reserves its own space (and its safe area) below the body.
        return MediaQuery.removePadding(
          context: context,
          removeBottom: true,
          child: SizedBox.expand(child: child),
        );
      }
      final media = MediaQuery.of(context);
      return MediaQuery(
        data: media.copyWith(
          padding: media.padding.copyWith(bottom: nav),
          viewPadding: media.viewPadding.copyWith(
            bottom: nav > media.viewPadding.bottom
                ? nav
                : media.viewPadding.bottom,
          ),
        ),
        child: SizedBox.expand(child: child),
      );
    },
  );
}
