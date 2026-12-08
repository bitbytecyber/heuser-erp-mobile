import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/approval_item.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/approval_rules.dart';
import 'package:heuser_erp_mobile/features/staff_portal/presentation/approvals/approval_labels.dart';
import 'package:heuser_erp_mobile/features/staff_portal/presentation/approvals/offer_facts.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/date_labels.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/money.dart';

/// Who and what an approval is about, as the web's queue shows it: the
/// person, the dates or the subject, the reason in their words, how and
/// when it came. A tutor application adds the student's figures in the
/// subject (`ReadCubit<TutorFacts>` from the route); an admissions offer its
/// scholarships and fees ([OfferFacts]).
class DecideFacts extends StatelessWidget {
  /// Creates the facts.
  const DecideFacts({required this.item, super.key});

  /// The approval.
  final ApprovalItem item;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final d = t.staffPortal.decide;
    final staff =
        (item.kind == ApprovalKind.staffLeave && item.audience == 'staff') ||
        item.kind == ApprovalKind.admInterviewer;
    final applicant = admissionsKinds.contains(item.kind) && !staff;
    final rows = <Widget>[
      HKeyValue(
        label: staff ? d.staffMember : (applicant ? d.applicant : d.student),
        value: [
          item.name,
          if (item.code.isNotEmpty && !staff) item.code,
        ].join(' · '),
      ),
      ...switch (item.kind) {
        ApprovalKind.leave || ApprovalKind.staffLeave => [
          if ((item.leaveType ?? '').isNotEmpty)
            HKeyValue(label: d.leaveType, value: item.leaveType!),
          HKeyValue(label: d.dates, value: item.dates(t)),
        ],
        ApprovalKind.tutor => [
          HKeyValue(label: d.subject, value: item.subject ?? ''),
          if ((item.route ?? '').isNotEmpty)
            HKeyValue(label: d.route, value: item.route!),
        ],
        ApprovalKind.crpAppeal => [
          HKeyValue(label: d.group, value: item.group ?? ''),
          HKeyValue(
            label: d.withdrawnOn,
            value: isoDateLabel(item.withdrawnOn, 'd MMM y'),
          ),
          HKeyValue(
            label: d.withdrawalReason,
            value: item.withdrawalReason ?? '',
          ),
        ],
        ApprovalKind.admOffer ||
        ApprovalKind.admPlan ||
        ApprovalKind.admRejection => [
          if ((item.programme ?? '').isNotEmpty)
            HKeyValue(label: d.applyingFor, value: item.programme!),
          if (item.kind == ApprovalKind.admOffer && item.version != null)
            HKeyValue(label: d.version, value: '${item.version}'),
          if (item.kind == ApprovalKind.admPlan)
            HKeyValue(
              label: d.plan,
              value: (item.plan ?? '').isEmpty
                  ? t.staffPortal.approvals.customPlan
                  : item.plan!,
            ),
          if (item.kind == ApprovalKind.admPlan && item.dueNow != null)
            HKeyValue(label: d.dueNow, value: formatMoneyString(item.dueNow)),
        ],
        ApprovalKind.admInterviewer => [
          HKeyValue(label: d.email, value: item.code),
        ],
        ApprovalKind.unknown => const <Widget>[],
      },
      if (item.kind != ApprovalKind.admOffer &&
          item.kind != ApprovalKind.admPlan)
        HKeyValue(
          label: switch (item.kind) {
            ApprovalKind.crpAppeal => d.grounds,
            ApprovalKind.admRejection => d.proposedReason,
            ApprovalKind.admInterviewer => d.requestNote,
            _ => d.reason,
          },
          value: item.reason.isNotEmpty
              ? item.reason
              : switch (item.kind) {
                  ApprovalKind.admRejection => d.noReason,
                  ApprovalKind.admInterviewer => d.interviewerFallback,
                  _ => '',
                },
        ),
      HKeyValue(
        label: item.kind == ApprovalKind.admOffer ? d.sentForApproval : d.asked,
        value: item.askedWhen(t),
      ),
      if (item.receivedBeforeTheDay == false)
        HText(d.late, style: HTextStyle.bodySm, tone: HTextTone.warning),
      if (item.documentUrl != null)
        HText(d.document, style: HTextStyle.bodySm, tone: HTextTone.secondary),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HCard(
          elevation: HCardElevation.flat,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, r) in rows.indexed) ...[if (i > 0) HSpace.gap3, r],
            ],
          ),
        ),
        if (item.kind == ApprovalKind.tutor) ...[
          HSpace.gap4,
          const _TutorFigures(),
        ],
        if (item.kind == ApprovalKind.admOffer) ...[
          HSpace.gap4,
          OfferFacts(item: item),
        ],
      ],
    );
  }
}

class _TutorFigures extends StatelessWidget {
  const _TutorFigures();

  @override
  Widget build(BuildContext context) {
    final d = Translations.of(context).staffPortal.decide;
    final state = context.watch<ReadCubit<TutorFacts>>().state;
    final facts = switch (state) {
      ReadReady(:final value) => value,
      _ => null,
    };
    String pct(double? v) => v == null ? d.noFigure : '${v.round()}%';
    return HSkeleton(
      enabled: state is ReadLoading<TutorFacts>,
      child: HCard(
        elevation: HCardElevation.flat,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HKeyValue(label: d.band, value: facts?.band ?? d.noFigure),
            HSpace.gap3,
            HKeyValue(label: d.average, value: pct(facts?.average)),
            HSpace.gap3,
            HKeyValue(label: d.attendance, value: pct(facts?.attendance)),
            if (facts != null && facts.blocks.isNotEmpty) ...[
              HSpace.gap3,
              HKeyValue(
                label: d.blocks,
                value: facts.blocks.join(', '),
                valueTone: HTextTone.danger,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
