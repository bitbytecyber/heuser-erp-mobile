part of 'h_nav_bar.dart';

/// iOS's large content viewer over the whole row, so one long press spans
/// every tab: the bubble shows the tab under the finger and follows it as it
/// slides (a selection tick on each change); lifting selects that tab, and
/// lifting outside the bar selects nothing.
class _LargeContentViewer extends StatefulWidget {
  const _LargeContentViewer({
    required this.enabled,
    required this.items,
    required this.onSelect,
    required this.child,
  });
  final bool enabled;
  final List<HNavItem> items;
  final ValueChanged<int> onSelect;
  final Widget child;

  @override
  State<_LargeContentViewer> createState() => _LargeContentViewerState();
}

class _LargeContentViewerState extends State<_LargeContentViewer> {
  OverlayEntry? _bubble;
  final _target = ValueNotifier<int?>(null);

  /// The tab slot under [local], or `null` outside the row.
  int? _slot(Offset local) {
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !(Offset.zero & box.size).contains(local)) return null;
    final n = widget.items.length;
    return (local.dx / box.size.width * n).floor().clamp(0, n - 1);
  }

  void _retarget(int? i) {
    if (i == _target.value) return;
    if (i != null) unawaited(HHaptics.selection());
    _target.value = i;
  }

  void _start(LongPressStartDetails d) {
    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return;
    _retarget(_slot(d.localPosition));
    // Built in the overlay's context, above the bar's text-scale cap, so
    // the label renders at the user's full size.
    _bubble ??= OverlayEntry(
      builder: (_) => IgnorePointer(
        child: ValueListenableBuilder<int?>(
          valueListenable: _target,
          builder: (context, i, _) {
            if (i == null) return const SizedBox.shrink();
            final item = widget.items[i];
            return Center(
              child: HNavLargeContent(
                icon: item.activeIcon ?? item.icon,
                label: item.label,
              ),
            );
          },
        ),
      ),
    );
    overlay.insert(_bubble!);
  }

  void _end(LongPressEndDetails d) {
    final i = _slot(d.localPosition);
    _hide();
    if (i != null) widget.onSelect(i);
  }

  void _hide() {
    _bubble?.remove();
    _bubble = null;
    _target.value = null;
  }

  @override
  void dispose() {
    _bubble?.remove();
    _target.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) return widget.child;
    return GestureDetector(
      onLongPressStart: _start,
      onLongPressMoveUpdate: (d) => _retarget(_slot(d.localPosition)),
      onLongPressEnd: _end,
      onLongPressCancel: _hide,
      child: widget.child,
    );
  }
}
