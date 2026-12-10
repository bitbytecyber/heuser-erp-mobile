import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';

bool _reduced(NavigatorState? navigator) {
  final context = navigator?.context;
  return context != null &&
      (MediaQuery.maybeDisableAnimationsOf(context) ?? false);
}

/// A pushed page with native iOS motion on every platform: the incoming page
/// slides over with the outgoing one parallaxing behind it, and an edge swipe
/// pops it, following the finger. With "reduce motion" on it appears in place.
///
/// Use for every drill-down. Root swaps (signed out ↔ in) use [HFadePage].
class HPage<T> extends Page<T> {
  /// Creates the page.
  const HPage({
    required this.child,
    this.title,
    this.fullscreenDialog = false,
    super.key,
    super.name,
    super.arguments,
    super.restorationId,
  });

  /// Page content.
  final Widget child;

  /// Title, used for the back label of the page pushed above this one.
  final String? title;

  /// Slides up from the bottom and cannot be swiped back (modal flows).
  final bool fullscreenDialog;

  @override
  Route<T> createRoute(BuildContext context) => _HPageRoute<T>(this);
}

class _HPageRoute<T> extends PageRoute<T>
    with CupertinoRouteTransitionMixin<T> {
  _HPageRoute(HPage<T> page) : super(settings: page);

  HPage<T> get _page => settings as HPage<T>;

  @override
  Widget buildContent(BuildContext context) => _page.child;

  @override
  String? get title => _page.title;

  @override
  bool get maintainState => true;

  @override
  bool get fullscreenDialog => _page.fullscreenDialog;

  @override
  Duration get transitionDuration =>
      _reduced(navigator) ? Duration.zero : super.transitionDuration;

  @override
  Duration get reverseTransitionDuration =>
      _reduced(navigator) ? Duration.zero : super.reverseTransitionDuration;

  @override
  String get debugLabel => '${super.debugLabel}(${_page.name})';
}

/// A root swap: the new page fades through the old one (no direction, no
/// swipe-back). For splash → welcome, signed-out ↔ signed-in, portal entry.
class HFadePage<T> extends Page<T> {
  /// Creates the page.
  const HFadePage({required this.child, super.key, super.name});

  /// Page content.
  final Widget child;

  @override
  Route<T> createRoute(BuildContext context) => PageRouteBuilder<T>(
    settings: this,
    transitionDuration: _duration(context),
    reverseTransitionDuration: _duration(context),
    pageBuilder: (context, _, _) => child,
    transitionsBuilder: _transitions,
  );

  /// Fades in when it arrives. When a page is pushed over it, it slides a
  /// third of the way left beneath, exactly like a Cupertino page, so an
  /// edge swipe on the page above reveals it intact.
  static Widget _transitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final parallax =
        Tween<Offset>(begin: Offset.zero, end: const Offset(-1 / 3, 0)).animate(
          CurvedAnimation(
            parent: secondaryAnimation,
            curve: Curves.linearToEaseOut,
            reverseCurve: Curves.easeInToLinear,
          ),
        );
    return SlideTransition(
      position: parallax,
      child: FadeTransition(opacity: animation, child: child),
    );
  }

  static Duration _duration(BuildContext context) =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false
      ? Duration.zero
      : const Duration(milliseconds: 300);
}

/// A page presented as an iOS page sheet: it rises over the current page,
/// which recedes and rounds its corners, and can be dragged down to dismiss.
/// For self-contained tasks (edit something, pick something) with their own
/// Cancel/Done bar.
///
/// The sheet's scroll controller links content scrolling to the dismiss drag;
/// read it with [HSheetScope.scrollControllerOf].
class HSheetPage<T> extends Page<T> {
  /// Creates the page.
  const HSheetPage({
    required this.child,
    this.enableDrag = true,
    super.key,
    super.name,
  });

  /// Sheet content.
  final Widget child;

  /// Whether a downward drag dismisses the sheet.
  final bool enableDrag;

