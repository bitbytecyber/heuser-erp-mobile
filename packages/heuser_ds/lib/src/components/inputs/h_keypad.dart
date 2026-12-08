import 'package:flutter/widgets.dart';
import 'package:heuser_ds/src/components/buttons/h_pressable.dart';
import 'package:heuser_ds/src/foundation/h_haptics.dart';
import 'package:heuser_ds/src/foundation/h_icon.dart';
import 'package:heuser_ds/src/foundation/h_icons.dart';
import 'package:heuser_ds/src/foundation/h_text.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';
import 'package:heuser_ds/src/tokens/h_radius.dart';
import 'package:heuser_ds/src/tokens/h_spacing.dart';

/// The backspace key's value in [HKeypad.onKey].
const kKeypadDelete = 'del';

/// A numeric pad for entering figures one-handed (marks on a sheet): three
/// columns of large keys, `1`–`9`, then the decimal point (or a gap), `0`
/// and backspace. Each press gives a selection tick and calls [onKey] with
/// `'0'`–`'9'`, `'.'` or [kKeypadDelete]; the caller decides whether the
/// key is accepted. Keys grow with the text scale; nothing is hidden.
class HKeypad extends StatelessWidget {
  /// Creates the pad.
  const HKeypad({
    required this.onKey,
    this.decimal = true,
    this.enabled = true,
    this.deleteLabel = 'Delete',
    this.pointLabel = 'Point',
    super.key,
  });

  /// A key was pressed.
  final ValueChanged<String> onKey;

  /// Offer the decimal point.
  final bool decimal;

  /// Whether the keys respond.
  final bool enabled;

  /// Accessible label of backspace.
  final String deleteLabel;

  /// Accessible label of the decimal point.
  final String pointLabel;

  static const List<List<String>> _rows = [
    ['1', '2', '3'],
    ['4', '5', '6'],
    ['7', '8', '9'],
    ['.', '0', kKeypadDelete],
  ];

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (final (i, row) in _rows.indexed) ...[
        if (i > 0) HSpace.gap2,
        Row(
          children: [
            for (final (j, k) in row.indexed) ...[
              if (j > 0) HSpace.hgap2,
              Expanded(
                child: k == '.' && !decimal
                    ? const SizedBox.shrink()
                    : _Key(
                        value: k,
                        enabled: enabled,
                        label: switch (k) {
                          kKeypadDelete => deleteLabel,
                          '.' => pointLabel,
                          _ => k,
                        },
                        onKey: onKey,
                      ),
              ),
            ],
          ],
        ),
      ],
    ],
  );
}

class _Key extends StatelessWidget {
  const _Key({
    required this.value,
    required this.enabled,
    required this.label,
    required this.onKey,
  });

  final String value;
  final bool enabled;
  final String label;
  final ValueChanged<String> onKey;

  @override
  Widget build(BuildContext context) {
    final c = context.h.colors;
    return HPressable(
      enabled: enabled,
      pressedScale: 0.94,
      semanticsLabel: label,
      excludeChildSemantics: true,
      onPressed: () {
        HHaptics.selection().ignore();
        onKey(value);
      },
      builder: (context, state) => Container(
        // 52 at 1.0; grows with the text.
        constraints: const BoxConstraints(minHeight: 52),
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(vertical: HSpace.x2),
        decoration: BoxDecoration(
          color: !enabled
              ? c.surfaceAlt
              : state.pressed
              ? c.brandSoft
              : c.surfaceRaised,
          borderRadius: HRadius.mdAll,
          border: Border.all(color: c.outline),
        ),
        child: value == kKeypadDelete
            ? HIcon(
                HIcons.backspace,
                color: enabled ? c.textPrimary : c.textTertiary,
              )
            : HText(
                value,
                style: HTextStyle.headlineMd,
                tabular: true,
                color: enabled ? c.textPrimary : c.textTertiary,
              ),
      ),
    );
  }
}
