import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/domain/discipline_rules.dart';

/// The web's words for a record's category (`CATEGORY_LABELS`).
String categoryLabel(String category, Translations tr) {
  final t = tr.student.discipline;
  return switch (category) {
    'behavior' => t.catBehavior,
    'academic_dishonesty' => t.catDishonesty,
    'bullying' => t.catBullying,
    'property_damage' => t.catProperty,
    'attendance' => t.catAttendance,
    'dress_code' => t.catDressCode,
    _ => t.catOther,
  };
}

/// Severity label and tone: minor and moderate stay quiet, major and severe
/// read as danger (warning is kept for attendance ladder steps).
(String, HTone) severityLook(String severity, Translations tr) {
  final t = tr.student.discipline;
  return switch (severityRank(severity)) {
    3 => (t.sevSevere, HTone.danger),
    2 => (t.sevMajor, HTone.danger),
    1 => (t.sevModerate, HTone.neutral),
    _ => (t.sevMinor, HTone.neutral),
  };
}

/// Open (info) or resolved (success).
(String, HTone) statusLook(Translations tr, {required bool open}) => open
    ? (tr.student.discipline.open, HTone.info)
    : (tr.student.discipline.resolved, HTone.success);
