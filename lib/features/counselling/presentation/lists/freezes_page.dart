import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_lists.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// Freezes in force, then lifted.
typedef FreezeBoard = ({FreezeList inForce, FreezeList lifted});

/// Portal freezes at the campus: in force (with the internal reason and
/// review date), then lifted. Opening one in force goes to its student,
/// where it is lifted. Reads `ReadCubit<FreezeBoard>`.
class FreezesPage extends StatelessWidget {
  /// Creates the page.
  const FreezesPage({required this.onOpen, super.key});

  /// Opens the frozen student.
  final FutureOr<void> Function(PortalFreeze f) onOpen;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).counselling;
    return ReadPage<FreezeBoard>(
      title: t.freezesTitle,
      failedTitle: t.freezesFailed,
      placeholder: (
        inForce: const FreezeList(
          freezes: [
            PortalFreeze(id: 0, studentName: 'Student name', reason: 'Reason'),
          ],
        ),
        lifted: const FreezeList(),
      ),
      header: HText(
        t.freezesScope,
        style: HTextStyle.bodySm,
        tone: HTextTone.secondary,
      ),
      builder: (context, b) => [
        SectionCard(
          title: t.inForce,
          empty: t.noneInForce,
          rows: [
            for (final f in b.inForce.freezes)
              WorkRow(
                title: f.studentName,
                line: f.reason,
                detail: [
                  f.stdId,
                  t.since(date: isoDateLabel(f.since, 'd MMM')),
                  if (f.reviewOn != null)
                    t.reviewOn(date: isoDateLabel(f.reviewOn, 'd MMM')),
                  if (f.frozenBy != null) f.frozenBy!,
                ].join(' · '),
                pill: (label: t.frozenPill, tone: HTone.danger),
                onTap: () => onOpen(f),
              ),
          ],
        ),
        HSpace.gap4,
        SectionCard(
          title: t.lifted,
          empty: t.noneLifted,
          rows: [
            for (final f in b.lifted.freezes)
              WorkRow(
                title: f.studentName,
                line: f.reason,
                detail: [
                  t.liftedOn(date: isoDateLabel(f.liftedAt, 'd MMM')),
                  if (f.liftNote.isNotEmpty) f.liftNote,
                ].join(' · '),
              ),
          ],
        ),
      ],
    );
  }
}
