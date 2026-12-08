import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';

import '../helpers/golden.dart';

void main() {
  goldenPresetMatrix(
    'h_large_title_scaffold',
    (context) => SizedBox(
      height: 420,
      child: HLargeTitleScaffold(
        title: 'Profile',
        showBack: false,
        grouped: true,
        padding: EdgeInsets.zero,
        actions: [
          HIconButton(
            icon: HIcons.add,
            semanticsLabel: 'Add',
            onPressed: () {},
          ),
        ],
        children: [
          HListSection(
            header: 'Account',
            children: [
              HListTile(
                icon: HIcons.palette,
                title: 'Appearance',
                additionalInfo: 'System',
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
