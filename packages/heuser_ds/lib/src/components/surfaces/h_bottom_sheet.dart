import 'package:flutter/cupertino.dart';
import 'package:heuser_ds/src/components/buttons/h_icon_button.dart';
import 'package:heuser_ds/src/foundation/h_icons.dart';
import 'package:heuser_ds/src/foundation/h_spring.dart';
import 'package:heuser_ds/src/foundation/h_text.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';
import 'package:heuser_ds/src/theme/h_theme_data.dart';
import 'package:heuser_ds/src/tokens/h_motion.dart';
import 'package:heuser_ds/src/tokens/h_radius.dart';
import 'package:heuser_ds/src/tokens/h_spacing.dart';

/// Modal bottom sheet with the system's rounded top, drag handle, optional
/// title row and safe-area padding. Confirmations, pickers and option lists
/// use this instead of dialogs.
class HBottomSheet extends StatelessWidget {
  /// Creates the sheet body (use [show] to present it).
  const HBottomSheet({
    required this.child,
    this.title,
    this.showClose = true,
    this.padding = const EdgeInsets.fromLTRB(
      HSpace.x4,
      0,
      HSpace.x4,
      HSpace.x4,
    ),
    this.closeLabel = 'Close',
    this.scrollBody = true,
    super.key,
  });

  /// Content.
  final Widget child;

  /// Title in the header row.
  final String? title;

  /// Shows the close button when a title is present.
  final bool showClose;

  /// Content padding.
  final EdgeInsetsGeometry padding;

  /// Accessible label of the close button.
  final String closeLabel;

  /// Wrap [child] in a scroll view. Set `false` when [child] scrolls itself
  /// (paged lists); it then gets the remaining height.
  final bool scrollBody;

  /// Presents [builder] as a modal sheet and resolves with its result.
  ///
  /// `CupertinoModalPopupRoute` is the engine (iOS rise, barrier, tap
  /// outside to dismiss); [_DragToDismiss] adds the pull-down gesture.
  static Future<T?> show<T>(
    BuildContext context, {
    required WidgetBuilder builder,
    bool isDismissible = true,
    // Kept for call-site compatibility; sheets always size to content.
    bool isScrollControlled = true,
    bool useRootNavigator = true,
  }) {
    final h = context.h;
    return Navigator.of(context, rootNavigator: useRootNavigator).push<T>(
      _HSheetRoute<T>(
        barrierColor: h.colors.overlay,
        barrierDismissible: isDismissible,
        reduceMotion: !h.motion.enabled,
        builder: (ctx) => _Scoped(
          h: h,
          // A tall sheet stops short of the status bar.
          child: Padding(
            padding: EdgeInsets.only(
              top: MediaQuery.paddingOf(ctx).top + HSpace.x6,
            ),
            child: _DragToDismiss(
              enabled: isDismissible,
              child: Builder(builder: builder),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final h = context.h;
    final c = h.colors;
    // Lift the sheet above the keyboard (e.g. HSearchSelect's search box);
    // the body scrolls within whatever height remains.
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    final sheet = Container(
      decoration: BoxDecoration(
        color: c.surfaceRaised,
        borderRadius: HRadius.sheet,
        boxShadow: h.elevation.overlay,
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                margin: const EdgeInsets.only(
                  top: HSpace.x2 + 2,
                  bottom: HSpace.x2,
                ),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: c.outlineSoft,
                  borderRadius: HRadius.pillAll,
                ),
              ),
            ),
            if (title != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  HSpace.x4,
                  HSpace.x1,
                  HSpace.x2,
                  HSpace.x2,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: HText(title!, style: HTextStyle.headlineSm),
                    ),
                    if (showClose)
                      HIconButton(
                        icon: HIcons.close,
                        semanticsLabel: closeLabel,
                        size: 36,
                        onPressed: () => Navigator.of(context).maybePop(),
                      ),
                  ],
                ),
              ),
            Flexible(
              child: scrollBody
                  ? SingleChildScrollView(padding: padding, child: child)
                  : Padding(padding: padding, child: child),
            ),
          ],
        ),
      ),
    );
    // Always the same Padding: swapping the tree when the keyboard opens
    // would remount the body, drop the focused field and close the keyboard
    // again (Android showed the sheet bouncing).
    return Padding(
      padding: EdgeInsets.only(bottom: keyboard),
      child: sheet,
    );
  }
}

class _HSheetRoute<T> extends CupertinoModalPopupRoute<T> {
  _HSheetRoute({
    required super.builder,
    required super.barrierColor,
    required super.barrierDismissible,
    required this.reduceMotion,
  });

  final bool reduceMotion;

  @override
  Duration get transitionDuration =>
      reduceMotion ? Duration.zero : super.transitionDuration;
}

/// Pull the sheet down to close it: it follows the finger, and a release
/// past a third of its height (or a downward fling) dismisses; otherwise it
/// springs back.
class _DragToDismiss extends StatefulWidget {
  const _DragToDismiss({required this.enabled, required this.child});

  final bool enabled;
  final Widget child;

  @override
  State<_DragToDismiss> createState() => _DragToDismissState();
}

class _DragToDismissState extends State<_DragToDismiss> {
  double _offset = 0;
  bool _dragging = false;

  void _end(DragEndDetails d) {
    final height = context.size?.height ?? 1;
    final velocity = d.primaryVelocity ?? 0;
    if (_offset > height / 3 || velocity > 700) {
      Navigator.of(context).maybePop();
      return;
    }
    setState(() {
      _dragging = false;
      _offset = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) return widget.child;
    return GestureDetector(
      onVerticalDragStart: (_) => setState(() => _dragging = true),
      onVerticalDragUpdate: (d) =>
          setState(() => _offset = (_offset + d.delta.dy).clamp(0, 10000)),
      onVerticalDragEnd: _end,
      child: HSpringBuilder(
        value: _offset,
        spring: _dragging ? HSprings.snappy : HSprings.smooth,
        builder: (context, y, child) =>
            Transform.translate(offset: Offset(0, y < 0 ? 0 : y), child: child),
        child: widget.child,
      ),
    );
  }
}

/// Re-installs the theme inside the sheet route (which is built under the
/// root navigator, possibly above the app's own `HThemeScope`).
class _Scoped extends StatelessWidget {
  const _Scoped({required this.h, required this.child});
  final HThemeData h;
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      HTheme.maybeOf(context) == null ? HTheme(data: h, child: child) : child;
}
