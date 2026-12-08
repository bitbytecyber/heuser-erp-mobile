import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';

import '../helpers/golden.dart';

Widget _fields(BuildContext context) => Column(
  crossAxisAlignment: CrossAxisAlignment.stretch,
  children: [
    HTimePicker(value: null, onChanged: (_) {}, label: 'From'),
    HSpace.gap3,
    HTimePicker(
      value: (hour: 22, minute: 0),
      onChanged: (_) {},
      label: 'Until',
    ),
    HSpace.gap3,
    const HTimePicker(
      value: (hour: 7, minute: 30),
      onChanged: null,
      label: 'Disabled',
    ),
  ],
);

void main() {
  goldenPresetMatrix('h_time_picker', _fields);
  goldenPresetMatrix('h_time_picker', _fields, textScale: 1.3);
  goldenPresetMatrix('h_time_picker', _fields, textScale: 2);
}
