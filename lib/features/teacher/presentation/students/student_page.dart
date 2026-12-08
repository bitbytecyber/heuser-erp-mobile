import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/student_lookup.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/students/student_attendance.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_brief.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// A student in the teacher's view: who they are, their attendance (when
/// the standing could be read), what is on their record and their guardians
/// with how to reach them. Reads
/// `ReadCubit<StudentBrief>`; [hit] is the search's copy, drawn while
/// loading.
class StudentPage extends StatelessWidget {
  /// Creates the page.
  const StudentPage({this.hit, super.key});

  /// The search row.
  final StudentHit? hit;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.students;
    return ReadPage<StudentBrief>(
      title: t.profileTitle,
      failedTitle: t.profileFailed,
      placeholder: StudentBrief(
        id: hit?.student ?? 0,
        fullName: hit?.fullName ?? 'Student name',
        stdId: hit?.stdId ?? '2026000000',
        guardians: const [
          GuardianBrief(name: 'Guardian name', relation: 'Father'),
        ],
      ),
      builder: (context, s) => [
        HCard(
          elevation: HCardElevation.flat,
          child: Row(
            children: [
              HAvatar(name: s.fullName, size: HAvatarSize.lg),
              HSpace.hgap4,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HText(s.fullName, style: HTextStyle.headlineSm),
                    HText(
                      t.studentId(id: s.stdId),
                      style: HTextStyle.bodySm,
                      tone: HTextTone.secondary,
                      tabular: true,
                    ),
                    HText(
                      [
                        if ((hit?.program ?? '').isNotEmpty) hit!.program,
                        if (s.status.isNotEmpty) s.status,
                        if (s.campusName.isNotEmpty) s.campusName,
                      ].join(' · '),
                      style: HTextStyle.bodySm,
                      tone: HTextTone.secondary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (s.attendance case final standing?) ...[
          HSpace.gap4,
          StudentAttendance(
            standing: standing,
            firstName: s.fullName.split(' ').first,
          ),
        ],
        if (s.alerts.isNotEmpty) ...[
          HSpace.gap4,
          SectionCard(
            title: t.alerts,
            rows: [
              for (final a in s.alerts)
                Padding(
                  padding: const EdgeInsets.all(HSpace.x3),
                  child: HText(a),
                ),
            ],
          ),
        ],
        HSpace.gap4,
        SectionCard(
          title: t.guardians,
          empty: t.noGuardians,
          rows: [
            for (final g in s.guardians)
              Padding(
                padding: const EdgeInsets.all(HSpace.x3),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HText(g.name, style: HTextStyle.titleSm),
                    HText(
                      [
                        if (g.relation.isNotEmpty) g.relation,
                        if (g.primary) t.primary,
                      ].join(' · '),
                      style: HTextStyle.bodySm,
                      tone: HTextTone.secondary,
                    ),
                    for (final c in g.contacts)
                      HText(c, style: HTextStyle.bodySm, tone: HTextTone.brand),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}
