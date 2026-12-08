import 'package:heuser_ds/heuser_ds.dart';

import '../helpers/golden.dart';

void main() {
  goldenPresetMatrix(
    'h_action_sheet',
    (context) => const HActionSheet<int>(
      title: 'Withdraw this application?',
      message: 'Admissions will be told. You cannot undo this.',
      cancelLabel: 'Cancel',
      actions: [
        HSheetAction(label: 'Take a photo', value: 0, icon: HIcons.camera),
        HSheetAction(label: 'Choose a file', value: 1, icon: HIcons.file),
        HSheetAction(
          label: 'Withdraw',
          value: 2,
          icon: HIcons.delete,
          destructive: true,
        ),
      ],
    ),
  );
}
