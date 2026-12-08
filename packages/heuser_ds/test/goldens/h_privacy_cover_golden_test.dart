import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';

import '../helpers/golden.dart';

void main() {
  goldenPresetMatrix(
    'h_privacy_cover',
    (context) => const SizedBox(
      height: 160,
      child: Stack(
        children: [
          HText('Private details behind the cover', style: HTextStyle.titleLg),
          Positioned.fill(
            child: HPrivacyCover(
              visible: true,
              child: Center(child: HIcon(HIcons.lock, size: HIconSize.xl)),
            ),
          ),
        ],
      ),
    ),
  );
}