  @override
  Route<T> createRoute(BuildContext context) => _HSheetRoute<T>(
    settings: this,
    enableDrag: enableDrag,
    // The sheet starts below the status bar: its own bar must not reserve
    // room for it again.
    scrollableBuilder: (context, controller) => MediaQuery.removePadding(
      context: context,
      removeTop: true,
      child: _SheetBody(controller: controller, child: child),
    ),
  );
}

class _HSheetRoute<T> extends CupertinoSheetRoute<T> {
  _HSheetRoute({
    required super.settings,
    required super.scrollableBuilder,
    required super.enableDrag,
  });

  @override
  Duration get transitionDuration =>
      _reduced(navigator) ? Duration.zero : super.transitionDuration;

  @override
  Duration get reverseTransitionDuration =>
      _reduced(navigator) ? Duration.zero : super.reverseTransitionDuration;
}

/// Owns the unlinked controller a refusing sheet's content scrolls with.
class _SheetBody extends StatefulWidget {
  const _SheetBody({required this.controller, required this.child});

  final ScrollController controller;
  final Widget child;

  @override
  State<_SheetBody> createState() => _SheetBodyState();
}

class _SheetBodyState extends State<_SheetBody> {
  final _still = ScrollController();

  @override
  void dispose() {
    _still.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => HSheetScope(
    controller: widget.controller,
    still: _still,
    child: _HeldSheetDrag(child: widget.child),
  );
}

/// A form holding something typed refuses to pop, but the engine's drag does
/// not ask. While the route refuses, this takes the downward drag first.
class _HeldSheetDrag extends StatelessWidget {
  const _HeldSheetDrag({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final route = ModalRoute.of(context);
    bool held() => route?.popDisposition == RoutePopDisposition.doNotPop;
    return RawGestureDetector(
      behavior: HitTestBehavior.translucent,
      excludeFromSemantics: true,
      gestures: {
        _HeldDrag: GestureRecognizerFactoryWithHandlers<_HeldDrag>(
          () => _HeldDrag(held),
          (drag) => drag.onStart = (_) {},
        ),
      },
      child: child,
    );
  }
}

/// Competes for a drag only while [held].
class _HeldDrag extends VerticalDragGestureRecognizer {
  _HeldDrag(this.held);

  final bool Function() held;

  @override
  bool isPointerAllowed(PointerEvent event) =>
      held() && super.isPointerAllowed(event);
}

/// Gives sheet content access to the sheet's scroll controller.
class HSheetScope extends InheritedWidget {
  /// Creates the scope.
  const HSheetScope({
    required this.controller,
    required super.child,
    this.still,
    super.key,
  });

  /// Controller that links scrolling to the dismiss drag.
  final ScrollController controller;

  /// Used instead of [controller] while the sheet refuses to pop: a drag
  /// through scrolling content ignores `enableDrag`, so the content must not
  /// be linked to the sheet then.
  final ScrollController? still;

  /// The enclosing sheet's controller, or null outside a sheet. It is never
  /// null inside one: that would rebuild the scroll view and drop its fields'
  /// focus.
  static ScrollController? scrollControllerOf(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<HSheetScope>();
    final held =
        ModalRoute.of(context)?.popDisposition == RoutePopDisposition.doNotPop;
    return held ? scope?.still ?? scope?.controller : scope?.controller;
  }

  @override
  bool updateShouldNotify(HSheetScope oldWidget) =>
      controller != oldWidget.controller;
}

/// What shows behind a page that recedes under a page sheet: black, as on
/// iOS, so the receding page reads as a card. Place it directly under the
/// app's navigator (e.g. in `MaterialApp.builder`); opaque pages hide it.
class HSheetBackdrop extends StatelessWidget {
  /// Wraps the navigator [child].
  const HSheetBackdrop({required this.child, super.key});

  /// The navigator.
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      ColoredBox(color: const Color(0xFF000000), child: child);
}
