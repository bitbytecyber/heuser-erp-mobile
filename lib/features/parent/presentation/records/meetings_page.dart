import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_meeting.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/widgets/ward_read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:intl/intl.dart';

/// Meetings the family is called to (§5.4, §5.6, §7.5, §8.1): coming up,
/// then earlier ones. The office's note stays internal. Reads
/// `ReadCubit<WardMeetings>`.
class MeetingsPage extends StatelessWidget {
  /// Creates the page.
  const MeetingsPage({super.key});

  static const _placeholder = WardMeetings(
    meetings: [
      WardMeeting(
        id: 0,
        kindLabel: 'Parent meeting with the Head of Academics',
        purpose: 'A purpose for the meeting',
        rule: '§5.6',
        statusLabel: 'Scheduled',
        upcoming: true,
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).parent.records;
    return WardReadPage<WardMeetings>(
      title: t.meetingsTitle,
      failedTitle: t.meetingsFailed,
      placeholder: _placeholder,
      builder: (context, m) {
        final coming = [
          for (final x in m.meetings)
            if (x.upcoming) x,
        ];
        final past = [
          for (final x in m.meetings)
            if (!x.upcoming) x,
        ];
        if (m.meetings.isEmpty) {
          return [
            HCard(
              elevation: HCardElevation.flat,
              child: HEmptyState(
                compact: true,
                icon: HIcons.family,
                title: t.meetingsNone,
              ),
            ),
          ];
        }
        return [
          SectionCard(
            title: t.meetingsComing,
            empty: t.meetingsNoneComing,
            rows: [for (final x in coming) MeetingRow(x)],
          ),
          if (past.isNotEmpty) ...[
            HSpace.gap4,
            SectionCard(
              title: t.meetingsPast,
              rows: [for (final x in past) MeetingRow(x)],
            ),
          ],
        ];
      },
    );
  }
}

/// One meeting: what it is, when (or "to be arranged"), why, the rule and
/// any undertaking.
class MeetingRow extends StatelessWidget {
  /// Creates the row.
  const MeetingRow(this.meeting, {super.key});

  /// The meeting.
  final WardMeeting meeting;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).parent.records;
    final m = meeting;
    final tone = switch (m.status) {
      'scheduled' => HTone.brand,
      'held' => HTone.success,
      'to_schedule' => HTone.info,
      _ => HTone.neutral,
    };
    final at = m.when;
    final held = m.heldAt;
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: HText(m.kindLabel, style: HTextStyle.titleSm)),
              HSpace.hgap2,
              HStatusPill(m.statusLabel, tone: tone),
            ],
          ),
          if (held != null)
            HText(
              t.heldOn(date: isoDateLabel(held, 'EEE d MMM yyyy')),
              style: HTextStyle.figure,
              tabular: true,
            )
          else if (at != null)
            HText(
              DateFormat('EEE d MMM, h:mm a').format(at),
              style: HTextStyle.figure,
              weight: FontWeight.w700,
              tabular: true,
            )
          else if (m.upcoming)
            HText(
              t.toArrange,
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            ),
          HSpace.gap1,
          HText(m.purpose, tone: HTextTone.secondary),
          if (m.rule.isNotEmpty)
            HText(m.rule, style: HTextStyle.labelSm, tone: HTextTone.secondary),
          if (m.undertakingRequired)
            HText(
              m.undertakingSigned ? t.undertakingSigned : t.undertakingNeeded,
              style: HTextStyle.labelSm,
              tone: m.undertakingSigned ? HTextTone.success : HTextTone.danger,
            ),
        ],
      ),
    );
  }
}
