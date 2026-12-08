import 'package:heuser_erp_mobile/features/notifications/data/models/notification_prefs.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/parent_categories.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/student_categories.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/teacher_categories.dart';

/// Whose preferences the page shows: each portal sees the categories it is
/// sent, grouped its own way.
enum PrefAudience {
  /// A student.
  student,

  /// A Guardian (locked `parent.*` ones say "required by college policy").
  parent,

  /// A teacher.
  teacher,
}

/// [all]'s categories for [audience], grouped by section.
List<(PrefSection, List<NotificationCategory>)> sectionsFor(
  PrefAudience audience,
  List<NotificationCategory> all,
) => switch (audience) {
  PrefAudience.student => studentSections(all),
  PrefAudience.parent => parentSections(all),
  PrefAudience.teacher => teacherSections(all),
};
