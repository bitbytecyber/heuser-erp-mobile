import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/change_request.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/changes/change_labels.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/widgets/capped_text.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// Subject changes: the requests the teacher raised, newest first, with
/// where each one is. "Ask for a change" is the page's action. Reads
/// `ReadCubit<ChangeList>`.
class ChangesListPage extends StatelessWidget {
  /// Creates the page.
  const ChangesListPage({required this.onOpen, required this.onNew, super.key});

  /// Opens a request.
  final void Function(ChangeRequest r) onOpen;

  /// Opens the form.
  final VoidCallback onNew;

  static const _placeholder = ChangeList(
    requests: [
      ChangeRequest(
        id: 0,
        student: 0,
        studentName: 'Student name',
        what: 'drop Subject',
        stageLabel: 'With Counselling',
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.changes;
    return ReadPage<ChangeList>(
      title: t.title,
      failedTitle: t.loadFailed,
      placeholder: _placeholder,
      header: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HText(t.scope, style: HTextStyle.bodySm, tone: HTextTone.secondary),
          HSpace.gap3,
          CappedText(
            child: HButton.tonal(
              label: t.newRequest,
              icon: HIcons.add,
              onPressed: onNew,
            ),
          ),
        ],
      ),
      builder: (context, list) {
        final rows = [
          ...list.requests,
        ]..sort((a, b) => (b.submittedAt ?? '').compareTo(a.submittedAt ?? ''));
        return [
          SectionCard(
            title: t.yours,
            empty: t.empty,
            rows: [
              for (final r in rows)
                WorkRow(
                  title: r.studentName,
                  line: r.what,
                  detail: [
                    if (r.submittedAt != null)
                      t.raisedOn(date: isoDateLabel(r.submittedAt, 'd MMM')),
                    if (r.late) t.late,
                  ].join(' · '),
                  pill: changePill(r),
                  onTap: () => onOpen(r),
                ),
            ],
          ),
        ];
      },
    );
  }
}
