import 'package:flutter/widgets.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';
import 'package:heuser_erp_mobile/features/student/domain/peer_rules.dart';

/// "Thursdays, 14:00–15:00 · 3 Dec – 17 Dec" or "Friday 4 Dec, 09:00–10:00".
String peerScheduleText(BuildContext context, PeerClassRow row) {
  final t = Translations.of(context).student.peer;
  final s = classSchedule(row);
  return s.series && s.from != s.to
      ? t.weekly(day: s.day, time: s.time, from: s.from, to: s.to)
      : t.once(day: s.day, from: s.from, time: s.time);
}
