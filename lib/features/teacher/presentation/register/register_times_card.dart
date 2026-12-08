import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/format/iso_day.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/session_register.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/register_times.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/register/register_bloc.dart';

/// When the door closed and when the class ended, each checked against the
/// class's slot as the server checks it (15 minutes' grace, never later than
/// now). Sent with the marks.
class RegisterTimesCard extends StatelessWidget {
  /// Creates the card.
  const RegisterTimesCard({
    required this.register,
    required this.doorClosed,
    required this.classEnded,
    required this.enabled,
    this.clock = DateTime.now,
    super.key,
  });

  /// The register.
  final SessionRegister register;

  /// Door closed, minutes after midnight.
  final int? doorClosed;

  /// Class ended, minutes after midnight.
  final int? classEnded;

  /// Whether the times can be set.
  final bool enabled;

  /// The clock (tests).
  final DateTime Function() clock;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.teacher.register;
    final bloc = context.read<RegisterBloc>();
    final s = register.session;
    final w = timeWindow(s.startsAt, s.endsAt);
    final at = clock();
    final now = register.date == isoDay(at) ? at.hour * 60 + at.minute : null;
    final start = doorClosed ?? minutesOf(s.actualStart);
    String? problem(TimeProblem? p) => switch (p) {
      null => null,
      TimeProblem.outsideSlot => t.timeOutside,
      TimeProblem.inFuture => t.timeFuture,
      TimeProblem.beforeStart => t.timeBeforeStart,
    };
    HTimeOfDay? of(int? m) =>
        m == null ? null : (hour: m ~/ 60, minute: m % 60);
    int mins(HTimeOfDay v) => v.hour * 60 + v.minute;
    return HCard(
      elevation: HCardElevation.flat,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HText(t.timesTitle, style: HTextStyle.titleMd),
          HSpace.gap3,
          HTimePicker(
            label: t.doorClosed,
            hint: t.notSet,
            value: of(doorClosed),
            enabled: enabled,
            minuteInterval: 1,
            doneLabel: tr.common.done,
            helper: t.doorHint(from: hhmm(w.earliest), to: hhmm(w.ends)),
            error: problem(doorClosedProblem(doorClosed, w, now: now)),
            onChanged: (v) => bloc.add(RegisterEvent.doorClosedSet(mins(v))),
          ),
          HSpace.gap3,
          HTimePicker(
            label: t.classEnded,
            hint: t.notSet,
            value: of(classEnded),
            enabled: enabled,
            minuteInterval: 1,
            doneLabel: tr.common.done,
            helper: t.endHint(to: hhmm(w.latest)),
            error: problem(
              classEndedProblem(classEnded, w, start: start, now: now),
            ),
            onChanged: (v) => bloc.add(RegisterEvent.classEndedSet(mins(v))),
          ),
        ],
      ),
    );
  }
}
