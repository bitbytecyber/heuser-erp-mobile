import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/files/document_opener.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/staff_complaint.dart';
import 'package:heuser_erp_mobile/features/staff_self/data/models/staff_leave.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/complaint_draft.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/leave_draft.dart';
import 'package:heuser_erp_mobile/features/staff_self/domain/staff_self_repository.dart';
import 'package:heuser_erp_mobile/shared/forms/action_cubit.dart';
import 'package:heuser_erp_mobile/shared/forms/draft_form_cubit.dart';

part 'staff_cubits.freezed.dart';

/// Withdrawing a pending leave request.
class LeaveActions extends ActionCubit<StaffLeaveRequest> {
  /// Creates the cubit.
  LeaveActions(this._repo);

  final StaffLeaveRepository _repo;

  /// Withdraws request [id].
  Future<bool> withdraw(String id) => run(() => _repo.withdraw(id));
}

/// "Apply for leave"; closes with the request.
class StaffLeaveFormCubit
    extends DraftFormCubit<LeaveDraft, StaffLeaveRequest> {
  /// Creates the cubit; the form starts on [today] for one day.
  StaffLeaveFormCubit(
    StaffLeaveRepository repo, {
    required int userId,
    required DateTime today,
  }) : super(
         initial: LeaveDraft(from: today, to: today),
         isValid: (d) => d.problems().isEmpty,
         send: (d) => repo.apply(d, userId: userId),
       );
}

/// "File a complaint"; closes with the complaint.
class ComplaintFormCubit
    extends DraftFormCubit<ComplaintDraft, StaffComplaint> {
  /// Creates the cubit.
  ComplaintFormCubit(
    ComplaintsRepository repo, {
    required int userId,
    DateTime Function()? clock,
  }) : super(
         initial: const ComplaintDraft(),
         isValid: (d) => d.problems((clock ?? DateTime.now)()).isEmpty,
         send: (d) => repo.file(d, userId: userId),
       );
}

/// Whether the payslip PDF is downloading, and the last failure (once per
/// [seq]).
@freezed
abstract class PdfOpenState with _$PdfOpenState {
  /// Creates the state.
  const factory PdfOpenState({
    @Default(false) bool busy,
    Failure? failure,
    @Default(0) int seq,
  }) = _PdfOpenState;
}

/// Downloads a payslip PDF and opens it in the system viewer, as the
/// student's reports and challans do ([DocumentOpener]).
class PayslipPdfCubit extends Cubit<PdfOpenState> {
  /// Creates the cubit.
  PayslipPdfCubit(this._fetch, this._opener) : super(const PdfOpenState());

  final Future<Result<Uint8List>> Function(String id) _fetch;
  final DocumentOpener _opener;

  /// Opens payslip [id] as [fileName].
  Future<void> open(String id, {required String fileName}) async {
    if (state.busy) return;
    emit(state.copyWith(busy: true));
    final r = await _fetch(id);
    if (isClosed) return;
    final failure = await r.fold<Future<Failure?>>(
      (f) async => f,
      (bytes) async =>
          await _opener.open(bytes, fileName) ? null : const Failure.unknown(),
    );
    if (isClosed) return;
    emit(
      failure == null
          ? state.copyWith(busy: false)
          : state.copyWith(busy: false, failure: failure, seq: state.seq + 1),
    );
  }
}
