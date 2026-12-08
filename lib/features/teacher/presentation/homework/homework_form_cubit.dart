import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/files/file_pick_service.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/teacher_homework.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/homework_form_rules.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/teacher_homework_repository.dart';

part 'homework_form_cubit.freezed.dart';

/// State of [HomeworkFormCubit]: a form, so one class with `copyWith`.
@freezed
abstract class HomeworkFormState with _$HomeworkFormState {
  /// Creates the state.
  const factory HomeworkFormState({
    int? group,
    @Default('homework') String type,
    @Default('') String title,
    @Default('') String description,
    DateTime? due,
    @Default('') String maxMarks,
    @Default(<PickedFile>[]) List<PickedFile> files,

    /// Problems shown once Set was pressed.
    @Default(<HomeworkFormProblem>{}) Set<HomeworkFormProblem> problems,
    @Default(false) bool sending,
    Failure? failure,
    TeacherHomework? created,
  }) = _HomeworkFormState;
}

/// "Set homework": the fields, files from the camera, photos or documents,
/// and one send (a second tap while sending is ignored; a failure keeps the
/// form for another go).
class HomeworkFormCubit extends Cubit<HomeworkFormState> {
  /// Creates the cubit; [group] preselects a class.
  HomeworkFormCubit(this._repo, this._files, {int? group})
    : super(HomeworkFormState(group: group));

  final TeacherHomeworkRepository _repo;
  final FilePickService _files;

  /// Edits a field.
  void edit(HomeworkFormState Function(HomeworkFormState s) change) {
    final next = change(state);
    emit(
      next.copyWith(
        problems: state.problems.isEmpty ? const {} : _problems(next),
        failure: null,
      ),
    );
  }

  Set<HomeworkFormProblem> _problems(HomeworkFormState s) =>
      homeworkFormProblems(
        group: s.group,
        title: s.title,
        maxMarks: s.maxMarks,
      );

  /// Adds a file from [source]; a cancel changes nothing.
  Future<void> pick(FileSource source) async {
    final f = await _files.pick(source, types: FilePickService.workTypes);
    if (f == null || isClosed) return;
    // A photo's picker name is a uuid: send it as "photo-N.jpg" instead.
    final photos = state.files.where((x) => x.name.startsWith('photo-'));
    final named = source == FileSource.document
        ? f
        : PickedFile(path: f.path, name: 'photo-${photos.length + 1}.jpg');
    emit(state.copyWith(files: [...state.files, named]));
  }

  /// Drops file [index].
  void remove(int index) =>
      emit(state.copyWith(files: [...state.files]..removeAt(index)));

  /// Checks and sets the homework.
  Future<void> submit() async {
    if (state.sending) return;
    final problems = _problems(state);
    if (problems.isNotEmpty) {
      emit(state.copyWith(problems: problems));
      return;
    }
    emit(state.copyWith(sending: true, failure: null, problems: const {}));
    final m = state.maxMarks.trim();
    final r = await _repo.create((
      group: state.group!,
      title: state.title.trim(),
      description: state.description.trim(),
      type: state.type,
      due: state.due,
      maxMarks: m.isEmpty ? null : int.parse(m),
      files: [for (final f in state.files) (path: f.path, name: f.name)],
    ));
    if (isClosed) return;
    emit(
      r.fold(
        (f) => state.copyWith(sending: false, failure: f),
        (h) => state.copyWith(sending: false, created: h),
      ),
    );
  }
}
