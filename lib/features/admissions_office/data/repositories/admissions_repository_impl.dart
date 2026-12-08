import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/cached_reads.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/datasources/admissions_api.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/models/office_rows.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/models/staff_application.dart';
import 'package:heuser_erp_mobile/features/admissions_office/domain/admissions_repository.dart';

String _key(int userId, String what) => 'adm_${userId}_$what';

AdmissionsDay _dayFrom(Map<String, dynamic> j) => (
  sessions: [
    for (final e in j['sessions'] as List? ?? const [])
      OfficeSession.fromJson(e as Map<String, dynamic>),
  ],
  approvals: j['approvals'] == null
      ? null
      : AdmissionsApprovals.fromJson(j['approvals'] as Map<String, dynamic>),
);

Map<String, dynamic> _dayTo(AdmissionsDay d) => {
  'sessions': [for (final s in d.sessions) s.toJson()],
  'approvals': d.approvals?.toJson(),
};

/// [AdmissionsRepository] over [AdmissionsApi]: the day and each
/// application opened are cached per user; the list and actions are live.
class AdmissionsRepositoryImpl implements AdmissionsRepository {
  /// Creates the repository.
  AdmissionsRepositoryImpl(this._api, this._cached);

  final AdmissionsApi _api;
  final CachedReads _cached;

  @override
  Future<AdmissionsDay?> cachedDay({required int userId}) =>
      _cached.read(_key(userId, 'day'), _dayFrom);

  @override
  Future<Result<AdmissionsDay>> fetchDay({
    required int userId,
    required String day,
    required bool withApprovals,
  }) => _cached.fetch(_key(userId, 'day'), () async {
    final (sessions, approvals) = await (
      _api.fetchSessions(day),
      withApprovals
          ? _api.fetchApprovals()
          : Future.value(ok<AdmissionsApprovals?>(null)),
    ).wait;
    return sessions.flatMap<AdmissionsDay>(
      (s) => approvals.map((a) => (sessions: s, approvals: a)),
    );
  }, _dayTo);

  @override
  Future<Result<ApplicationRowsPage>> fetchApplications({
    String query = '',
    String? status,
    int offset = 0,
  }) => _api.fetchApplications(
    query: query.trim(),
    status: status,
    offset: offset,
  );

  @override
  Future<StaffApplication?> cachedApplication(int id, {required int userId}) =>
      _cached.read(_key(userId, 'app_$id'), StaffApplication.fromJson);

  @override
  Future<Result<StaffApplication>> fetchApplication(
    int id, {
    required int userId,
  }) => _cached.fetch(
    _key(userId, 'app_$id'),
    () => _api.fetchApplication(id),
    (v) => v.toJson(),
  );

  @override
  Future<Result<void>> setInterviewState(int interviewId, String state) =>
      _api.setInterviewState(interviewId, state);

  @override
  Future<Result<StaffApplication>> decideRejection(
    int applicationId, {
    required bool confirm,
    required String note,
  }) => _api.decideRejection(applicationId, confirm: confirm, note: note);
}
