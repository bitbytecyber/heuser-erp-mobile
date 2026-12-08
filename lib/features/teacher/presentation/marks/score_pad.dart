import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/sitting_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/marks_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/marks/sitting_bloc.dart';

/// The pinned pad for one student: their name, the mark as typed against
/// the maximum (a refused key says why), the number pad, then Absent and
/// Next under the thumb. Done closes the pad.
class ScorePad extends StatelessWidget {
  /// Creates the pad for [candidate].
  const ScorePad({required this.candidate, required this.state, super.key});

  /// The student typed for.
  final Candidate candidate;

  /// The sheet's state.
  final SittingState state;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.marks;
    final c = context.h.colors;
    final bloc = context.read<SittingBloc>();
    final max = state.sitting!.maxMarks;
    final e = state.entryFor(candidate);
    final absent = e?.state == Score.zero;
    final text = e == null || e.state != Score.sat ? '' : e.text;
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.6,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: c.surfaceRaised,
          border: Border(top: BorderSide(color: c.divider)),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            HSpace.gutter,
            HSpace.x3,
            HSpace.gutter,
            HSpace.x3,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Semantics(
                      liveRegion: true,
                      child: HText(
                        t.padFor(name: candidate.fullName),
                        style: HTextStyle.titleSm,
                        maxLines: 1,
                      ),
                    ),
                  ),
                  HButton.ghost(
                    label: t.done2,
                    size: HButtonSize.sm,
                    onPressed: () => bloc.add(const SittingEvent.picked(null)),
                  ),
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  HText(
                    absent ? t.absent : (text.isEmpty ? '–' : text),
                    style: HTextStyle.displaySm,
                    tone: absent ? HTextTone.danger : HTextTone.primary,
                  ),
                  HSpace.hgap2,
                  Expanded(
                    child: HText(
                      state.keyRefused
                          ? t.aboveMax(max: formatMarks(max))
                          : absent
                          ? t.absentOn
                          : t.outOf(max: formatMarks(max)),
                      style: HTextStyle.bodySm,
                      tone: state.keyRefused
                          ? HTextTone.danger
                          : HTextTone.secondary,
                    ),
                  ),
                ],
              ),
              HSpace.gap2,
              HKeypad(
                enabled: !absent,
                deleteLabel: t.keyDelete,
                pointLabel: t.keyPoint,
                onKey: (k) => bloc.add(SittingEvent.keyed(k)),
              ),
              HSpace.gap3,
              Row(
                children: [
                  Expanded(
                    child: HButton.tonal(
                      label: t.absent,
                      icon: absent ? HIcons.check : null,
                      onPressed: () =>
                          bloc.add(const SittingEvent.absentToggled()),
                    ),
                  ),
                  HSpace.hgap3,
                  Expanded(
                    child: HButton.filled(
                      label: t.next,
                      trailingIcon: HIcons.chevronRight,
                      onPressed: () => bloc.add(const SittingEvent.advanced()),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
