import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/domain/results_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_results.dart';
import 'package:intl/intl.dart';

String _date(String iso, String pattern) {
  final d = DateTime.tryParse(iso);
  return d == null ? iso : DateFormat(pattern).format(d);
}

String _hm(String? hms) =>
    hms == null || hms.length < 5 ? '' : hms.substring(0, 5);

/// A row: details on the left, a right-aligned [trailing] column.
class _Row extends StatelessWidget {
  const _Row({required this.details, required this.trailing});
  final List<Widget> details;
  final List<Widget> trailing;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(HSpace.x3),
    // At the accessibility text sizes the figure goes under the details:
    // beside them it squeezed "Chemistry" into "Chemist / ry".
    child: MediaQuery.textScalerOf(context).scale(1) > 1.5
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [...details, HSpace.gap1, ...trailing],
          )
        : Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: details,
                ),
              ),
              HSpace.hgap3,
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: trailing,
              ),
            ],
          ),
  );
}

/// "Coming up": the date in the display face, subject, kind, time and seat.
class UpcomingRow extends StatelessWidget {
  /// Creates the row.
  const UpcomingRow(this.a, {super.key});

  /// The assessment.
  final UpcomingAssessment a;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.results;
    final from = _hm(a.startsAt);
    final to = _hm(a.endsAt);
    final room = a.seatRoom;
    final seat = a.seatLabel;
    final meta = [
      a.kind,
      if (from.isNotEmpty && to.isNotEmpty) t.time(from: from, to: to),
      if (room != null && seat != null) t.seat(room: room, seat: seat),
    ].where((s) => s.isNotEmpty).join(' · ');
    return _Row(
      details: [
        HText(a.subject, style: HTextStyle.titleSm),
        if (meta.isNotEmpty)
          HText(meta, style: HTextStyle.bodySm, tone: HTextTone.secondary),
      ],
      trailing: [
        HText(
          _date(a.date, 'd MMM'),
          style: HTextStyle.figure,
          weight: FontWeight.w700,
          tabular: true,
        ),
        HText(
          _date(a.date, 'EEE'),
          style: HTextStyle.bodySm,
          tone: HTextTone.tertiary,
        ),
      ],
    );
  }
}

/// "Marks": subject, title, date, a re-mark label; marks / max in the
/// display face and the percent, or the state when there is no figure.
class MarkRowView extends StatelessWidget {
  /// Creates the row.
  const MarkRowView(this.m, {super.key});

  /// The mark.
  final MarkRow m;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.results;
    final figure = markFigure(m);
    final labels = [
      if (m.state == MarkState.zero) t.zero,
      if (m.raised) t.remarked,
    ];
    return _Row(
      details: [
        HText(m.subject, style: HTextStyle.titleSm),
        HText(
          [
            if (m.title.isNotEmpty) m.title else m.kind,
            _date(m.date, 'd MMM'),
          ].join(' · '),
          style: HTextStyle.bodySm,
          tone: HTextTone.secondary,
        ),
        if (labels.isNotEmpty)
          HText(
            labels.join('  ·  '),
            style: HTextStyle.labelSm,
            tone: HTextTone.secondary,
          ),
      ],
      trailing: switch (figure) {
        Scored(:final marks, :final max, :final percent) => [
          HText(
            max == null ? marks : t.outOf(marks: marks, max: max),
            style: HTextStyle.figure,
            weight: FontWeight.w700,
            tabular: true,
          ),
          if (percent != null)
            HText(
              t.percent(percent: percent),
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
              tabular: true,
            ),
        ],
        NotScored(:final state) => [
          HText(
            state == MarkState.excused ? t.excused : t.notMarked,
            style: HTextStyle.labelMd,
            tone: HTextTone.secondary,
          ),
        ],
      },
    );
  }
}
