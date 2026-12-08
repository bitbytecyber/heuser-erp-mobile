import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:heuser_ds/src/components/buttons/h_pressable.dart';
import 'package:heuser_ds/src/foundation/h_haptics.dart';
import 'package:heuser_ds/src/foundation/h_icon.dart';
import 'package:heuser_ds/src/foundation/h_icons.dart';
import 'package:heuser_ds/src/foundation/h_text.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';
import 'package:heuser_ds/src/tokens/h_motion.dart';
import 'package:heuser_ds/src/tokens/h_spacing.dart';

part 'h_photo_viewer_internal.dart';

/// An action in the [HPhotoViewer]'s top bar (e.g. download).
class HPhotoAction {
  /// Creates the action.
  const HPhotoAction({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.busy = false,
  });

  /// Glyph.
  final IconData icon;

  /// Screen-reader label.
  final String label;

  /// Runs with the index on screen.
  final ValueChanged<int>? onPressed;

  /// Dimmed and inert while true.
  final bool busy;
}

/// Full-screen photos: swipe between them, pinch or double-tap to zoom
/// (paging locks while zoomed), tap to hide or show the bars. The top bar
/// has Close, "3 of 6" and [actions]; the bottom bar the caption.
///
/// Like a photo library, the backdrop is near-black and the chrome white in
/// every preset and brightness: a photo is judged against black, never
/// against a tinted surface. It is the second surface (with `HBarcode`) that
/// deliberately ignores the theme's colour roles. Images come from
/// [itemBuilder], so the DS stays free of any image-loading package.
class HPhotoViewer extends StatefulWidget {
  /// Creates the viewer.
  const HPhotoViewer({
    required this.count,
    required this.itemBuilder,
    required this.closeLabel,
    required this.counterLabel,
    this.initialIndex = 0,
    this.captionOf,
    this.onClose,
    this.onIndexChanged,
    this.actions = const [],
    super.key,
  });

  /// The backdrop.
  static const Color backdrop = Color(0xFF0B0B0C);

  /// Text and glyphs over [backdrop].
  static const Color ink = Color(0xFFFFFFFF);

  /// Secondary text over [backdrop].
  static const Color inkMuted = Color(0xB3FFFFFF);

  /// The bars' scrim, so white text reads over a bright photo.
  static const Color scrim = Color(0x99000000);

  /// How many photos.
  final int count;

  /// The photo at an index (fit inside the page; the viewer zooms it).
  final IndexedWidgetBuilder itemBuilder;

  /// "Close" for screen readers.
  final String closeLabel;

  /// "3 of 6" for (index + 1, count).
  final String Function(int position, int count) counterLabel;

  /// Which photo opens first.
  final int initialIndex;

  /// The caption under a photo (`null` or empty: none).
  final String? Function(int index)? captionOf;

  /// Close (defaults to popping the route).
  final VoidCallback? onClose;

  /// The photo on screen changed.
  final ValueChanged<int>? onIndexChanged;

  /// Top-bar actions.
  final List<HPhotoAction> actions;

  @override
  State<HPhotoViewer> createState() => _HPhotoViewerState();
}

class _HPhotoViewerState extends State<HPhotoViewer> {
  late final PageController _pages = PageController(
    initialPage: widget.initialIndex,
  );
  late int _index = widget.initialIndex;
  var _chrome = true;
  var _zoomed = false;
  // Fingers on the glass: with two, a pinch must not turn the page.
  var _pointers = 0;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _close() => widget.onClose != null
      ? widget.onClose!()
      : Navigator.of(context).maybePop();

  @override
  Widget build(BuildContext context) {
    final motion = context.h.motion;
    final pad = MediaQuery.paddingOf(context);
    final caption = widget.captionOf?.call(_index);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      // White status bar over the black backdrop, whatever the theme.
      value: SystemUiOverlayStyle.light,
      child: Listener(
        onPointerDown: (_) => _fingers(1),
        onPointerUp: (_) => _fingers(-1),
        onPointerCancel: (_) => _fingers(-1),
        child: ColoredBox(
          color: HPhotoViewer.backdrop,
          child: Stack(
            fit: StackFit.expand,
            children: [
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => setState(() => _chrome = !_chrome),
                child: PageView.builder(
                  controller: _pages,
                  itemCount: widget.count,
                  physics: _zoomed || _pointers > 1
                      ? const NeverScrollableScrollPhysics()
                      : const PageScrollPhysics(),
                  onPageChanged: (i) {
                    unawaited(HHaptics.selection());
                    setState(() => _index = i);
                    widget.onIndexChanged?.call(i);
                  },
                  itemBuilder: (context, i) => _ZoomPage(
                    onZoomed: (z) {
                      if (z != _zoomed) setState(() => _zoomed = z);
                    },
                    child: widget.itemBuilder(context, i),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                child: _Bar(
                  visible: _chrome,
                  motion: motion,
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      HSpace.x2,
                      pad.top + HSpace.x1,
                      HSpace.x2,
                      HSpace.x2,
                    ),
                    child: Row(
                      children: [
                        _Glyph(
                          icon: HIcons.close,
                          label: widget.closeLabel,
                          onPressed: _close,
                        ),
                        Expanded(
                          child: HText(
                            widget.counterLabel(_index + 1, widget.count),
                            style: HTextStyle.titleSm,
                            color: HPhotoViewer.ink,
                            align: TextAlign.center,
                            tabular: true,
                          ),
                        ),
                        for (final a in widget.actions)
                          _Glyph(
                            icon: a.icon,
                            label: a.label,
                            busy: a.busy,
                            onPressed: a.onPressed == null || a.busy
                                ? null
                                : () => a.onPressed!(_index),
                          ),
                        if (widget.actions.isEmpty) const SizedBox(width: 44),
                      ],
                    ),
                  ),
                ),
              ),
              if (caption != null && caption.trim().isNotEmpty)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: _Bar(
                    visible: _chrome,
                    motion: motion,
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        HSpace.gutter,
                        HSpace.x3,
                        HSpace.gutter,
                        pad.bottom + HSpace.x4,
                      ),
                      child: HText(caption, color: HPhotoViewer.ink),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _fingers(int delta) {
    final before = _pointers;
    _pointers = (_pointers + delta).clamp(0, 10);
    if ((before > 1) != (_pointers > 1)) setState(() {});
  }
}
