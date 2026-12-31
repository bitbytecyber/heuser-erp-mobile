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

/// A time of day, minutes past midnight.
typedef HTimeOfDay = ({int hour, int minute});

/// Time field. Opens a sheet with the iOS time wheel (`CupertinoDatePicker`
/// in time mode, brand selection band) and a Done button; shows the value in
/// the device's 12/24-hour habit (`10:00 PM` or `22:00`).
class HTimePicker extends StatelessWidget {
  /// Creates a time field.
  const HTimePicker({
    required this.value,
    required this.onChanged,
    this.label,
    this.hint = 'Select a time',
    this.helper,
    this.error,
    this.enabled = true,
    this.minuteInterval = 5,
    this.doneLabel = 'Done',
    super.key,
  });

  /// Selected time.
  final HTimeOfDay? value;

  /// Change handler.
  final ValueChanged<HTimeOfDay>? onChanged;

  /// Label.
  final String? label;

  /// Placeholder.
  final String hint;

  /// Helper.
  final String? helper;

  /// Error.
  final String? error;

  /// Enabled.
  final bool enabled;

  /// Wheel step in minutes (a divisor of 60).
  final int minuteInterval;

  /// Label of the sheet's confirm button.
  final String doneLabel;

  DateTime _at(HTimeOfDay t) {
    final m = t.minute - t.minute % minuteInterval;
    return DateTime(2000, 1, 1, t.hour, m);
  }

  Future<void> _open(BuildContext context) async {
    // Or the keyboard of the field typed in last comes back on close.
    FocusManager.instance.primaryFocus?.unfocus();
    final use24 = MediaQuery.alwaysUse24HourFormatOf(context);
    var chosen = _at(value ?? (hour: 9, minute: 0));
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
                  mode: CupertinoDatePickerMode.time,
                  use24hFormat: use24,
                  minuteInterval: minuteInterval,
                  initialDateTime: chosen,
                  backgroundColor: c.surfaceRaised,
                  selectionOverlayBuilder:
                      (
                        context, {
                        required columnCount,
                        required selectedIndex,
                      }) {
                        const r = Radius.circular(10);
                        return DecoratedBox(
                          decoration: BoxDecoration(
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
    if (picked != null) {
      onChanged?.call((hour: picked.hour, minute: picked.minute));
    }
  }

  /// [t] as the field shows it.
  static String format(HTimeOfDay t, {required bool use24}) =>
      DateFormat(use24 ? 'HH:mm' : 'h:mm a')
          .format(DateTime(2000, 1, 1, t.hour, t.minute));

  @override
  Widget build(BuildContext context) {
    final active = enabled && onChanged != null;
    final use24 = MediaQuery.alwaysUse24HourFormatOf(context);
    final text = value == null ? hint : format(value!, use24: use24);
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
        leading: HIcon(
          HIcons.clock,
          tone: state.focused ? HTextTone.brand : HTextTone.tertiary,
        ),
        child: HText(
          text,
          style: HTextStyle.bodyLg,
          tone: value == null || !active
              ? HTextTone.tertiary
              : HTextTone.primary,
          maxLines: 1,
          tabular: true,
        ),
      ),
    );
  }
}
