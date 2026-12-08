import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/files/document_opener.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_repository.dart';

part 'homework_file_cubit.freezed.dart';

/// Which files are downloading, and the last failure (once per [seq]).
@freezed
abstract class HomeworkFileState with _$HomeworkFileState {
  /// Creates the state.
  const factory HomeworkFileState({
    @Default(<String>{}) Set<String> busy,
    Failure? failure,
    @Default(0) int seq,
  }) = _HomeworkFileState;
}

/// Downloads a homework or submission file and opens it in the system
/// viewer ([DocumentOpener]).
class HomeworkFileCubit extends Cubit<HomeworkFileState> {
  /// Creates the cubit.
  HomeworkFileCubit(this._repo, this._opener)
    : super(const HomeworkFileState());

  final HomeworkRepository _repo;
  final DocumentOpener _opener;

  /// Opens [file]; a second tap while it downloads is ignored.
  Future<void> open(HomeworkFile file) async {
    final key = file.url;
    if (state.busy.contains(key)) return;
    emit(state.copyWith(busy: {...state.busy, key}));
    final r = await _repo.download(file.url);
    if (isClosed) return;
    final failure = await r.fold<Future<Failure?>>(
      (f) async => f,
      (bytes) async => await _opener.open(bytes, file.filename)
          ? null
          : const Failure.unknown(),
    );
    if (isClosed) return;
    final busy = {...state.busy}..remove(key);
    emit(
      failure == null
          ? state.copyWith(busy: busy)
          : state.copyWith(busy: busy, failure: failure, seq: state.seq + 1),
    );
  }
}
