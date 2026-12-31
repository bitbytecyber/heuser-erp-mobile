import 'package:flutter/cupertino.dart';
import 'package:heuser_ds/src/components/buttons/h_button.dart';
import 'package:heuser_ds/src/components/buttons/h_pressable.dart';
import 'package:heuser_ds/src/components/inputs/h_field_frame.dart';
import 'package:heuser_ds/src/components/surfaces/h_bottom_sheet.dart';
import 'package:heuser_ds/src/foundation/h_haptics.dart';
import 'package:heuser_ds/src/foundation/h_icon.dart';
import 'package:heuser_ds/src/foundation/h_icons.dart';
import 'package:heuser_ds/src/foundation/h_text.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';
import 'package:heuser_ds/src/tokens/h_spacing.dart';
import 'package:intl/intl.dart';

/// Date field. Opens a sheet with the iOS date wheel (`CupertinoDatePicker`
/// engine, brand selection band) and a Done button; shows the value as
/// `14 Mar 2010`.
class HDatePicker extends StatelessWidget {
  /// Creates a date field.
  const HDatePicker({
    required this.value,
    required this.onChanged,
    this.label,
    this.hint = 'Select a date',
    this.helper,
    this.error,
    this.firstDate,
    this.lastDate,
    this.initialDate,
    this.enabled = true,
    this.required = false,
    this.format = 'd MMM yyyy',
    this.doneLabel = 'Done',
    super.key,
  });

  /// Label of the sheet's confirm button.
  final String doneLabel;

  /// Selected date.
  final DateTime? value;

  /// Change handler.
  final ValueChanged<DateTime>? onChanged;

  /// Label.
  final String? label;

  /// Placeholder.
  final String hint;

  /// Helper.
  final String? helper;

  /// Error.
  final String? error;

  /// Earliest selectable (default 1900).
  final DateTime? firstDate;

  /// Latest selectable (default today + 10 years).
  final DateTime? lastDate;

  /// Initial date when nothing is selected (default: [lastDate] or today).
  final DateTime? initialDate;

  /// Enabled.
  final bool enabled;

  /// Required marker.
  final bool required;

  /// intl pattern.
  final String format;

  Future<void> _open(BuildContext context) async {
    // Or the keyboard of the field typed in last comes back on close.
    FocusManager.instance.primaryFocus?.unfocus();
    final now = DateTime.now();
    final first = firstDate ?? DateTime(1900);
    final last = lastDate ?? DateTime(now.year + 10, 12, 31);
    var initial = value ?? initialDate ?? now;
    if (initial.isAfter(last)) initial = last;
    if (initial.isBefore(first)) initial = first;
    var chosen = initial;
    final picked = await HBottomSheet.show<DateTime>(
      context,
      builder: (ctx) {
        final c = ctx.h.colors;
        return HBottomSheet(
          title: label,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 216,
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.date,
                  initialDateTime: initial,
                  minimumDate: first,
                  maximumDate: last,
                  backgroundColor: c.surfaceRaised,
                  // The selection band in the brand tint, rounded only at
                  // the outer ends (one band across all columns).
                  selectionOverlayBuilder:
                      (
                        context, {
                        required columnCount,
                        required selectedIndex,
                      }) {
                        const r = Radius.circular(10);
                        return DecoratedBox(
                          decoration: BoxDecoration(
                            // Drawn over the rows: a light tint keeps the
                            // selected value fully legible.
                            color: c.brand.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.horizontal(
                              left: selectedIndex == 0 ? r : Radius.zero,
                              right: selectedIndex == columnCount - 1
                                  ? r
                                  : Radius.zero,
                            ),
                          ),
                        );
                      },
                  onDateTimeChanged: (d) {
                    chosen = d;
                    HHaptics.selection().ignore();
                  },
                ),
              ),
              HSpace.gap4,
              HButton.filled(
                label: doneLabel,
                onPressed: () => Navigator.of(ctx).pop(chosen),
              ),
            ],
          ),
        );
      },
    );
    if (picked != null) onChanged?.call(picked);
  }

  @override
  Widget build(BuildContext context) {
    final active = enabled && onChanged != null;
    final text = value == null ? hint : DateFormat(format).format(value!);
    return HPressable(
      onPressed: active ? () => _open(context) : null,
      haptic: false,
      pressedScale: 1,
      isButton: false,
      semanticsLabel: label,
      builder: (context, state) => HFieldFrame(
        label: label,
        helper: helper,
        error: error,
        focused: state.focused,
        enabled: active,
        required: required,
        leading: HIcon(
          HIcons.calendar,
          tone: state.focused ? HTextTone.brand : HTextTone.tertiary,
        ),
        child: HText(
          text,
          style: HTextStyle.bodyLg,
          tone: value == null || !active
              ? HTextTone.tertiary
              : HTextTone.primary,
          maxLines: 1,
        ),
      ),
    );
  }
}
