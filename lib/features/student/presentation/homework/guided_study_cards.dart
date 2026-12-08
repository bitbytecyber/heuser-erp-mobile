import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/guided_study.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// The Guided Study page's content: the rule, each Guided Study subject
/// with its weekly class, then the Distinction Track.
class GuidedStudyBody extends StatelessWidget {
  /// Creates the body.
  const GuidedStudyBody({required this.study, super.key});

  /// The payload.
  final GuidedStudy study;

  @override
  Widget build(BuildContext context) {
    final g = Translations.of(context).student.guided;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HText(g.intro, tone: HTextTone.secondary),
        HSpace.gap4,
        SectionCard(
          title: g.yours,
          empty: g.none,
          rows: [for (final p in study.guided) _Placement(p)],
        ),
        HSpace.gap2,
        HText(
          g.registerNote,
          style: HTextStyle.bodySm,
          tone: HTextTone.secondary,
        ),
        HSpace.gap6,
        SectionCard(
          title: g.distinction,
          lead: HText(
            g.distinctionIntro,
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
          empty: g.noDistinction,
          rows: [for (final d in study.distinction) _Distinction(d)],
        ),
      ],
    );
  }
}

String _since(String? iso, Translations t) => iso == null
    ? ''
    : t.student.guided.since(date: isoDateLabel(iso, 'd MMM y'));

String _hhmm(String? hms) =>
    hms == null || hms.length < 5 ? (hms ?? '') : hms.substring(0, 5);

class _Placement extends StatelessWidget {
  const _Placement(this.p);
  final GuidedPlacement p;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final g = t.student.guided;
    final s = p.stream;
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HText(p.subject, style: HTextStyle.figure, weight: FontWeight.w700),
          HText(
            _since(p.since, t),
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
          HSpace.gap3,
          if (s == null)
            HText(g.notAssigned, tone: HTextTone.secondary)
          else ...[
            HKeyValue(label: g.classLabel, value: s.name),
            HSpace.gap2,
            HKeyValue(
              label: g.everyWeek,
              value: s.weekday == null
                  ? ''
                  : g.slot(
                      weekday: s.weekday!,
                      start: _hhmm(s.startsAt),
                      end: _hhmm(s.endsAt),
                    ),
            ),
            HSpace.gap2,
            HKeyValue(label: g.room, value: s.room ?? ''),
            HSpace.gap2,
            HKeyValue(
              label: s.byPeer ? g.peerTutor : g.ta,
              value: s.takenBy ?? '',
            ),
          ],
        ],
      ),
    );
  }
}

class _Distinction extends StatelessWidget {
  const _Distinction(this.d);
  final DistinctionPlacement d;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final g = t.student.guided;
    final work = d.extensionWork.trim();
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HText(d.subject, style: HTextStyle.figure, weight: FontWeight.w700),
          HText(
            _since(d.since, t),
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
          HSpace.gap3,
          HText(
            g.extensionWork,
            style: HTextStyle.labelMd,
            tone: HTextTone.secondary,
          ),
          HSpace.gap1,
          HText(
            work.isEmpty ? g.extensionPending : work,
            tone: work.isEmpty ? HTextTone.secondary : HTextTone.primary,
          ),
        ],
      ),
    );
  }
}
