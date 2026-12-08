import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/files/file_pick_service.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/leave_rules.dart';
import 'package:heuser_erp_mobile/shared/student_record/domain/student_sources.dart';

part 'leave_form_cubit.freezed.dart';

/// The "Ask for leave" form. A single state with `copyWith`: the screen is a
/// form with several orthogonal fields (bloc rules).
@freezed
abstract class LeaveFormState with _$LeaveFormState {
  /// Creates the state.
  const factory LeaveFormState({
    DateTime? start,
    DateTime? end,
    @Default('') String reason,
    PickedFile? document,
    @Default(false) bool sending,

    /// The form's own checks, by backend field name.
    @Default(<String, LeaveFormProblem>{})
    Map<String, LeaveFormProblem> problems,

    /// The server's refusal, by backend field name (`''` for no field).
    @Default(<String, String>{}) Map<String, String> serverErrors,

    /// A failure with no field (connection, server…).
    Failure? failure,

    /// The request as created; the page closes with it.
    LeaveRow? sent,
  }) = _LeaveFormState;
}

/// Edits and sends the leave form. Documents are picked (and photos
/// compressed) by [FilePickService].
class LeaveFormCubit extends Cubit<LeaveFormState> {
  /// Creates the cubit.
  LeaveFormCubit(
    this._repo,
    this._files, {
    DateTime Function()? clock,
    int Function(String path)? sizeOf,
  }) : _clock = clock ?? DateTime.now,
       _sizeOf = sizeOf ?? ((p) => File(p).lengthSync()),
       super(const LeaveFormState());

  final LeaveSource _repo;
  final FilePickService _files;
  final DateTime Function() _clock;
  final int Function(String path) _sizeOf;

  /// Sets the first day (and the last one too while it is earlier).
  void startChanged(DateTime day) {
    final end = state.end;
    emit(
      state.copyWith(
        start: day,
        end: end == null || end.isBefore(day) ? day : end,
        problems: const {},
        serverErrors: const {},
      ),
    );
  }

  /// Sets the last day.
  void endChanged(DateTime day) => emit(
    state.copyWith(end: day, problems: const {}, serverErrors: const {}),
  );

  /// Sets the reason.
  void reasonChanged(String reason) => emit(state.copyWith(reason: reason));

  /// Picks a document from [source]; a cancel changes nothing.
  Future<void> pickDocument(FileSource source) async {
    final f = await _files.pick(source);
    if (f == null || isClosed) return;
    emit(state.copyWith(document: f));
  }

  /// Drops the document.
  void removeDocument() => emit(state.copyWith(document: null));

  /// Checks and sends the request.
  Future<void> submit() async {
    if (state.sending) return;
    final doc = state.document;
    final problems = checkLeaveForm(
      start: state.start,
      end: state.end,
      reason: state.reason,
      now: _clock(),
      documentBytes: doc == null ? null : _sizeOf(doc.path),
    );
    if (problems.isNotEmpty) {
      emit(state.copyWith(problems: problems, serverErrors: const {}));
      return;
    }
    emit(
      state.copyWith(
        sending: true,
        problems: const {},
        serverErrors: const {},
        failure: null,
      ),
    );
    final r = await _repo.submitLeave(
      start: state.start!,
      end: state.end ?? state.start!,
      reason: state.reason.trim(),
      filePath: doc?.path,
      fileName: doc?.name,
    );
    if (isClosed) return;
    r.fold((f) {
      final fields = leaveFieldErrors(f);
      emit(
        state.copyWith(
          sending: false,
          serverErrors: fields,
          failure: fields.isEmpty ? f : null,
        ),
      );
    }, (row) => emit(state.copyWith(sending: false, sent: row)));
  }
}
