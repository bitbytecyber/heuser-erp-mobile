import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/ptm_request.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/meetings/meeting_labels.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/widgets/capped_text.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// Parent meetings: requests addressed to the teacher (from guardians or
/// their own invitations), those waiting for an answer first. "Invite
/// parents" is the page's action. Reads `ReadCubit<PtmPage>`.
class MeetingsListPage extends StatelessWidget {
  /// Creates the page.
  const MeetingsListPage({required this.onOpen, this.onInvite, super.key});

  /// Opens a request.
  final void Function(PtmRequest r) onOpen;

  /// Opens the invitation form (`null` without `ptmrequest.add`).
  final VoidCallback? onInvite;

  static const _placeholder = PtmPage(
    results: [
      PtmRequest(
        id: '0',
        student: 0,
        studentName: 'Student name',
        subject: 'A subject',
      ),
      PtmRequest(
        id: '1',
        student: 1,
        studentName: 'Student name',
        subject: 'A subject',
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.meetings;
    return ReadPage<PtmPage>(
      title: t.title,
      failedTitle: t.loadFailed,
      placeholder: _placeholder,
      header: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HText(t.scope, style: HTextStyle.bodySm, tone: HTextTone.secondary),
          if (onInvite != null) ...[
            HSpace.gap3,
            CappedText(
              child: HButton.tonal(
                label: t.invite,
                icon: HIcons.add,
                onPressed: onInvite,
              ),
            ),
          ],
        ],
      ),
      builder: (context, page) {
        Widget row(PtmRequest r) => WorkRow(
          title: r.subject.isEmpty ? r.studentName : r.subject,
          line: '${r.studentName} · ${actionLabel(context, r.action)}',
          detail: [
            t.from(name: r.requesterName),
            if (r.ptmTime != null) t.proposed(when: meetingWhen(r.ptmTime)),
          ].join(' · '),
          pill: meetingPill(context, r.status),
          onTap: () => onOpen(r),
        );
        final waiting = [
          for (final r in page.results)
            if (r.status == 'pending') r,
        ];
        final rest = [
          for (final r in page.results)
            if (r.status != 'pending') r,
        ];
        return [
          if (page.results.isEmpty)
            HCard(
              elevation: HCardElevation.flat,
              child: HEmptyState(
                compact: true,
                icon: HIcons.family,
                title: t.empty,
              ),
            ),
          if (waiting.isNotEmpty) ...[
            SectionCard(
              title: t.pending,
              rows: [for (final r in waiting) row(r)],
            ),
            HSpace.gap4,
          ],
          if (rest.isNotEmpty)
            SectionCard(
              title: t.responded,
              rows: [for (final r in rest) row(r)],
            ),
        ];
      },
    );
  }
}
