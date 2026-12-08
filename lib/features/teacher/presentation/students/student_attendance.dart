import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/standing_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/subjects_card.dart';

/// A taught student's A-Level attendance in the teacher's view: the overall
/// figure and requirement on a flat card, then the shared "By subject" card
/// written about the student by first name (as a Guardian reads it).
class StudentAttendance extends StatelessWidget {
  /// Creates the section.
  const StudentAttendance({
    required this.standing,
    required this.firstName,
    super.key,
  });

  /// The standing (`academic-ops/students/{id}/attendance/standing/`).
  final AttendanceStanding standing;

  /// The student's first name, for the recovery line.
  final String firstName;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.students;
    final o = standing.overall;
    final percent = o.percent;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HCard(
          elevation: HCardElevation.flat,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HText(t.attendance, style: HTextStyle.titleMd),
              HSpace.gap1,
              HText(
                percent == null
                    ? t.overallNotYet(n: o.delivered, attended: '${o.attended}')
                    : t.overallLine(
                        percent: percentLabel(percent),
                        n: o.delivered,
                        attended: '${o.attended}',
                      ),
                tabular: true,
              ),
              HText(
                t.required(requirement: '${standing.requirement}'),
                style: HTextStyle.bodySm,
                tone: HTextTone.secondary,
              ),
            ],
          ),
        ),
        if (standing.subjects.isNotEmpty) ...[
          HSpace.gap4,
          SubjectsCard(standing: standing.toStanding(), wardName: firstName),
        ],
      ],
    );
  }
}
