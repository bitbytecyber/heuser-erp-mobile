import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/staff_complaint.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/widgets/capped_text.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// The pill tone of a complaint status.
HTone complaintTone(String status) => switch (status) {
  'open' => HTone.warning,
  'under_review' => HTone.info,
  'resolved' => HTone.success,
  _ => HTone.neutral,
};

/// Staff complaints at the campus (HR only): open and under review first,
/// then closed; "File a complaint" for whoever may manage them. Reads
/// `ReadCubit<ComplaintList>`.
class ComplaintsPage extends StatelessWidget {
  /// Creates the page.
  const ComplaintsPage({required this.onOpen, required this.onFile, super.key});

  /// Opens a complaint.
  final void Function(StaffComplaint c) onOpen;

  /// Opens "File a complaint".
  final VoidCallback onFile;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).staff.complaints;
    return ReadPage<ComplaintList>(
      title: t.title,
      failedTitle: t.loadFailed,
      placeholder: const ComplaintList(
        complaints: [
          StaffComplaint(
            id: 0,
            complainant: StaffPerson(id: 0, name: 'Staff name'),
            description: 'What happened',
          ),
        ],
      ),
      header: HText(
        t.scope,
        style: HTextStyle.bodySm,
        tone: HTextTone.secondary,
      ),
      builder: (context, list) {
        Widget row(StaffComplaint c) => WorkRow(
          title: c.subjects.map((s) => s.name).join(', '),
          line: [t.from(name: c.complainant.name), c.categoryLabel].join(' · '),
          detail: isoDateLabel(c.incidentOn ?? c.filedAt, 'd MMM y'),
          pill: (
            label: t.status[c.status] ?? c.statusLabel,
            tone: complaintTone(c.status),
          ),
          onTap: () => onOpen(c),
        );
        final open = [
          for (final c in list.complaints)
            if (c.isOpen) c,
        ];
        final closed = [
          for (final c in list.complaints)
            if (!c.isOpen) c,
        ];
        return [
          if (list.canManage) ...[
            CappedText(
              child: HButton.tonal(
                label: t.file,
                icon: HIcons.add,
                onPressed: onFile,
              ),
            ),
            HSpace.gap4,
          ],
          SectionCard(
            title: t.open,
            empty: t.noOpen,
            rows: [for (final c in open) row(c)],
          ),
          HSpace.gap4,
          SectionCard(
            title: t.closed,
            empty: t.noClosed,
            rows: [for (final c in closed) row(c)],
          ),
        ];
      },
    );
  }
}
