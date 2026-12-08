import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_month.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/attendance_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/attendance/mark_style.dart';

/// One class and its mark: [title] (the time and subject, or the date), a
/// [subtitle], the mark as a pill, and for an Excused mark the line naming
/// its source. A mark excused by leave links to the Leave page.
class MarkRow extends StatelessWidget {
  /// Creates the row.
  const MarkRow({
    required this.title,
    required this.state,
    this.subtitle,
    this.excusedBy,
    this.notCounted = false,
    this.onLeave,
    super.key,
  });

  /// "10:00 · Media Studies" or "Mon 30 Nov".
  final String title;

  /// "Theory · AS MED – Abdullah Shahmeer" or "10:00 · Theory".
  final String? subtitle;

  /// The backend mark state.
  final String state;

  /// Where an Excused mark comes from.
  final ExcusedBy? excusedBy;

  /// Shown as "Not counted" (an open day or a support class).
  final bool notCounted;

  /// Opens the Leave page.
  final VoidCallback? onLeave;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final kind = markKind(state);
    final excuse = excuseOf(excusedBy);
    final sub =
        [
              if (subtitle != null && subtitle!.isNotEmpty) subtitle!,
              if (notCounted) tr.student.attendance.notCounted,
            ]
            // Each part holds together; lines break between them.
            .map((p) => p.replaceAll(' ', '\u00a0'))
            .join(' · ');
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HSpace.x2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HText(title, style: HTextStyle.titleSm, tabular: true),
                    if (sub.isNotEmpty)
                      HText(
                        sub,
                        style: HTextStyle.bodySm,
                        tone: HTextTone.secondary,
                        tabular: true,
                      ),
                  ],
                ),
              ),
              HSpace.hgap3,
              HStatusPill(kind.label(tr), tone: kind.tone),
            ],
          ),
          if (excuse != null) ExcuseLine(excuse, onLeave: onLeave),
        ],
      ),
    );
  }
}

/// The source of an Excused mark after an info glyph; leave links to Leave.
class ExcuseLine extends StatelessWidget {
  /// Creates the line.
  const ExcuseLine(this.excuse, {this.onLeave, super.key});

  /// The source.
  final Excuse excuse;

  /// Opens Leave (a leave source becomes a link).
  final VoidCallback? onLeave;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final text = excuseLine(excuse, tr);
    final linked = excuse is LeaveExcuse && onLeave != null;
    final line = Padding(
      padding: const EdgeInsets.only(top: HSpace.x1),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: HSpace.x1 / 2),
            child: HIcon(HIcons.info, size: HIconSize.sm, tone: HTextTone.info),
          ),
          HSpace.hgap2,
          Expanded(
            child: HText(
              linked ? '$text · ${tr.student.attendance.viewLeave}' : text,
              style: HTextStyle.bodySm,
              tone: linked ? HTextTone.brand : HTextTone.secondary,
            ),
          ),
        ],
      ),
    );
    if (!linked) return line;
    return HPressable(
      onPressed: onLeave,
      pressedScale: 1,
      semanticsLabel: '$text. ${tr.student.attendance.viewLeave}',
      excludeChildSemantics: true,
      builder: (context, _) => line,
    );
  }
}
