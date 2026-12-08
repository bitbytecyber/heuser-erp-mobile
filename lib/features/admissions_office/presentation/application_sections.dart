import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/models/staff_application.dart';
import 'package:heuser_erp_mobile/features/admissions_office/domain/admissions_rules.dart';
import 'package:heuser_erp_mobile/features/admissions_office/presentation/admissions_labels.dart';

/// Who applied, where it stands and who looks after it.
class ApplicationHeader extends StatelessWidget {
  /// Creates the header.
  const ApplicationHeader({required this.app, super.key});

  /// The application.
  final StaffApplication app;

  @override
  Widget build(BuildContext context) {
    final a = Translations.of(context).admissionsOffice;
    final facts = [
      app.reference,
      app.level,
      app.cycle,
      ?app.round,
    ].where((x) => x.isNotEmpty).join(' · ');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HStatusPill(app.statusLabel, tone: HTone.brand),
        HSpace.gap2,
        HText(
          facts,
          style: HTextStyle.bodySm,
          tone: HTextTone.secondary,
          tabular: true,
        ),
        HSpace.gap1,
        HText(
          [
            if (AdmissionsLabels.date(app.submittedAt) case final d?)
              a.submitted(date: d),
            if (app.officerName case final o? when o.isNotEmpty)
              a.officer(name: o)
            else
              a.noOfficer,
          ].join(' · '),
          style: HTextStyle.bodySm,
          tone: HTextTone.secondary,
        ),
      ],
    );
  }
}

/// A rejection the Admission Manager proposed: the reason, and for the
/// approver the two answers.
class RejectionCard extends StatelessWidget {
  /// Creates the card.
  const RejectionCard({
    required this.reason,
    required this.canDecide,
    required this.onDecide,
    super.key,
  });

  /// Why it was proposed (when known).
  final String? reason;

  /// Whether this person decides it.
  final bool canDecide;

  /// `true` confirms, `false` overturns.
  final ValueChanged<bool> onDecide;

  @override
  Widget build(BuildContext context) {
    final a = Translations.of(context).admissionsOffice;
    final c = context.h.colors;
    return HCard(
      elevation: HCardElevation.flat,
      color: c.warningSoft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HText(a.rejectionTitle, style: HTextStyle.titleSm),
          HSpace.gap1,
          HText(
            reason == null || reason!.isEmpty
                ? a.rejectionNoReason
                : a.rejectionReason(reason: reason!),
            style: HTextStyle.bodySm,
          ),
          HSpace.gap3,
          if (canDecide) ...[
            HButton.danger(
              label: a.confirmRejection,
              onPressed: () => onDecide(true),
            ),
            HSpace.gap2,
            HButton.outline(
              label: a.overturnRejection,
              onPressed: () => onDecide(false),
            ),
          ] else
            HText(
              a.rejectionNotYours,
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            ),
        ],
      ),
    );
  }
}

/// The interview: when, with whom, where it stands, the recommendation once
/// written, and the day's marks.
class InterviewCard extends StatelessWidget {
  /// Creates the card.
  const InterviewCard({
    required this.interview,
    required this.moves,
    required this.busy,
    required this.onMove,
    super.key,
  });

  /// The interview.
  final ApplicationInterview interview;

  /// The marks this person may make now.
  final List<InterviewMove> moves;

  /// A mark is on its way.
  final bool busy;

  /// Makes a mark (asks first).
  final ValueChanged<InterviewMove> onMove;

  @override
  Widget build(BuildContext context) {
    // Side by side up to 1.3× text; stacked above that, so no label breaks.
    final inline = MediaQuery.textScalerOf(context).scale(1) <= 1.3;
    final t = Translations.of(context);
    final a = t.admissionsOffice;
    final state = AdmissionsLabels.interview(interview.state, t);
    final outcome = AdmissionsLabels.outcome(interview.outcome, t);
    return HCard(
      elevation: HCardElevation.flat,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: HText(a.interviewTitle, style: HTextStyle.titleSm),
              ),
              HStatusPill(state.label, tone: state.tone),
            ],
          ),
          HSpace.gap2,
          HKeyValue(
            label: a.when,
            value: AdmissionsLabels.when(interview.startsAt) ?? a.notBooked,
            inline: inline,
          ),
          HKeyValue(
            label: a.interviewer,
            value: interview.interviewerName ?? a.noInterviewer,
            inline: inline,
          ),
          if (outcome != null)
            HKeyValue(label: a.recommendation, value: outcome, inline: inline),
          for (final m in moves) ...[
            HSpace.gap2,
            if (m == InterviewMove.held)
              HButton.filled(
                label: AdmissionsLabels.move(m, t),
                loading: busy,
                onPressed: busy ? null : () => onMove(m),
              )
            else
              HButton.outline(
                label: AdmissionsLabels.move(m, t),
                onPressed: busy ? null : () => onMove(m),
              ),
          ],
        ],
      ),
    );
  }
}
