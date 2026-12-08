import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/exemption.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/exemptions/exemption_labels.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/widgets/capped_text.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// Exemptions the Issuer made (or their department's): today and coming
/// first, then past and cancelled. "Pull students out" is the page's
/// action. Reads `ReadCubit<ExemptionList>`.
class ExemptionsListPage extends StatelessWidget {
  /// Creates the page.
  const ExemptionsListPage({required this.onOpen, this.onNew, super.key});

  /// Opens one.
  final void Function(Exemption e) onOpen;

  /// Opens the form (`null` without `exemption.issue`).
  final VoidCallback? onNew;

  static const _placeholder = ExemptionList(
    exemptions: [
      Exemption(
        id: 0,
        date: '2026-12-02',
        startsAt: '10:00',
        endsAt: '11:00',
        label: 'Department — Reason: a note',
      ),
      Exemption(
        id: 1,
        date: '2026-12-01',
        startsAt: '10:00',
        endsAt: '11:00',
        label: 'Department — Reason: a note',
        status: 'past',
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.exemptions;
    return ReadPage<ExemptionList>(
      title: t.title,
      failedTitle: t.loadFailed,
      placeholder: _placeholder,
      header: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HText(t.intro, style: HTextStyle.bodySm, tone: HTextTone.secondary),
          if (onNew != null) ...[
            HSpace.gap3,
            CappedText(
              child: HButton.filled(
                label: t.pullOut,
                icon: HIcons.add,
                onPressed: onNew,
              ),
            ),
          ],
        ],
      ),
      builder: (context, list) {
        Widget row(Exemption e) {
          final back = e.students.where((s) => s.releasedAt != null).length;
          return WorkRow(
            title: exemptionTitle(e),
            line: '${exemptionWindow(context, e)} · ${exemptionReason(e)}',
            detail: [
              t.students(n: e.students.length),
              if (back > 0) t.back(n: back),
              if (e.offCampus) t.offCampus,
            ].join(' · '),
            pill: exemptionPill(context, e, DateTime.now()),
            onTap: () => onOpen(e),
          );
        }

        List<Exemption> of(String s) => [
          for (final e in list.exemptions)
            if (e.status == s) e,
        ];
        final groups = [
          (t.active, of('active')),
          (t.past, of('past')),
          (t.cancelled, of('cancelled')),
        ];
        return [
          if (list.exemptions.isEmpty)
            HCard(
              elevation: HCardElevation.flat,
              child: HEmptyState(
                compact: true,
                icon: HIcons.clock,
                title: t.empty,
              ),
            ),
          for (final (title, rows) in groups)
            if (rows.isNotEmpty) ...[
              SectionCard(title: title, rows: [for (final e in rows) row(e)]),
              HSpace.gap4,
            ],
        ];
      },
    );
  }
}
