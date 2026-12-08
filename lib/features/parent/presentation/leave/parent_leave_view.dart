import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/files/file_source_sheet.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/leave/absence_documents_cubit.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/ward/ward_notices.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/leave/leave_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/leave/leave_page.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/server_text.dart';

/// The student's Leave page for a Ward: "Ask for leave" and Withdraw while
/// the Ward is still at college, "Send documents" on an uninformed absence
/// within 2 working days, and the read-only notice once they have left.
/// Reads [LeaveBloc] and [AbsenceDocumentsCubit].
class ParentLeaveView extends StatelessWidget {
  /// Creates the view.
  const ParentLeaveView({required this.ward, required this.onAsk, super.key});

  /// The Ward.
  final Ward ward;

  /// Opens "Ask for leave" (resolves with the request sent, or `null`).
  final Future<LeaveRow?> Function(BuildContext context) onAsk;

  Future<void> _send(BuildContext context, AbsenceRow a) async {
    final cubit = context.read<AbsenceDocumentsCubit>();
    final source = await FileSourceSheet.show(context);
    if (source == null || a.id == null) return;
    unawaited(cubit.send(a.id!, source));
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    return BlocConsumer<AbsenceDocumentsCubit, AbsenceDocumentsState>(
      listenWhen: (a, b) => a.seq != b.seq,
      listener: (context, s) {
        if (s.sent != null) {
          HToast.success(context, t.parent.leave.docsSent);
          context.read<LeaveBloc>().add(const LeaveEvent.refreshed());
        } else if (s.failure case final f?) {
          HToast.error(context, serverText(f, t));
        }
      },
      builder: (context, docs) => LeavePage(
        title: t.parent.leave.title,
        canAsk: ward.canAct,
        header: ward.canAct ? null : ReadOnlyNotice(ward),
        onAsk: () => onAsk(context),
        onSendDocuments: ward.canAct
            ? (a) => unawaited(_send(context, a))
            : null,
        sendingAbsenceId: docs.sendingId,
      ),
    );
  }
}
