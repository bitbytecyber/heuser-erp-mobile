import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/files/file_pick_service.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/parent/domain/ward_repository.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';

part 'absence_documents_cubit.freezed.dart';

/// State of [AbsenceDocumentsCubit]: which absence is uploading, and the
/// last outcome once per [seq] (the page toasts it and re-reads the list).
@freezed
abstract class AbsenceDocumentsState with _$AbsenceDocumentsState {
  /// Creates the state.
  const factory AbsenceDocumentsState({
    int? sendingId,
    AbsenceRow? sent,
    Failure? failure,
    @Default(0) int seq,
  }) = _AbsenceDocumentsState;
}

/// Sends a document for an uninformed absence (within 2 working days of it):
/// picks it (photos compressed), then uploads it. One at a time.
class AbsenceDocumentsCubit extends Cubit<AbsenceDocumentsState> {
  /// Creates the cubit for one Ward.
  AbsenceDocumentsCubit(this._repo, this._files)
    : super(const AbsenceDocumentsState());

  final WardRepository _repo;
  final FilePickService _files;

  /// Picks from [source] and sends it for [absence]; a cancelled pick does
  /// nothing.
  Future<void> send(int absence, FileSource source) async {
    if (state.sendingId != null) return;
    final file = await _files.pick(source);
    if (file == null || isClosed) return;
    emit(state.copyWith(sendingId: absence, failure: null, sent: null));
    final r = await _repo.sendAbsenceDocument(
      absence,
      filePath: file.path,
      fileName: file.name,
    );
    if (isClosed) return;
    r.fold(
      (f) => emit(AbsenceDocumentsState(failure: f, seq: state.seq + 1)),
      (row) => emit(AbsenceDocumentsState(sent: row, seq: state.seq + 1)),
    );
  }
}
