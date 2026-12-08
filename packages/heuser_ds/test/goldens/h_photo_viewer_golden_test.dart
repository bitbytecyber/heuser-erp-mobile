import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';

import '../helpers/golden.dart';

/// A stand-in photo: a landscape block in the theme's tints (the viewer
/// itself is the same in every preset).
Widget _photo(BuildContext context, int i) => AspectRatio(
  aspectRatio: 3 / 2,
  child: ColoredBox(
    color: i.isEven ? context.h.colors.brandSoft : context.h.colors.accentSoft,
  ),
);

void main() {
  for (final scale in const [1.0, 2.0]) {
    goldenPresetMatrix(
      'h_photo_viewer',
      (_) => SizedBox(
        height: 320,
        child: HPhotoViewer(
          count: 6,
          initialIndex: 2,
          itemBuilder: _photo,
          closeLabel: 'Close',
          counterLabel: (p, n) => '$p of $n',
          captionOf: (_) => 'Team photo before the final',
          actions: [
            HPhotoAction(
              icon: HIcons.download,
              label: 'Download',
              onPressed: (_) {},
            ),
          ],
        ),
      ),
      textScale: scale,
    );
  }
}
