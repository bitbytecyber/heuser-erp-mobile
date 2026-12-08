import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/parent/domain/attention.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:intl/intl.dart';

/// "Needs you": documents due for an absence, meetings the family is called
/// to, leave waiting for a decision. Each row opens where it is dealt with.
/// Renders nothing when [items] is empty.
class AttentionCard extends StatelessWidget {
  /// Creates the card.
  const AttentionCard({
    required this.items,
    required this.onLeave,
    required this.onMeetings,
    super.key,
  });

  /// What waits, most urgent first.
  final List<AttentionItem> items;

  /// Opens Leave & absences.
  final VoidCallback onLeave;

  /// Opens Meetings.
  final VoidCallback onMeetings;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();
    final t = Translations.of(context).parent.today;
    return SectionCard(
      title: t.needsYou,
      rows: [
        for (final item in items)
          switch (item) {
            DocumentsDue(:final absence) => _Row(
              icon: HIcons.upload,
              tone: HTone.danger,
              title: t.docsDueTitle(
                date: isoDateLabel(absence.date, 'EEE d MMM'),
              ),
              body: absence.documentsDueBy == null
                  ? t.docsDueNoDate
                  : t.docsDueBody(
                      due: isoDateLabel(absence.documentsDueBy, 'EEE d MMM'),
                    ),
              onTap: onLeave,
            ),
            MeetingComing(:final meeting) => _Row(
              icon: HIcons.family,
              tone: HTone.brand,
              title: meeting.kindLabel,
              body: [
                if (meeting.when case final at?)
                  t.meetingWhen(
                    when: DateFormat('EEE d MMM, h:mm a').format(at),
                    purpose: meeting.purpose,
                  )
                else
                  t.meetingToSchedule(purpose: meeting.purpose),
                if (meeting.undertakingRequired && !meeting.undertakingSigned)
                  t.undertaking,
              ].join('\n'),
              onTap: onMeetings,
            ),
            LeaveWaiting(:final request) => _Row(
              icon: HIcons.hourglass,
              tone: HTone.info,
              title: t.leaveWaitingTitle(
                dates: dateRangeLabel(request.startDate, request.endDate),
              ),
              body: t.leaveWaitingBody,
              onTap: onLeave,
            ),
          },
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.icon,
    required this.tone,
    required this.title,
    required this.body,
    required this.onTap,
  });

  final IconData icon;
  final HTone tone;
  final String title;
  final String body;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = tone.resolve(context.h);
    return HPressable(
      onPressed: onTap,
      semanticsLabel: '$title. $body',
      excludeChildSemantics: true,
      pressedScale: 1,
      builder: (context, _) => Padding(
        padding: const EdgeInsets.all(HSpace.x3),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(HRadius.sm),
              ),
              child: Padding(
                padding: const EdgeInsets.all(HSpace.x2),
                child: HIcon(icon, size: HIconSize.sm, color: fg),
              ),
            ),
            HSpace.hgap3,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HText(title, style: HTextStyle.titleSm),
                  HText(
                    body,
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                  ),
                ],
              ),
            ),
            HSpace.hgap2,
            const HIcon(
              HIcons.chevronRight,
              size: HIconSize.sm,
              tone: HTextTone.tertiary,
            ),
          ],
        ),
      ),
    );
  }
}
