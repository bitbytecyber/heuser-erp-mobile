import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/peer_overview.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/peer/peer_actions.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/peer/peer_class_row.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/peer/peer_rows.dart';
import 'package:heuser_erp_mobile/shared/forms/action_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// Peer learning in the teacher's subjects, as on the web: applications
/// and offers waiting (the student's own subject teacher decides), the
/// tutors, their classes, and those not going ahead. Reads
/// `ReadCubit<PeerOverview>` and [PeerActions].
class PeerDecisionsPage extends StatelessWidget {
  /// Creates the page.
  const PeerDecisionsPage({super.key});

  static const _placeholder = PeerOverview(
    waiting: [
      PeerApproval(
        id: 0,
        student: 0,
        studentName: 'Student name',
        subject: 'Subject',
      ),
    ],
    tutors: [
      PeerApproval(
        id: 1,
        student: 1,
        studentName: 'Student name',
        subject: 'Subject',
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.teacher.peer;
    return BlocListener<PeerActions, ActionState<bool>>(
      listenWhen: (a, b) => a.busy && !b.busy,
      listener: (context, s) {
        if (s.failure case final f?) {
          HToast.error(context, failureMessage(f, tr));
        } else {
          HToast.success(context, t.done);
          context.read<ReadCubit<PeerOverview>>().refresh().ignore();
        }
      },
      child: BlocBuilder<PeerActions, ActionState<bool>>(
        builder: (context, act) => ReadPage<PeerOverview>(
          title: t.title,
          failedTitle: t.loadFailed,
          placeholder: _placeholder,
          header: HText(
            t.intro,
            style: HTextStyle.bodySm,
            tone: HTextTone.secondary,
          ),
          builder: (context, o) => [
            SectionCard(
              title: t.waiting,
              empty: t.none,
              rows: [
                for (final a in o.waiting)
                  ApprovalRow(approval: a, busy: act.busy),
              ],
            ),
            HSpace.gap4,
            SectionCard(
              title: t.tutors,
              empty: t.none,
              rows: [
                for (final a in o.tutors)
                  ApprovalRow(approval: a, busy: act.busy),
              ],
            ),
            HSpace.gap4,
            SectionCard(
              title: t.classes,
              empty: t.none,
              rows: [
                for (final k in o.classes)
                  PeerClassRow(peerClass: k, busy: act.busy),
              ],
            ),
            if (o.ended.isNotEmpty) ...[
              HSpace.gap4,
              SectionCard(
                title: t.ended,
                rows: [
                  for (final a in o.ended) ApprovalRow(approval: a, busy: true),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
