import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';

import '../helpers/golden.dart';

void main() {
  goldenPresetMatrix(
    'h_list_section',
    (context) => ColoredBox(
      color: context.h.colors.surfaceAlt,
      child: Column(
        children: [
          HListSection(
            header: 'Account',
            footer: 'Changes apply on this device only.',
            children: [
              HListTile(
                icon: HIcons.palette,
                title: 'Appearance',
                additionalInfo: 'Heuser Classic',
                onTap: () {},
              ),
              HListTile(
                icon: HIcons.lock,
                tone: HTone.neutral,
                title: 'Change password',
                onTap: () {},
              ),
              HListRow(
                child: HSwitch(
                  label: 'App lock',
                  value: true,
                  onChanged: (_) {},
                ),
              ),
            ],
          ),
          HListSection(
            hasLeading: false,
            children: [
              HListTile(
                title: 'Sign out',
                destructive: true,
                showChevron: false,
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
