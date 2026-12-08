import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_overview.dart';
import 'package:heuser_erp_mobile/features/student/domain/profile_rules.dart';
import 'package:heuser_erp_mobile/features/student/domain/records_repositories.dart';

part 'profile_edit_cubit.freezed.dart';

/// "Edit your details": the form, what is wrong with it (checked here as
/// the web checks it, and as the server answered), and the saved contact.
/// A form with orthogonal fields, so one state class with `copyWith`.
@freezed
abstract class ProfileEditState with _$ProfileEditState {
  /// Creates the state.
  const factory ProfileEditState({
    required ProfileDraft draft,
    @Default(<ProfileField, ProfileProblem>{})
    Map<ProfileField, ProfileProblem> problems,

    /// The server's own words for a field it refused.
    @Default(<ProfileField, String>{}) Map<ProfileField, String> serverErrors,
    @Default(false) bool saving,

    /// A failure that names no field (offline, server error, a message).
    Failure? failure,

    /// Set once saved: the page closes with it.
    ProfileContact? saved,
  }) = _ProfileEditState;
}

/// Edits the student's own profile (`PATCH me/profile/`).
class ProfileEditCubit extends Cubit<ProfileEditState> {
  /// Creates the cubit from the details on file.
  ProfileEditCubit(
    this._repo, {
    required this._userId,
    required ProfileContact contact,
  }) : super(ProfileEditState(draft: draftFrom(contact)));

  final OverviewRepository _repo;
  final int _userId;

  /// A field was edited: its errors go until the next save.
  void changed(ProfileField f, String value) => emit(
    state.copyWith(
      draft: {...state.draft, f: value},
      problems: {...state.problems}..remove(f),
      serverErrors: {...state.serverErrors}..remove(f),
      failure: null,
    ),
  );

  /// Checks the form and, when it passes, saves it. A second tap while
  /// saving is ignored.
  Future<void> save() async {
    if (state.saving) return;
    final problems = validateProfile(state.draft);
    if (problems.isNotEmpty) {
      emit(state.copyWith(problems: problems, serverErrors: {}, failure: null));
      return;
    }
    emit(
      state.copyWith(
        saving: true,
        problems: {},
        serverErrors: {},
        failure: null,
      ),
    );
    final r = await _repo.updateProfile(
      profilePayload(state.draft),
      userId: _userId,
    );
    if (isClosed) return;
    r.fold((f) {
      final fields = <ProfileField, String>{};
      if (f is Validation) {
        for (final e in f.fieldErrors.entries) {
          final field = ProfileField.fromServerKey(e.key);
          if (field != null) fields[field] = e.value;
        }
      }
      emit(
        state.copyWith(
          saving: false,
          serverErrors: fields,
          failure: fields.isEmpty ? f : null,
        ),
      );
    }, (c) => emit(state.copyWith(saving: false, saved: c)));
  }
}
