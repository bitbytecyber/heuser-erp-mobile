import 'package:heuser_ds/heuser_ds.dart';

import '../helpers/golden.dart';

void main() {
  // The closed state: the wrapped card renders unchanged (the peek is
  // covered by the widget test).
  goldenPresetMatrix(
    'h_context_menu',
    (context) => HContextMenu(
      actions: [HMenuAction(label: 'Open', onPressed: () {})],
      child: HCard(
        onTap: () {},
        child: const HText('Long-press me', style: HTextStyle.titleMd),
      ),
    ),
  );
}
