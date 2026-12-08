import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/ptm_request.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/meetings/meeting_cubits.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/meetings/meeting_labels.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/meetings/respond_sheet.dart';
import 'package:heuser_erp_mobile/shared/forms/action_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/widgets/capped_text.dart';

/// One meeting request: the student, who asked and who is invited, the
/// reason, the message, a proposed time, and the answer. Answer (keep open
/// or close) while it is not closed. Reads `ReadCubit<PtmRequest>` and
/// [MeetingActions].
class MeetingDetailPage extends StatelessWidget {
  /// Creates the page; [summary] is the list's copy.
  const MeetingDetailPage({
    required this.summary,
    this.canRespond = false,
    super.key,
  });

  /// The request as listed.
  final PtmRequest summary;

  /// The account may answer (`ptmrequest.respond`).
  final bool canRespond;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.teacher.meetings;
    return BlocListener<MeetingActions, ActionState<PtmRequest>>(
      listenWhen: (a, b) => a.busy && !b.busy,
      listener: (context, s) {
        if (s.failure case final f?) {
          HToast.error(context, failureMessage(f, tr));
        } else if (s.result case final r?) {
          context.read<ReadCubit<PtmRequest>>().replace(r);
          HToast.success(context, t.answered);
        }
      },
      child: ReadPage<PtmRequest>(
        title: t.detailTitle,
        failedTitle: t.loadFailed,
        placeholder: summary,
        builder: (context, r) {
          final pill = meetingPill(context, r.status);
          return [
            HKeyValueGroup(
              title: r.subject,

              children: [
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: HStatusPill(pill.label, tone: pill.tone),
                ),
                HKeyValue(
                  label: t.student,
                  value: '${r.studentName} · ${r.studentStdId}',
                ),
                HKeyValue(
                  label: t.about,
                  value: actionLabel(context, r.action),
                ),
                HText(t.from(name: r.requesterName), style: HTextStyle.bodySm),
                if (r.guardianNames.isNotEmpty)
                  HText(
                    t.invited(names: r.guardianNames.join(', ')),
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                  ),
                if (r.ptmTime != null)
                  HText(
                    t.proposed(when: meetingWhen(r.ptmTime)),
                    style: HTextStyle.bodySm,
                    tone: HTextTone.secondary,
                  ),
              ],
            ),
            HSpace.gap4,
            HKeyValueGroup(title: t.message, children: [HText(r.message)]),
            if (r.comment.isNotEmpty) ...[
              HSpace.gap4,
              HKeyValueGroup(
                title: t.response,
                children: [
                  HText(r.comment),
                  if (r.respondedByName != null)
                    HText(
                      t.respondedBy(
                        name: r.respondedByName!,
                        when: meetingWhen(r.respondedAt),
                      ),
                      style: HTextStyle.bodySm,
                      tone: HTextTone.tertiary,
                    ),
                ],
              ),
            ],
            if (canRespond && r.status != 'closed') ...[
              HSpace.gap4,
              CappedText(
                child: BlocBuilder<MeetingActions, ActionState<PtmRequest>>(
                  builder: (context, s) => HButton.filled(
                    label: t.respond,
                    icon: HIcons.send,
                    loading: s.busy,
                    onPressed: s.busy
                        ? null
                        : () => unawaited(_respond(context, r)),
                  ),
                ),
              ),
            ],
          ];
        },
      ),
    );
  }

  Future<void> _respond(BuildContext context, PtmRequest r) async {
    final actions = context.read<MeetingActions>();
    final reply = await RespondSheet.show(context, current: r.comment);
    if (reply != null) await actions.respond(r.id, reply);
  }
}
