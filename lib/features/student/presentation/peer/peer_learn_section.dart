import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';
import 'package:heuser_erp_mobile/features/student/presentation/peer/peer_schedule_text.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// The learner's side: classes in the student's subjects; tap one to check
/// and join; a joined one offers Leave.
class PeerLearnSection extends StatelessWidget {
  /// Creates the section.
  const PeerLearnSection({
    required this.classes,
    required this.busyKey,
    required this.onOpen,
    required this.onLeave,
    super.key,
  });

  /// Classes the student can join (or has joined).
  final List<PeerClassRow> classes;

  /// The action in flight, if any.
  final String? busyKey;

  /// A class tapped (check and join).
  final ValueChanged<PeerClassRow> onOpen;

  /// Leave a joined class.
  final ValueChanged<PeerClassRow> onLeave;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.peer;
    return SectionCard(
      title: t.learnTab,
      lead: HText(
        t.learnIntro,
        style: HTextStyle.bodySm,
        tone: HTextTone.secondary,
      ),
      empty: t.noClasses,
      rows: [
        for (final c in classes)
          HPressable(
            onPressed: c.isJoined ? null : () => onOpen(c),
            semanticsLabel: c.title,
            builder: (context, _) => Padding(
              padding: const EdgeInsets.all(HSpace.x3),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  HText(c.title, style: HTextStyle.titleSm),
                  HText(
                    t.byTutor(subject: c.subject, tutor: c.tutor),
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                  ),
                  HText(
                    '${peerScheduleText(context, c)} · ${c.room}',
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                    tabular: true,
                  ),
                  HText(
                    t.places(joined: '${c.joined}', capacity: '${c.capacity}'),
                    style: HTextStyle.labelSm,
                    tone: HTextTone.tertiary,
                  ),
                  if (c.isJoined)
                    Row(
                      children: [
                        Expanded(
                          child: HText(
                            t.youJoined,
                            style: HTextStyle.labelSm,
                            tone: HTextTone.brand,
                          ),
                        ),
                        HButton.ghost(
                          label: t.leave,
                          size: HButtonSize.sm,
                          loading: busyKey == 'class:${c.id}',
                          onPressed: busyKey == null ? () => onLeave(c) : null,
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
