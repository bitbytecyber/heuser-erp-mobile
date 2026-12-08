import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselled_student.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/student_filter.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/students/student_query_cubit.dart';
import 'package:heuser_erp_mobile/features/counselling/presentation/students/student_row.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/widgets/tally_strip.dart';

/// Counselling: the counsellor's students this year (the Head of
/// Counselling's: everyone allocated), with a tally of what needs them,
/// search by name or student ID, quick filters, and the way to their
/// sessions, freezes, recommendations and notes shared with them. Reads
/// `ReadCubit<MyStudents>` and [StudentQueryCubit].
class MyStudentsPage extends StatelessWidget {
  /// Creates the page.
  const MyStudentsPage({
    required this.onOpen,
    required this.onSessions,
    required this.onFreezes,
    required this.onRecommendations,
    required this.onShared,
    super.key,
  });

  /// Opens a student.
  final void Function(CounselledStudent s) onOpen;

  /// Opens my sessions.
  final VoidCallback onSessions;

  /// Opens the freezes.
  final VoidCallback onFreezes;

  /// Opens the recommendations.
  final VoidCallback onRecommendations;

  /// Opens notes shared with me.
  final VoidCallback onShared;

  static const _placeholder = MyStudents(
    students: [
      CounselledStudent(student: 0, name: 'Student name', stdId: '2026000000'),
      CounselledStudent(student: 1, name: 'Student name', stdId: '2026000000'),
      CounselledStudent(student: 2, name: 'Student name', stdId: '2026000000'),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.counselling;
    return ReadPage<MyStudents>(
      title: t.title,
      failedTitle: t.loadFailed,
      placeholder: _placeholder,
      builder: (context, page) {
        final counts = filterCounts(page.students);
        return [
          TallyStrip(
            items: [
              (
                figure: '${page.students.length}',
                label: t.tallyStudents(n: page.students.length),
              ),
              (
                figure: '${counts[StudentFilter.attention]}',
                label: t.tallyAttention,
              ),
              (
                figure: '${counts[StudentFilter.frozen]}',
                label: t.tallyFrozen(n: counts[StudentFilter.frozen] ?? 0),
              ),
            ],
          ),
          HSpace.gap4,
          HCard(
            elevation: HCardElevation.flat,
            padding: EdgeInsets.zero,
            clip: true,
            child: Column(
              children: [
                HListTile(
                  icon: HIcons.calendar,
                  title: t.sessionsRow,
                  onTap: onSessions,
                ),
                const HDivider(indent: HSpace.x12),
                HListTile(
                  icon: HIcons.lock,
                  tone: HTone.danger,
                  title: t.freezesRow,
                  onTap: onFreezes,
                ),
                const HDivider(indent: HSpace.x12),
                HListTile(
                  icon: HIcons.conduct,
                  tone: HTone.warning,
                  title: t.recommendationsRow,
                  onTap: onRecommendations,
                ),
                const HDivider(indent: HSpace.x12),
                HListTile(
                  icon: HIcons.share,
                  tone: HTone.info,
                  title: t.sharedRow,
                  onTap: onShared,
                ),
              ],
            ),
          ),
          HSpace.gap4,
          HTextField(
            label: t.searchLabel,
            hint: t.searchHint,
            leadingIcon: HIcons.search,
            textInputAction: TextInputAction.search,
            onChanged: context.read<StudentQueryCubit>().search,
          ),
          HSpace.gap3,
          BlocBuilder<StudentQueryCubit, StudentQuery>(
            builder: (context, q) {
              final shown = filterStudents(page.students, q.filter, q.text);
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    spacing: HSpace.x2,
                    runSpacing: HSpace.x2,
                    children: [
                      for (final f in StudentFilter.values)
                        HChip(
                          t.chip(
                            label: t.filter[f.name] ?? f.name,
                            n: counts[f] ?? 0,
                          ),
                          selected: q.filter == f,
                          onTap: () =>
                              context.read<StudentQueryCubit>().pick(f),
                        ),
                    ],
                  ),
                  HSpace.gap3,
                  SectionCard(
                    title: t.shown(n: shown.length),
                    empty: page.students.isEmpty ? t.empty : t.noMatch,
                    rows: [
                      for (final s in shown)
                        StudentRow(student: s, onTap: () => onOpen(s)),
                    ],
                  ),
                ],
              );
            },
          ),
        ];
      },
    );
  }
}
