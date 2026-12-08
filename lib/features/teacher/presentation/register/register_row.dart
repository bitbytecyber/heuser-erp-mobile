import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/mark_state.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/session_register.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_times.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/register/mark_bar.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/register/mark_style.dart';

/// One student on the register: name, ID and gate time, then what can be
/// done with the row: the marks, an Exemption's Excused with "Came back", a
/// Hold, or a locked row's reason.
class RegisterRow extends StatelessWidget {
  /// Creates the row.
  const RegisterRow({
    required this.row,
    required this.register,
    required this.mark,
    required this.onMark,
    super.key,
  });

  /// The student.
  final RegisterStudent row;

  /// The register (role, gate rule).
  final SessionRegister register;

  /// The row's mark as entered.
  final MarkState? mark;

  /// Called with a new mark; `null` when the register reads only.
  final ValueChanged<MarkState>? onMark;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).teacher.register;
    final gate = row.gateIn == null
        ? (row.defaultState == MarkState.absent ? t.noGate : null)
        : t.gateIn(time: hhmm(minutesOf(row.gateIn) ?? 0));
    final flag = row.bunkFlag;
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HText(row.fullName, style: HTextStyle.titleSm),
          Wrap(
            spacing: HSpace.x3,
            children: [
              HText(
                row.stdId,
                style: HTextStyle.bodySm,
                tone: HTextTone.tertiary,
                tabular: true,
              ),
              if (gate != null)
                HText(
                  gate,
                  style: HTextStyle.bodySm,
                  tone: HTextTone.secondary,
                  tabular: true,
                ),
              if (flag != null)
                HText(
                  flag.open ? t.bunkFlagOpen : t.bunkFlagDone,
                  style: HTextStyle.bodySm,
                  tone: flag.open ? HTextTone.danger : HTextTone.secondary,
                ),
            ],
          ),
          HSpace.gap2,
          ..._body(context, t),
        ],
      ),
    );
  }

  List<Widget> _body(BuildContext context, Translations$teacher$register$en t) {
    final tr = Translations.of(context);
    if (row.hold case final hold?) {
      return [
        Align(
          alignment: Alignment.centerLeft,
          child: HStatusPill(
            t.holdTitle(office: hold.office),
            tone: HTone.info,
          ),
        ),
        HSpace.gap1,
        _Note(t.holdLine(by: hold.placedBy ?? '')),
      ];
    }
    if (isLocked(row, register)) {
      final state = row.defaultState ?? MarkState.absent;
      final label = state == MarkState.excused
          ? t.onLeave
          : markLabel(tr, state);
      return [
        Align(
          alignment: Alignment.centerLeft,
          child: HStatusPill(label, tone: markTone(state)),
        ),
        HSpace.gap1,
        _Note(t.lockedLine(reason: row.defaultReason)),
      ];
    }
    final ex = row.exemption;
    return [
      MarkBar(
        choices: choicesFor(row, register),
        selected: mark,
        onSelect: onMark,
        semanticsLabel: t.markFor(name: row.fullName),
        labels: ex == null || isAdm(register)
            ? const {}
            : {MarkState.present: t.cameBack},
      ),
      if (ex != null) ...[
        HSpace.gap2,
        _Note(
          t.exemptionLine(
            label: ex.label,
            from: hhmm(minutesOf(ex.startsAt) ?? 0),
            to: hhmm(minutesOf(ex.endsAt) ?? 0),
            offCampus: ex.offCampus ? t.offCampus : '',
            by: ex.issuedBy ?? '',
          ),
          tone: HTextTone.info,
        ),
      ],
    ];
  }
}

class _Note extends StatelessWidget {
  const _Note(this.text, {this.tone = HTextTone.secondary});
  final String text;
  final HTextTone tone;

  @override
  Widget build(BuildContext context) =>
      HText(text, style: HTextStyle.bodySm, tone: tone);
}
