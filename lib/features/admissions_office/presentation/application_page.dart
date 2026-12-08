import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/models/staff_application.dart';
import 'package:heuser_erp_mobile/features/admissions_office/domain/admissions_rules.dart';
import 'package:heuser_erp_mobile/features/admissions_office/presentation/admissions_labels.dart';
import 'package:heuser_erp_mobile/features/admissions_office/presentation/application_actions_cubit.dart';
import 'package:heuser_erp_mobile/features/admissions_office/presentation/application_records.dart';
import 'package:heuser_erp_mobile/features/admissions_office/presentation/application_sections.dart';
import 'package:heuser_erp_mobile/features/admissions_office/presentation/rejection_sheet.dart';
import 'package:heuser_erp_mobile/shared/forms/action_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';

/// One application, read only apart from the quick actions the office
/// takes on a phone: the interview marked attended or no-show (and back),
/// for whoever books interviews ([canMoveInterview]); a proposed rejection
/// confirmed or overturned, for whoever decides them ([canDecide]). Each
/// action says what it does before it is made. Everything else (documents,
/// booking, offers, enrolment) stays on the web. Pops `true` once
/// something changed. Reads `ReadCubit<StaffApplication>` and
/// [ApplicationActionsCubit].
class OfficeApplicationPage extends StatelessWidget {
  /// Creates the page.
  const OfficeApplicationPage({
    required this.name,
    required this.canMoveInterview,
    required this.canDecide,
    this.rejectionReason,
    super.key,
  });

  /// The applicant's name, from the list.
  final String name;

  /// May mark interviews (`adm_slot.book`).
  final bool canMoveInterview;

  /// May decide proposed rejections (`adm_application.reject_confirm`).
  final bool canDecide;

  /// Why the rejection was proposed, when opened from the queue.
  final String? rejectionReason;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final a = t.admissionsOffice;
    final read = context.read<ReadCubit<StaffApplication>>();
    final actions = context.read<ApplicationActionsCubit>();
    return BlocListener<
      ApplicationActionsCubit,
      ActionState<StaffApplication?>
    >(
      listenWhen: (x, y) =>
          x.done != y.done || (x.failure == null && y.failure != null),
      listener: (context, s) {
        if (s.failure case final f?) {
          unawaited(HHaptics.error());
          HToast.error(context, failureMessage(f, t));
          return;
        }
        unawaited(HHaptics.success());
        HToast.success(context, a.doneToast);
        if (s.result case final app?) {
          read.replace(app);
        } else {
          unawaited(read.refresh());
        }
      },
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) Navigator.of(context).pop(actions.state.done > 0);
        },
        child: ReadPage<StaffApplication>(
          title: name,
          failedTitle: a.applicationFailed,
          placeholder: StaffApplication(
            id: 0,
            fullName: name,
            reference: 'HEU-00000',
            statusLabel: 'Interview scheduled',
            interview: const ApplicationInterview(
              id: 0,
              startsAt: '2026-01-05T05:00:00Z',
            ),
            guardians: const [
              ApplicantGuardian(
                id: 0,
                relation: 'mother',
                firstName: 'Name',
                mobile: '0300',
              ),
            ],
          ),
          builder: (context, app) => [
            ApplicationHeader(app: app),
            if (app.rejectionPending) ...[
              HSpace.gap4,
              RejectionCard(
                reason: rejectionReason,
                canDecide: canDecide,
                onDecide: (confirm) =>
                    unawaited(_decide(context, app, confirm: confirm)),
              ),
            ],
            if (app.interview case final i?) ...[
              HSpace.gap4,
              InterviewCard(
                interview: i,
                moves: canMoveInterview ? interviewMoves(i) : const [],
                busy: context.select<ApplicationActionsCubit, bool>(
                  (c) => c.state.busy,
                ),
                onMove: (m) => unawaited(_move(context, app, i, m)),
              ),
            ],
            HSpace.gap4,
            DocumentsCard(
              documents: app.documents,
              cleared: app.documentsCleared,
            ),
            HSpace.gap4,
            FamilyCard(app: app),
            if (app.offers.isNotEmpty) ...[
              HSpace.gap4,
              OffersCard(offers: app.offers),
            ],
            HSpace.gap4,
            HText(
              a.webNote,
              style: HTextStyle.bodySm,
              tone: HTextTone.tertiary,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _move(
    BuildContext context,
    StaffApplication app,
    ApplicationInterview i,
    InterviewMove m,
  ) async {
    final t = Translations.of(context);
    final c = AdmissionsLabels.moveConfirm(m, app.fullName, t);
    final ok = await HDialog.confirm(
      context,
      title: c.title,
      message: c.message,
      confirmLabel: AdmissionsLabels.move(m, t),
      cancelLabel: t.common.cancel,
    );
    if (ok && context.mounted) {
      await context.read<ApplicationActionsCubit>().moveInterview(i.id, m);
    }
  }

  Future<void> _decide(
    BuildContext context,
    StaffApplication app, {
    required bool confirm,
  }) async {
    final note = await RejectionSheet.ask(
      context,
      name: app.fullName,
      confirm: confirm,
    );
    if (note != null && context.mounted) {
      await context.read<ApplicationActionsCubit>().decideRejection(
        app.id,
        confirm: confirm,
        note: note,
      );
    }
  }
}
