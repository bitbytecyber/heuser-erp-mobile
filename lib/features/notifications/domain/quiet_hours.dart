import 'package:heuser_erp_mobile/features/notifications/data/models/notification_prefs.dart';

/// A time of day (structurally the design system's `HTimeOfDay`).
typedef ClockTime = ({int hour, int minute});

/// Quiet hours a student gets when they first switch them on.
const ClockTime defaultQuietStart = (hour: 22, minute: 0);

/// See [defaultQuietStart].
const ClockTime defaultQuietEnd = (hour: 7, minute: 0);

/// `HH:MM[:SS]` → time, or `null` when missing or malformed.
ClockTime? parseClock(String? s) {
  if (s == null) return null;
  final parts = s.split(':');
  if (parts.length < 2) return null;
  final h = int.tryParse(parts[0]);
  final m = int.tryParse(parts[1]);
  if (h == null || m == null || h < 0 || h > 23 || m < 0 || m > 59) {
    return null;
  }
  return (hour: h, minute: m);
}

/// Time → `HH:MM:SS`, the backend's format.
String clockString(ClockTime t) =>
    '${t.hour.toString().padLeft(2, '0')}:'
    '${t.minute.toString().padLeft(2, '0')}:00';

/// [s] with quiet hours switched [on]; switching on fills in 22:00–07:00
/// where no time was saved yet.
NotificationSettings withQuietHours(
  NotificationSettings s, {
  required bool on,
}) => s.copyWith(
  quietHoursEnabled: on,
  quietHoursStart: on
      ? s.quietHoursStart ?? clockString(defaultQuietStart)
      : s.quietHoursStart,
  quietHoursEnd: on
      ? s.quietHoursEnd ?? clockString(defaultQuietEnd)
      : s.quietHoursEnd,
);
