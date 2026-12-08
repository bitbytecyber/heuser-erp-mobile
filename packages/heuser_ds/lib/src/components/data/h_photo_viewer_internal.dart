part of 'h_photo_viewer.dart';

/// A fading bar on the scrim; inert while hidden.
class _Bar extends StatelessWidget {
  const _Bar({
    required this.visible,
    required this.motion,
    required this.child,
  });
  final bool visible;
  final HMotion motion;
  final Widget child;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    ignoring: !visible,
    child: AnimatedOpacity(
      opacity: visible ? 1 : 0,
      duration: motion.fast,
      child: ColoredBox(color: HPhotoViewer.scrim, child: child),
    ),
  );
}

class _Glyph extends StatelessWidget {
  const _Glyph({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.busy = false,
  });
  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final bool busy;

  @override
  Widget build(BuildContext context) => HPressable(
    onPressed: onPressed,
    enabled: onPressed != null,
    semanticsLabel: label,
    builder: (context, state) => SizedBox.square(
      dimension: 44,
      child: Center(
        child: HIcon(
          icon,
          color: busy || onPressed == null
              ? HPhotoViewer.inkMuted
              : HPhotoViewer.ink,
        ),
      ),
    ),
  );
}

/// One photo: pinch to zoom (1–4×), double-tap to zoom in on the point
/// tapped or back out. Reports whether it is zoomed so paging can lock.
class _ZoomPage extends StatefulWidget {
  const _ZoomPage({required this.child, required this.onZoomed});
  final Widget child;
  final ValueChanged<bool> onZoomed;

  @override
  State<_ZoomPage> createState() => _ZoomPageState();
}

class _ZoomPageState extends State<_ZoomPage> {
  final _t = TransformationController();
  Offset _tap = Offset.zero;

  @override
  void dispose() {
    _t.dispose();
    super.dispose();
  }

  void _settle() => widget.onZoomed(_t.value.getMaxScaleOnAxis() > 1.01);

  void _toggle() {
    if (_t.value.getMaxScaleOnAxis() > 1.01) {
      _t.value = Matrix4.identity();
    } else {
      const s = 2.5;
      _t.value = Matrix4.identity()
        ..translateByDouble(-_tap.dx * (s - 1), -_tap.dy * (s - 1), 0, 1)
        ..scaleByDouble(s, s, 1, 1);
    }
    _settle();
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
    onDoubleTapDown: (d) => _tap = d.localPosition,
    onDoubleTap: _toggle,
    child: InteractiveViewer(
      transformationController: _t,
      maxScale: 4,
      onInteractionEnd: (_) => _settle(),
      child: Center(child: widget.child),
    ),
  );
}
