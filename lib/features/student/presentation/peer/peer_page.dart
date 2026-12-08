import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';
import 'package:heuser_erp_mobile/features/student/domain/peer_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/peer_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/peer/peer_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/peer/peer_class_card.dart';
import 'package:heuser_erp_mobile/features/student/presentation/peer/peer_learn_section.dart';
import 'package:heuser_erp_mobile/features/student/presentation/peer/peer_page_actions.dart';
import 'package:heuser_erp_mobile/features/student/presentation/peer/peer_tutor_section.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/restriction_view.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/server_text.dart';

/// Which side of Peer Learning is shown.
enum PeerSide {
  /// Classes to join.
  learn,

  /// Tutoring.
  tutor,
}

/// Peer Learning, two sides behind a segmented control: join classes, or
/// tutor (apply, answer offers, run classes). Reads [PeerBloc];
/// [onNewClass] opens the class form and resolves with the new class.
class PeerPage extends StatefulWidget {
  /// Creates the page.
  const PeerPage({
    required this.repo,
    required this.onNewClass,
    this.initialSide = PeerSide.learn,
    super.key,
  });

  /// For the join sheet's check and join.
  final PeerRepository repo;

  /// Opens "New class".
  final Future<PeerClassRow?> Function(StudentPeer peer) onNewClass;

  /// The side shown first.
  final PeerSide initialSide;

  @override
  State<PeerPage> createState() => _PeerPageState();
}

class _PeerPageState extends State<PeerPage> {
  late PeerSide _side = widget.initialSide;

  static const _placeholder = StudentPeer(
    toJoin: [
      PeerClassRow(id: 0, title: 'Class title', subject: 'Subject'),
      PeerClassRow(id: 1, title: 'Class title', subject: 'Subject'),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final bloc = context.read<PeerBloc>();
    return BlocListener<PeerBloc, PeerState>(
      listenWhen: (a, b) =>
          b is PeerReady &&
          b.notice != null &&
          (a is! PeerReady || a.noticeSeq != b.noticeSeq),
      listener: (context, s) => switch ((s as PeerReady).notice!) {
        PeerNoticeDone(:final what) => HToast.success(
          context,
          doneText(t, what),
        ),
        PeerNoticeFailed(:final failure) => HToast.error(
          context,
          serverText(failure, t),
        ),
      },
      child: BlocBuilder<PeerBloc, PeerState>(
        builder: (context, state) => HLargeTitleScaffold(
          title: t.student.peer.title,
          refreshLabel: t.common.loading,
          onRefresh: () async {
            bloc.add(const PeerEvent.refreshed());
            await bloc.stream
                .firstWhere((s) => s is! PeerReady || !s.refreshing)
                .timeout(
                  const Duration(seconds: 15),
                  onTimeout: () => bloc.state,
                );
          },
          children: [
            HSegmented<PeerSide>(
              segments: [
                HSegment(value: PeerSide.learn, label: t.student.peer.learnTab),
                HSegment(value: PeerSide.tutor, label: t.student.peer.tutorTab),
              ],
              value: _side,
              onChanged: (v) => setState(() => _side = v),
            ),
            HSpace.gap4,
            ...switch (state) {
              PeerLoading() => [
                HSkeleton(enabled: true, child: _body(context, _placeholder)),
              ],
              PeerFailed(:final failure) => [
                HCard(
                  elevation: HCardElevation.flat,
                  child: HEmptyState(
                    compact: true,
                    icon: HIcons.warning,
                    tone: HTone.warning,
                    title: t.student.peer.loadFailedTitle,
                    message: failureMessage(failure, t),
                    actionLabel: t.common.retry,
                    onAction: () => bloc.add(const PeerEvent.refreshed()),
                  ),
                ),
              ],
              PeerRestricted(:final restriction) => [
                RestrictionView(restriction: restriction),
              ],
              PeerReady(:final peer, :final busyKey) => [
                _body(context, peer, busyKey: busyKey),
              ],
            },
          ],
        ),
      ),
    );
  }

  Widget _body(BuildContext context, StudentPeer peer, {String? busyKey}) {
    final t = Translations.of(context).student.peer;
    final a = PeerPageActions(context, repo: widget.repo);
    if (_side == PeerSide.learn) {
      return PeerLearnSection(
        classes: peer.toJoin,
        busyKey: busyKey,
        onOpen: (c) => unawaited(a.join(c)),
        onLeave: (c) => a.bloc.add(PeerEvent.leaveClass(c.id)),
      );
    }
    final canRun = approvedTutoring(peer.approvals).isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PeerTutorPosts(
          peer: peer,
          busyKey: busyKey,
          onAction: (x, action) =>
              a.bloc.add(PeerEvent.approvalAction(x.id, action)),
          onApply: () => unawaited(a.apply(peer.canApply)),
        ),
        HSpace.gap4,
        Row(
          children: [
            Expanded(child: HText(t.yourClasses, style: HTextStyle.titleMd)),
            if (canRun)
              HButton.tonal(
                label: t.newClass,
                icon: HIcons.add,
                size: HButtonSize.sm,
                expand: false,
                onPressed: () => unawaited(a.newClass(widget.onNewClass, peer)),
              ),
          ],
        ),
        HSpace.gap2,
        if (peer.teaching.isEmpty)
          HText(t.noYourClasses, tone: HTextTone.secondary)
        else
          for (final c in peer.teaching) ...[
            PeerClassCard(
              row: c,
              busyKey: busyKey,
              onEdit: () => unawaited(a.edit(c, peer.rooms)),
              onCancelClass: () => unawaited(a.cancelClass(c)),
              onCancelSession: (s) => unawaited(a.cancelSession(s)),
            ),
            HSpace.gap3,
          ],
      ],
    );
  }
}
