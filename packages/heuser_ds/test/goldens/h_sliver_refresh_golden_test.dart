import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';

import '../helpers/golden.dart';

void main() {
  // At rest the control takes no space; the list sits right under it.
  goldenPresetMatrix(
    'h_sliver_refresh',
    (context) => SizedBox(
      height: 120,
      child: CustomScrollView(
        slivers: [
          HSliverRefresh(onRefresh: () async {}),
          const SliverToBoxAdapter(child: HText('Pull to refresh')),
        ],
      ),
    ),
  );
}
