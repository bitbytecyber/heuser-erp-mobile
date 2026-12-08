import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/files/file_pick_service.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/homework_rules.dart';

part 'hand_in_cubit.freezed.dart';

/// The hand-in form: a single state with `copyWith`, as the screen is a
/// form with several orthogonal fields (bloc rules).
@freezed
abstract class HandInState with _$HandInState {
  /// Creates the state.
  const factory HandInState({
    @Default('') String text,

    /// The student typed: a later [HandInCubit.seed] leaves [text] alone.
    @Default(false) bool edited,
    @Default(<PickedFile>[]) List<PickedFile> files,
    @Default(false) bool sending,
    HandInProblem? problem,
    Failure? failure,

    /// The server's answer; the page hands it to the detail bloc and
    /// toasts once per [sentSeq].
    HomeworkItem? sent,
    @Default(0) int sentSeq,
  }) = _HandInState;
}

/// Edits and sends a hand-in for homework [_id]. Photos are compressed by
/// [FilePickService]; documents go as they are.
class HandInCubit extends Cubit<HandInState> {
  /// Creates the cubit.
  HandInCubit(
    this._repo,
    this._files,
    this._id, {
    required this._userId,
    int Function(String path)? sizeOf,
  }) : _sizeOf = sizeOf ?? ((p) => File(p).lengthSync()),
       super(const HandInState());

  final HomeworkRepository _repo;
  final FilePickService _files;
  final String _id;
  final int _userId;
  final int Function(String path) _sizeOf;

  /// Puts what was handed in before into the answer box, unless the
  /// student has started typing.
  void seed(String text) {
    if (state.edited || state.text == text) return;
    emit(state.copyWith(text: text));
  }

  /// The answer changed.
  void textChanged(String text) =>
      emit(state.copyWith(text: text, edited: true, problem: null));

  /// Picks a file from [source]; a cancel changes nothing.
  Future<void> pick(FileSource source) async {
    final f = await _files.pick(source, types: FilePickService.workTypes);
    if (f == null || isClosed) return;
    // A photo's picker name is a uuid: send it as "photo-N.jpg" instead.
    final photos = state.files.where((x) => x.name.startsWith('photo-'));
    final named = source == FileSource.document
        ? f
        : PickedFile(path: f.path, name: 'photo-${photos.length + 1}.jpg');
    emit(state.copyWith(files: [...state.files, named], problem: null));
  }

  /// Drops picked file [index].
  void remove(int index) => emit(
    state.copyWith(files: [...state.files]..removeAt(index), problem: null),
  );

  /// Checks and sends.
  Future<void> submit() async {
    if (state.sending) return;
    final problem = checkHandIn(
      text: state.text,
      sizes: [for (final f in state.files) _sizeOf(f.path)],
    );
    if (problem != null) {
      emit(state.copyWith(problem: problem, failure: null));
      return;
    }
    emit(state.copyWith(sending: true, problem: null, failure: null));
    final r = await _repo.handIn(
      _id,
      userId: _userId,
      text: state.text.trim(),
      files: [for (final f in state.files) (path: f.path, name: f.name)],
    );
    if (isClosed) return;
    r.fold(
      (f) => emit(state.copyWith(sending: false, failure: f)),
      (item) => emit(
        HandInState(
          text: item.submission?.text ?? state.text.trim(),
          sent: item,
          sentSeq: state.sentSeq + 1,
        ),
      ),
    );
  }
}
