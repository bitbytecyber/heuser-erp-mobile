import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/staff_complaint.dart';
import 'package:heuser_erp_mobile/features/staff_self/presentation/complaints/complaints_page.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';

/// One staff complaint: who made it and who it is about, the category,
/// what happened and when, where it stands and the outcome, and its
/// history. Moving it on (review, resolve, dismiss) stays on the web HR
/// portal. Reads `ReadCubit<StaffComplaint>`.
class ComplaintPage extends StatelessWidget {
  /// Creates the page; [summary] is the list's copy, drawn while loading.
  const ComplaintPage({required this.summary, super.key});

  /// The complaint as listed.
  final StaffComplaint summary;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).staff.complaints;
    return ReadPage<StaffComplaint>(
      title: t.detailTitle,
      failedTitle: t.loadFailed,
      placeholder: summary,
      builder: (context, c) => [
        HKeyValueGroup(
          title: c.categoryLabel,
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: HStatusPill(
                t.status[c.status] ?? c.statusLabel,
                tone: complaintTone(c.status),
              ),
            ),
            HKeyValue(label: t.complainant, value: c.complainant.name),
            HKeyValue(
              label: t.about,
              value: c.subjects.map((s) => s.name).join('\n'),
            ),
            if (c.incidentOn != null)
              HKeyValue(
                label: t.incidentOn,
                value: isoDateLabel(c.incidentOn, 'EEEE d MMMM y'),
              ),
            HKeyValue(
              label: t.filed,
              value: [
                c.filedBy ?? '',
                isoDateLabel(c.filedAt, 'd MMM y'),
              ].where((x) => x.isNotEmpty).join(' · '),
            ),
          ],
        ),
        HSpace.gap4,
        HKeyValueGroup(
          title: t.description,
          children: [
            HText(c.description),
            if (c.outcome.isNotEmpty)
              HKeyValue(label: t.outcome, value: c.outcome),
          ],
        ),
        if (c.history.isNotEmpty) ...[
          HSpace.gap4,
          HKeyValueGroup(
            title: t.history,
            children: [
              for (final h in c.history)
                HKeyValue(
                  label: h.text,
                  value: [
                    h.by ?? '',
                    isoDateLabel(h.at, 'd MMM y, HH:mm'),
                  ].where((x) => x.isNotEmpty).join(' · '),
                ),
            ],
          ),
        ],
        HSpace.gap3,
        HText(
          t.manageOnWeb,
          style: HTextStyle.bodySm,
          tone: HTextTone.tertiary,
        ),
      ],
    );
  }
}
