import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/today_class.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/day_status.dart';
import 'package:intl/intl.dart';

/// The deeper-brand "now / next" strip at the foot of the scoreboard: the
/// class as the title with its time right-aligned in the band accent, or,
/// on an empty or finished day, when the next class is. Re-reads the clock
/// every minute so it moves on as classes start and end.
class DayStrip extends StatefulWidget {
  /// Creates the strip.
  const DayStrip({
    required this.classes,
    this.nextClass,
    this.clock,
    super.key,
  });

  /// Today's classes (`null` / empty for none).
  final List<TodayClass>? classes;

  /// The first class after today (`next_class`), if any.
  final TodayClass? nextClass;

  /// The clock (tests); defaults to the device's.
  final DateTime Function()? clock;

  @override
  State<DayStrip> createState() => _DayStripState();
}

class _DayStripState extends State<DayStrip> {
  late final Timer _tick = Timer.periodic(
    const Duration(minutes: 1),
    (_) => setState(() {}),
  );

  @override
  void initState() {
    super.initState();
    _tick; // ignore: unnecessary_statements, starts the ticker
  }

  @override
  void dispose() {
    _tick.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.student;
    final c = context.h.colors;
    final now = (widget.clock ?? DateTime.now)();
    final status = dayStatus(widget.classes, now);
    final children = switch (status) {
      InClass(now: final k, :final next) => [
        _Line(
          title: _place(tr, k),
          time: t.until(time: clockLabel(k.end!)),
        ),
        _Changes(k),
        if (next != null)
          _Line(
            title: _place(tr, next),
            time: clockLabel(next.start!),
            secondary: true,
          ),
      ],
      UpNext(:final next) => [
        _Line(title: _place(tr, next), time: clockLabel(next.start!)),
        _Changes(next),
      ],
      NoClassesToday() || DayDone() => [
        HText(
          status is DayDone ? t.dayDone : t.noClasses,
          style: HTextStyle.titleMd,
          color: c.onBrandFill,
        ),
        if (nextClassLine(widget.nextClass, now) case final n?)
          HText(
            t.nextClass(
              day: n.today ? t.today : DateFormat('EEE d MMM').format(n.start),
              time: clockLabel(n.start),
              subject: n.subject,
            ),
            style: HTextStyle.bodySm,
            color: c.onBrandFill.withValues(alpha: HOpacity.muted),
            tabular: true,
          ),
      ],
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        color: c.brandFillStrong,
        borderRadius: HRadius.mdAll,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HSpace.x4,
          vertical: HSpace.x3,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      ),
    );
  }

  static String _place(Translations t, TodayClass k) {
    final room = k.room?.trim() ?? '';
    return room.isEmpty
        ? k.subject
        : t.student.classPlace(subject: k.subject, room: room);
  }
}

/// "Chemistry · Lab 2        until 10:50": the class in the display face,
/// the time right-aligned in the band accent. [secondary] for the class
/// after the current one.
class _Line extends StatelessWidget {
  const _Line({
    required this.title,
    required this.time,
    this.secondary = false,
  });
  final String title;
  final String time;
  final bool secondary;

  @override
  Widget build(BuildContext context) {
    final c = context.h.colors;
    final ink = secondary
        ? c.onBrandFill.withValues(alpha: HOpacity.muted)
        : c.onBrandFill;
    final titleText = HText(
      title,
      style: secondary ? HTextStyle.bodyMd : HTextStyle.figure,
      color: ink,
      weight: secondary ? null : FontWeight.w700,
    );
    final timeText = HText(
      time,
      style: secondary ? HTextStyle.bodyMd : HTextStyle.figure,
      color: secondary ? ink : c.onBrandAccent,
      tabular: true,
    );
    // At the accessibility text sizes the class and its time stack: side
    // by side, the time took half the band and the class broke a word a
    // line ("A2 / LAW · / G1 ·").
    final stacked = MediaQuery.textScalerOf(context).scale(1) > 1.5;
    return Padding(
      padding: EdgeInsets.only(top: secondary ? HSpace.x1 : 0),
      child: stacked
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [titleText, timeText],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Expanded(child: titleText),
                HSpace.hgap3,
                timeText,
              ],
            ),
    );
  }
}

/// Small chips for a class that is not as timetabled.
class _Changes extends StatelessWidget {
  const _Changes(this.k);
  final TodayClass k;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student;
    final labels = [
      if (k.changed) t.changed,
      if (k.extra) t.extra,
      if (k.online) t.online,
    ];
    if (labels.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: HSpace.x1),
      child: Wrap(
        spacing: HSpace.x1,
        runSpacing: HSpace.x1,
        children: [for (final l in labels) HStatusPill(l)],
      ),
    );
  }
}
