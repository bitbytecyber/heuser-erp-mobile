import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/student_lookup.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/students/student_search_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// Find a student the teacher teaches: a search field, then up to twenty
/// matches (name, student ID, programme). Reads [StudentSearchBloc].
class StudentsPage extends StatelessWidget {
  /// Creates the page.
  const StudentsPage({required this.onOpen, super.key});

  /// Opens a student.
  final void Function(StudentHit s) onOpen;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.teacher.students;
    final bloc = context.read<StudentSearchBloc>();
    return BlocBuilder<StudentSearchBloc, StudentSearchState>(
      builder: (context, s) => HLargeTitleScaffold(
        title: t.title,
        children: [
          HTextField(
            hint: t.searchHint,
            leadingIcon: HIcons.search,
            textInputAction: TextInputAction.search,
            autocorrect: false,
            onChanged: (q) => bloc.add(StudentSearchEvent.queryChanged(q)),
          ),
          HSpace.gap4,
          switch (s) {
            StudentSearchLoading() => HSkeleton(
              enabled: true,
              child: SectionCard(
                title: t.intro,
                rows: [
                  for (var i = 0; i < 4; i++)
                    const _Row(
                      hit: StudentHit(
                        student: 0,
                        fullName: 'Student name',
                        stdId: '2026000000',
                        program: 'AS',
                      ),
                    ),
                ],
              ),
            ),
            StudentSearchFailed(:final failure) => HCard(
              elevation: HCardElevation.flat,
              child: HEmptyState(
                compact: true,
                icon: HIcons.warning,
                tone: HTone.warning,
                title: t.failed,
                message: failureMessage(failure, tr),
                actionLabel: tr.common.retry,
                onAction: () =>
                    bloc.add(StudentSearchEvent.queryChanged(s.query)),
              ),
            ),
            StudentSearchResults(:final hits) => SectionCard(
              title: t.intro,
              empty: t.none,
              rows: [
                for (final h in hits) _Row(hit: h, onTap: () => onOpen(h)),
              ],
            ),
          },
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.hit, this.onTap});
  final StudentHit hit;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => HPressable(
    onPressed: onTap,
    pressedScale: 1,
    builder: (context, _) => Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Row(
        children: [
          HAvatar(name: hit.fullName),
          HSpace.hgap3,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HText(hit.fullName, style: HTextStyle.titleSm),
                HText(
                  [
                    hit.stdId,
                    if (hit.program.isNotEmpty) hit.program,
                  ].join(' · '),
                  style: HTextStyle.bodySm,
                  tone: HTextTone.secondary,
                  tabular: true,
                ),
              ],
            ),
          ),
          const HIcon(HIcons.chevronRight, tone: HTextTone.tertiary),
        ],
      ),
    ),
  );
}
