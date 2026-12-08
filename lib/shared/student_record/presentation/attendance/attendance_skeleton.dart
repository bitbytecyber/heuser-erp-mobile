import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/standing_band.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/subject_list.dart';

/// The Attendance page drawn with placeholder figures under a skeleton, so
/// the first paint without a cache has the loaded page's shape: the band
/// with its strip, then the subject rows.
class AttendanceSkeleton extends StatelessWidget {
  /// Creates the skeleton.
  const AttendanceSkeleton({super.key});

  static const _subject = AttendanceFigures(
    course: 0,
    name: 'Subject name',
    percent: 90,
    delivered: 80,
    attended: 72,
    canMiss: 4,
  );

  static const _standing = Standing(
    requirement: 85,
    thresholds: [85, 75],
    overall: AttendanceFigures(percent: 90, delivered: 320, attended: 288),
    subjects: [_subject, _subject, _subject, _subject],
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student;
    return HSkeleton(
      enabled: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          StandingBand(
            caption: t.overall,
            backLabel: t.attendance.back,
            figures: _standing.overall,
            marks: const [75, 85],
            lines: [
              t.attendance.required(requirement: '85'),
              t.attendance.canMiss(n: 8, threshold: '90'),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              HSpace.gutter,
              HSpace.x4,
              HSpace.gutter,
              0,
            ),
            child: SubjectList(standing: _standing, onOpen: (_) {}),
          ),
        ],
      ),
    );
  }
}
