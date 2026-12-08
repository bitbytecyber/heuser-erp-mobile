import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/domain/session_draft.dart';

/// The two notes of a held session as two clearly separate fields: the
/// student note ("the student reads this") and, on a tinted panel with a
/// lock, the private note ("never shown to the student or their
/// parents"). A Wellness session records only that it happened, so both
/// give way to a line saying so.
class SessionNoteFields extends StatelessWidget {
  /// Creates the fields.
  const SessionNoteFields({
    required this.draft,
    required this.onStudentNote,
    required this.onPrivateNote,
    super.key,
  });

  /// The draft.
  final SessionDraft draft;

  /// The student note changed.
  final ValueChanged<String> onStudentNote;

  /// The private note changed.
  final ValueChanged<String> onPrivateNote;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).counselling;
    final c = context.h.colors;
    if (draft.isWellness) {
      return HText(
        t.wellnessNoNotes,
        style: HTextStyle.bodySm,
        tone: HTextTone.secondary,
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HTextField(
          key: const ValueKey('student-note'),
          initialValue: draft.studentNote,
          label: t.studentNote,
          helper: t.studentNoteWho,
          leadingIcon: HIcons.eye,
          minLines: 2,
          maxLines: 6,
          textCapitalization: TextCapitalization.sentences,
          onChanged: onStudentNote,
        ),
        HSpace.gap4,
        DecoratedBox(
          decoration: BoxDecoration(
            color: c.brandSoft,
            borderRadius: HRadius.mdAll,
          ),
          child: Padding(
            padding: const EdgeInsets.all(HSpace.x3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const HIcon(HIcons.lock, tone: HTextTone.brand),
                    HSpace.hgap2,
                    Expanded(
                      child: HText(t.privateNote, style: HTextStyle.titleSm),
                    ),
                  ],
                ),
                HSpace.gap1,
                HText(
                  t.privateNoteWho,
                  style: HTextStyle.bodySm,
                  tone: HTextTone.secondary,
                ),
                HSpace.gap2,
                HTextField(
                  key: const ValueKey('private-note'),
                  initialValue: draft.privateNote,
                  label: t.privateNoteField,
                  minLines: 2,
                  maxLines: 6,
                  textCapitalization: TextCapitalization.sentences,
                  onChanged: onPrivateNote,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
