import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/approval_item.dart';
import 'package:heuser_erp_mobile/features/staff_portal/presentation/find/profile_sections.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_brief.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// A student as office staff see them, read only: who they are and how to
/// reach them, their guardians, their attendance standing, discipline and
/// fees, each only as far as the person may see (a part the server does not
/// show them is left out, not shown empty). Reads `ReadCubit<StudentBrief>`;
/// [found] is the search's copy, drawn while loading.
class StudentProfilePage extends StatelessWidget {
  /// Creates the page.
  const StudentProfilePage({this.found, super.key});

  /// The search row.
  final FoundStudent? found;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).staffPortal.student;
    return ReadPage<StudentBrief>(
      title: t.title,
      failedTitle: t.loadFailed,
      placeholder: StudentBrief(
        id: found?.id ?? 0,
        fullName: found?.fullName ?? 'Student name',
        stdId: found?.stdId ?? '2026000000',
        status: found?.status ?? 'Active',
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
                      s.status.isEmpty
                          ? s.stdId
                          : t.idLine(id: s.stdId, status: s.status),
                      style: HTextStyle.bodySm,
                      tone: HTextTone.secondary,
                      tabular: true,
                    ),
                    if (s.campusName.isNotEmpty)
                      HText(
                        s.campusName,
                        style: HTextStyle.bodySm,
                        tone: HTextTone.secondary,
                      ),
                    if (s.frozen || s.flagged) ...[
                      HSpace.gap2,
                      Wrap(
                        spacing: HSpace.x2,
                        runSpacing: HSpace.x2,
                        children: [
                          if (s.frozen)
                            HStatusPill(
                              Translations.of(context).counselling.frozenPill,
                              tone: HTone.danger,
                            ),
                          if (s.flagged)
                            HStatusPill(
                              Translations.of(context).counselling.flaggedPill,
                              tone: HTone.warning,
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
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
        ContactSection(student: s),
        HSpace.gap4,
        GuardiansSection(guardians: s.guardians),
        if (s.attendance case final standing?) ...[
          HSpace.gap4,
          StandingSection(standing: standing, firstName: s.fullName),
        ],
        if (s.discipline case final d?) ...[
          HSpace.gap4,
          DisciplineSection(discipline: d),
        ],
        if (s.fees case final f?) ...[HSpace.gap4, FeesSection(fees: f)],
      ],
    );
  }
}
