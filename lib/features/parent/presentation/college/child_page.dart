import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_overview.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/ward/ward_notices.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/widgets/ward_read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// About the Ward (`overview/`): a header card (initials, name, student ID,
/// programme · year · campus) and this year's subjects with each teaching
/// group. Reads `ReadCubit<WardOverview>`.
class ChildPage extends StatelessWidget {
  /// Creates the page.
  const ChildPage({required this.ward, super.key});

  /// The Ward.
  final Ward ward;

  static const _placeholder = WardOverview(
    student: WardIdentity(id: 0, name: 'Student name', stdId: '0000000000'),
    program: 'Programme',
    year: '2026-27',
    campus: 'Campus',
    subjects: [
      WardSubject(course: 0, name: 'Subject', section: 'Teaching group'),
      WardSubject(course: 1, name: 'Subject', section: 'Teaching group'),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final c = Translations.of(context).parent.college;
    return WardReadPage<WardOverview>(
      title: c.childTitle(name: ward.firstName),
      failedTitle: c.childFailed(name: ward.firstName),
      placeholder: _placeholder,
      builder: (context, o) => [
        if (!ward.canAct) ...[ReadOnlyNotice(ward), HSpace.gap4],
        HCard(
          elevation: HCardElevation.flat,
          child: Row(
            children: [
              HAvatar(name: o.student.name, size: HAvatarSize.lg),
              HSpace.hgap4,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HText(o.student.name, style: HTextStyle.titleLg),
                    HText(
                      '${c.studentId} ${o.student.stdId}',
                      style: HTextStyle.bodySm,
                      tone: HTextTone.secondary,
                      tabular: true,
                    ),
                    HText(
                      [
                        ?o.program,
                        ?o.year,
                        if (o.campus.isNotEmpty) o.campus,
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
        HSpace.gap4,
        SectionCard(
          title: c.subjects,
          rows: [
            for (final s in o.subjects)
              Padding(
                padding: const EdgeInsets.all(HSpace.x3),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HText(s.name, style: HTextStyle.titleSm),
                    if (s.section case final group?)
                      HText(
                        group,
                        style: HTextStyle.bodySm,
                        tone: HTextTone.secondary,
                      ),
                  ],
                ),
              ),
          ],
        ),
      ],
    );
  }
}
