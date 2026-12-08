import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/notifications/data/models/notification_prefs.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/quiet_hours.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// "When": quiet hours (a switch, then From / Until wheels) and the
/// summary choice (off, daily, weekly).
class DeliveryCard extends StatelessWidget {
  /// Creates the card.
  const DeliveryCard({
    required this.settings,
    required this.onChanged,
    super.key,
  });

  /// The saved (or optimistic) settings.
  final NotificationSettings settings;

  /// A new full settings object to save.
  final ValueChanged<NotificationSettings> onChanged;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).notifications.prefs;
    final done = Translations.of(context).common.done;
    final s = settings;
    final start = parseClock(s.quietHoursStart);
    final end = parseClock(s.quietHoursEnd);
    final stacked = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    Widget wrap(Widget w) => stacked ? w : Expanded(child: w);
    return SectionCard(
      title: t.whenTitle,
      rows: [
        Padding(
          padding: const EdgeInsets.all(HSpace.x3),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HSwitch(
                label: t.quietHours,
                description: t.quietHoursBody,
                value: s.quietHoursEnabled,
                onChanged: (v) => onChanged(withQuietHours(s, on: v)),
              ),
              if (s.quietHoursEnabled) ...[
                HSpace.gap3,
                // Side by side, unless large text would clip the times.
                Flex(
                  direction: stacked ? Axis.vertical : Axis.horizontal,
                  crossAxisAlignment: stacked
                      ? CrossAxisAlignment.stretch
                      : CrossAxisAlignment.start,
                  children: [
                    wrap(
                      HTimePicker(
                        label: t.from,
                        doneLabel: done,
                        value: start,
                        onChanged: (v) => onChanged(
                          s.copyWith(quietHoursStart: clockString(v)),
                        ),
                      ),
                    ),
                    if (stacked) HSpace.gap3 else HSpace.hgap3,
                    wrap(
                      HTimePicker(
                        label: t.until,
                        doneLabel: done,
                        value: end,
                        onChanged: (v) => onChanged(
                          s.copyWith(quietHoursEnd: clockString(v)),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(HSpace.x3),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HText(t.summary, style: HTextStyle.titleSm),
              HSpace.gap1,
              HText(
                t.summaryBody,
                style: HTextStyle.bodySm,
                tone: HTextTone.secondary,
              ),
              HSpace.gap3,
              HSegmented<String>(
                segments: [
                  HSegment(value: 'off', label: t.summaryOff),
                  HSegment(value: 'daily', label: t.summaryDaily),
                  HSegment(value: 'weekly', label: t.summaryWeekly),
                ],
                value: s.digestMode,
                onChanged: (v) {
                  if (v != s.digestMode) onChanged(s.copyWith(digestMode: v));
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
