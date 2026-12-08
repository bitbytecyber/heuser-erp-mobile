import 'package:heuser_erp_mobile/features/admissions_office/data/models/staff_application.dart';
import 'package:heuser_erp_mobile/features/admissions_office/domain/admissions_repository.dart';
import 'package:heuser_erp_mobile/features/admissions_office/domain/admissions_rules.dart';
import 'package:heuser_erp_mobile/shared/forms/action_cubit.dart';

/// The quick actions on one application: an interview marked attended,
/// no-show or back to booked, and a proposed rejection decided. A
/// rejection decision returns the application ([ActionState.result]); an
/// interview mark returns nothing, and the page reads the application
/// again.
class ApplicationActionsCubit extends ActionCubit<StaffApplication?> {
  /// Creates the cubit.
  ApplicationActionsCubit(this._repo);

  final AdmissionsRepository _repo;

  /// Marks interview [id] with [move].
  Future<bool> moveInterview(int id, InterviewMove move) => run(
    () async =>
        (await _repo.setInterviewState(id, move.state)).map((_) => null),
  );

  /// Confirms or overturns the proposed rejection of [applicationId].
  Future<bool> decideRejection(
    int applicationId, {
    required bool confirm,
    required String note,
  }) => run(
    () => _repo.decideRejection(applicationId, confirm: confirm, note: note),
  );
}
