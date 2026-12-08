import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/class_label.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/marks_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/marks/score_pad.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/marks/sitting_bloc.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/marks/sitting_body.dart';
import 'package:heuser_erp_mobile/features/teacher/presentation/marks/sitting_footer.dart';

/// A sitting's marks sheet, built for one thumb: the band with how many are
/// marked, the caller's sections and where their sheets stand, the students
/// (tap one to open the pad), then the pad pinned at the bottom with Absent
/// and Next. Marks are kept on the phone as they are typed and sent when
/// typing stops; leaving with marks not yet sent asks first. Reads
/// [SittingBloc].
class SittingPage extends StatelessWidget {
  /// Creates the page.
  const SittingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.teacher.marks;
    return BlocConsumer<SittingBloc, SittingState>(
      listenWhen: (a, b) =>
          a.refusedKeys != b.refusedKeys ||
          (a.send != b.send &&
              (b.send == MarksSend.sent || b.send == MarksSend.failed)) ||
          (a.submitted != b.submitted && b.submitted != null) ||
          (a.submitFailure == null && b.submitFailure != null) ||
          (a.refreshFailure == null && b.refreshFailure != null),
      listener: (context, s) {
        if (s.keyRefused) unawaited(HHaptics.error());
        if (s.send == MarksSend.failed && s.sendFailure != null) {
          unawaited(HHaptics.error());
        }
        if (s.submitFailure case final f?) {
          HToast.error(context, t.submitFailed(reason: failureMessage(f, tr)));
        }
        if (s.submitted case final g? when s.submitFailure == null) {
          final name = classLabel(
            s.sitting?.sections.where((x) => x.id == g).firstOrNull?.name ?? '',
          );
          unawaited(HHaptics.success());
          HToast.success(context, t.submitted(section: name));
        }
        if (s.refreshFailure != null && s.sitting != null) {
          HToast.error(context, tr.teacher.refreshFailed);
        }
      },
      builder: (context, state) {
        final s = state.sitting;
        final at = s?.candidates
            .where((c) => c.student == state.cursor)
            .firstOrNull;
        final pad = s != null && at != null && canEnter(at, s);
        final mayEnter = s != null && openSections(s).isNotEmpty;
        return PopScope(
          canPop: !state.dirty || state.send == MarksSend.queued,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) unawaited(_confirmLeave(context, state));
          },
          child: HScaffold(
            safeAreaBody: false,
            bottomBar: pad
                ? ScorePad(candidate: at, state: state)
                : (mayEnter ? SittingFooter(state: state) : null),
            body: SittingBody(state: state),
          ),
        );
      },
    );
  }

  Future<void> _confirmLeave(BuildContext context, SittingState s) async {
    final t = Translations.of(context).teacher.marks;
    final bloc = context.read<SittingBloc>();
    final nav = Navigator.of(context);
    final send = await HActionSheet.show<bool>(
      context,
      title: t.leaveTitle,
      message: t.leaveMessage(n: s.changes.length),
      cancelLabel: Translations.of(context).common.cancel,
      actions: [
        HSheetAction(label: t.leaveSend, value: true),
        HSheetAction(label: t.leaveKeep, value: false),
      ],
    );
    if (send == null) return;
    if (send) {
      bloc.add(const SittingEvent.saved());
      final after = await bloc.stream.firstWhere(
        (x) => switch (x.send) {
          MarksSend.sent || MarksSend.queued || MarksSend.failed => true,
          _ => false,
        },
      );
      if (after.send == MarksSend.failed) return;
    }
    // Kept: the outbox holds them and the shell sends them later.
    nav.pop();
  }
}
