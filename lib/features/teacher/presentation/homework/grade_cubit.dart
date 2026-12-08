import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/teacher/data/models/homework_detail.dart';
import 'package:heuser_erp_mobile/features/teacher/domain/teacher_homework_repository.dart';

part 'grade_cubit.freezed.dart';

/// State of [GradeCubit].
@freezed
sealed class GradeState with _$GradeState {
  /// Editing.
  const factory GradeState.idle() = GradeIdle;

  /// Saving.
  const factory GradeState.saving() = GradeSaving;

  /// The server refused or could not be reached; the form keeps its values.
  const factory GradeState.failed(Failure failure) = GradeFailed;

  /// Marked.
  const factory GradeState.done(GradeResult result) = GradeDone;
}

/// Marks one hand-in from the grade sheet. A second tap while saving is
/// ignored (one write per mark).
class GradeCubit extends Cubit<GradeState> {
  /// Creates the cubit.
  GradeCubit(this._repo) : super(const GradeState.idle());

  final TeacherHomeworkRepository _repo;

  /// Saves [marks] (`null` for feedback only) and [feedback] on
  /// [submission].
  Future<void> save(
    String submission, {
    required int? marks,
    required String feedback,
  }) async {
    if (state is GradeSaving) return;
    emit(const GradeState.saving());
    final r = await _repo.grade(submission, marks: marks, feedback: feedback);
    if (isClosed) return;
    emit(r.fold(GradeState.failed, GradeState.done));
  }
}
