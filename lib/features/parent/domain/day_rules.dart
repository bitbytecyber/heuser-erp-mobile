import 'package:heuser_erp_mobile/features/parent/data/models/ward_today.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';

/// Trips on the payload's own day (the Ward is "On college trip") and those
/// still to come, each in date order.
(List<CollegeTrip>, List<CollegeTrip>) splitTrips(WardToday today) {
  final sorted = [...today.trips]..sort((a, b) => a.date.compareTo(b.date));
  return (
    [
      for (final t in sorted)
        if (t.date == today.date) t,
    ],
    [
      for (final t in sorted)
        if (t.date.compareTo(today.date) > 0) t,
    ],
  );
}

/// The last gate exit, device-local, or `null`.
DateTime? gateExit(GateTimes gate) =>
    gate.outAt == null ? null : DateTime.tryParse(gate.outAt!)?.toLocal();

/// "09:30" from the server's "09:30:00".
String hhmmOf(String time) => time.length >= 5 ? time.substring(0, 5) : time;
