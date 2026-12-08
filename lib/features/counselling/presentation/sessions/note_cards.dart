import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/counselling/data/models/counselling_session.dart';

/// A session's two notes, never mixed: the student note (what the student
/// reads once the session is held) on a plain card, and the private note
/// on a card marked with a lock and who reads it. A Wellness session keeps
/// neither; a private note this viewer may not read says so instead.
class NoteCards extends StatelessWidget {
  /// Creates the cards.
  const NoteCards({required this.session, super.key});

  /// The session.
  final CounsellingSession session;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).counselling;
    final s = session;
    if (s.isWellness) {
      return HCard(
        elevation: HCardElevation.flat,
        child: HText(t.wellnessNoNotes, tone: HTextTone.secondary),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Note(
          icon: HIcons.eye,
          title: t.studentNote,
          who: s.isProposed ? t.studentNoteLater : t.studentNoteWho,
          text: s.studentNote,
          empty: t.noStudentNote,
        ),
        HSpace.gap3,
        _Note(
          icon: HIcons.lock,
          title: t.privateNote,
          who: t.privateNoteWho,
          text: s.privateNote ?? '',
          empty: s.privateHidden ? t.privateHidden : t.noPrivateNote,
          private: true,
        ),
      ],
    );
  }
}

class _Note extends StatelessWidget {
  const _Note({
    required this.icon,
    required this.title,
    required this.who,
    required this.text,
    required this.empty,
    this.private = false,
  });

  final IconData icon;
  final String title;
  final String who;
  final String text;
  final String empty;
  final bool private;

  @override
  Widget build(BuildContext context) {
    final c = context.h.colors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: private ? c.brandSoft : c.surfaceRaised,
        borderRadius: HRadius.mdAll,
        border: Border.all(color: private ? c.brand : c.divider),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HSpace.x4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                HIcon(
                  icon,
                  tone: private ? HTextTone.brand : HTextTone.secondary,
                ),
                HSpace.hgap2,
                Expanded(child: HText(title, style: HTextStyle.titleSm)),
              ],
            ),
            HSpace.gap1,
            HText(who, style: HTextStyle.bodySm, tone: HTextTone.secondary),
            HSpace.gap3,
            if (text.trim().isEmpty)
              HText(empty, tone: HTextTone.tertiary)
            else
              HText(text),
          ],
        ),
      ),
    );
  }
}
