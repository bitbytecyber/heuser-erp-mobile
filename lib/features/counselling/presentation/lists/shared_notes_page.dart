import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_lists.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';

/// Private notes other counsellors shared with me (by name or through my
/// department), each with its student note, newest first. Reads
/// `ReadCubit<SharedNotes>`.
class SharedNotesPage extends StatelessWidget {
  /// Creates the page.
  const SharedNotesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).counselling;
    return ReadPage<SharedNotes>(
      title: t.sharedTitle,
      failedTitle: t.sharedFailed,
      placeholder: const SharedNotes(
        sessions: [
          SharedNote(
            id: 0,
            studentName: 'Student name',
            privateNote: 'Private note',
          ),
        ],
      ),
      header: HText(
        t.sharedScope,
        style: HTextStyle.bodySm,
        tone: HTextTone.secondary,
      ),
      builder: (context, list) => [
        if (list.sessions.isEmpty)
          HCard(
            elevation: HCardElevation.flat,
            child: HEmptyState(
              compact: true,
              icon: HIcons.share,
              title: t.noShared,
            ),
          ),
        for (final n in list.sessions) ...[
          HKeyValueGroup(
            title: n.studentName,
            children: [
              HText(
                [
                  n.stdId,
                  n.kindLabel,
                  if (n.topic.isNotEmpty) n.topic,
                  isoDateLabel(n.heldOn, 'd MMM y'),
                ].where((x) => x.isNotEmpty).join(' · '),
                style: HTextStyle.bodySm,
                tone: HTextTone.secondary,
              ),
              HKeyValue(label: t.privateNote, value: n.privateNote),
              if (n.studentNote.isNotEmpty)
                HKeyValue(label: t.studentNote, value: n.studentNote),
              if (n.counsellor != null)
                HKeyValue(label: t.counsellor, value: n.counsellor!),
            ],
          ),
          HSpace.gap3,
        ],
      ],
    );
  }
}
