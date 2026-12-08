import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/score_band.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/subjects_card.dart';

/// The Today layout rendered with placeholder figures under a skeleton, so
/// the first paint has the exact shape of the loaded screen.
class TodaySkeleton extends StatelessWidget {
  /// Creates the skeleton.
  const TodaySkeleton({super.key});

  static const _subject = AttendanceFigures(
    name: 'Subject name',
    percent: 90,
    delivered: 80,
    attended: 72,
  );

  static const _standing = Standing(
    requirement: 85,
    thresholds: [85, 75],
    overall: AttendanceFigures(percent: 90, delivered: 320, attended: 288),
    subjects: [_subject, _subject, _subject, _subject],
  );

  static const _home = StudentHome(
    date: '2026-01-01',
    student: StudentInfo(name: 'Student', program: 'Programme'),
    standing: _standing,
  );

  @override
  Widget build(BuildContext context) => const HSkeleton(
    enabled: true,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ScoreBand(home: _home),
        Padding(
          padding: EdgeInsets.all(HSpace.gutter),
          child: SubjectsCard(standing: _standing),
        ),
      ],
    ),
  );
}
