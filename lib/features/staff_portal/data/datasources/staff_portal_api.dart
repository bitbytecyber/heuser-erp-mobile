import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/envelope.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/approval_item.dart';
import 'package:heuser_erp_mobile/features/staff_portal/data/models/staff_home.dart';
import 'package:heuser_erp_mobile/features/staff_portal/domain/approval_decision.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_brief.dart';

/// The Staff portal's endpoints: `staff-portal/home|board|approvals/`
/// (`academic_ops/api_staff_portal.py`; the campus is the caller's own when
/// not sent), each approval kind's own decide endpoint, the student search
/// and a student's record.
class StaffPortalApi {
  /// Creates the api.
  StaffPortalApi(this._dio);

  final Dio _dio;

  /// `staff-portal/home/`
  static const home = 'api/v1/staff-portal/home/';

  /// `staff-portal/board/?bucket=&group=&campus=`
  static const board = 'api/v1/staff-portal/board/';

  /// `staff-portal/approvals/`
  static const approvals = 'api/v1/staff-portal/approvals/';

  /// `staff-portal/approvals/tutor/{id}/facts/`
  static String tutorFacts(String id) => '${approvals}tutor/$id/facts/';

  /// `academic-ops/leave-requests/{id}/decide/` `{approve, note}`
  static String decideLeave(String id) =>
      'api/v1/academic-ops/leave-requests/$id/decide/';

  /// `peer-learning/approvals/{id}/decide/` `{approve, note}`
  static String decideTutor(String id) =>
      'api/v1/peer-learning/approvals/$id/decide/';

  /// `crp/appeals/{id}/decide/` `{uphold, decision}`
  static String decideAppeal(String id) => 'api/v1/crp/appeals/$id/decide/';

  /// `leave-requests/{id}/approve|reject/` `{note, force}`
  static String decideStaffLeave(String id, {required bool approve}) =>
      'api/v1/leave-requests/$id/${approve ? 'approve' : 'reject'}/';

  /// `intake/offers/{id}/decide/` `{decision: "approve", note}`
  static String decideOffer(String id) => 'api/v1/intake/offers/$id/decide/';

  /// `intake/offers/{id}/hold/` `{note}` (the reason is required)
  static String holdOffer(String id) => 'api/v1/intake/offers/$id/hold/';

  /// `intake/offers/{offer}/plans/{id}/decide/` `{approve, note}`
  static String decidePlan(int? offer, String id) =>
      'api/v1/intake/offers/$offer/plans/$id/decide/';

  /// `intake/applications/{id}/decide-rejection/` `{confirm, note}`
  static String decideRejection(String id) =>
      'api/v1/intake/applications/$id/decide-rejection/';

  /// `intake/interviewers/{id}/decide/` `{approve, note}`
  static String decideInterviewer(String id) =>
      'api/v1/intake/interviewers/$id/decide/';

  /// `students/summary/?search=`
  static const search = 'api/v1/students/summary/';

  /// `subject-change/counselling/marks/?students=`
  static const marks = 'api/v1/subject-change/counselling/marks/';

  /// `students/{id}/360/`
  static String profile(int id) => 'api/v1/students/$id/360/';

  /// The 360's sections the office view reads.
  static const profileSections = 'overview,profile,discipline,fees';

  /// `academic-ops/students/{id}/attendance/standing/`
  static String standing(int id) =>
      'api/v1/academic-ops/students/$id/attendance/standing/';

  Future<Map<String, dynamic>> _get(
    String path, [
    Map<String, Object?>? query,
  ]) async {
    final r = await _dio.get<Map<String, dynamic>>(
      path,
      queryParameters: query,
    );
    return unwrapEnvelope(r.data);
  }

  /// `GET staff-portal/home/`
  Future<Result<StaffHome>> fetchHome() =>
      safeCall(() async => StaffHome.fromJson(await _get(home)));

  /// `GET staff-portal/board/`
  Future<Result<List<BoardStudent>>> fetchBoard({
    required int? campus,
    required String bucket,
    String? group,
  }) => safeCall(() async {
    final body = await _get(board, {
      'campus': ?campus,
      'bucket': bucket,
      'group': ?group,
    });
    return [
      for (final s in body['students'] as List<dynamic>? ?? const [])
        if (s is Map<String, dynamic>) BoardStudent.fromJson(s),
    ];
  });

  /// `GET staff-portal/approvals/`
  Future<Result<ApprovalsInbox>> fetchApprovals() =>
      safeCall(() async => ApprovalsInbox.fromJson(await _get(approvals)));

  /// `GET staff-portal/approvals/tutor/{id}/facts/`
  Future<Result<TutorFacts>> fetchTutorFacts(String id) =>
      safeCall(() async => TutorFacts.fromJson(await _get(tutorFacts(id))));

  /// Posts [d] on [item] where its kind is decided (the web's endpoints).
  Future<Result<void>> decide(ApprovalItem item, ApprovalDecision d) =>
      safeCall(() async {
        final (String path, Map<String, Object?> body) = switch (item.kind) {
          ApprovalKind.leave => (
            decideLeave(item.id),
            {'approve': d.approve, 'note': d.note},
          ),
          ApprovalKind.tutor => (
            decideTutor(item.id),
            {'approve': d.approve, 'note': d.note},
          ),
          ApprovalKind.crpAppeal => (
            decideAppeal(item.id),
            {'uphold': d.approve, 'decision': d.note},
          ),
          ApprovalKind.admOffer when d.approve => (
            decideOffer(item.id),
            {'decision': 'approve', 'note': d.note},
          ),
          ApprovalKind.admOffer => (holdOffer(item.id), {'note': d.note}),
          ApprovalKind.admPlan => (
            decidePlan(item.offer, item.id),
            {'approve': d.approve, 'note': d.note},
          ),
          ApprovalKind.admRejection => (
            decideRejection(item.id),
            {'confirm': d.approve, 'note': d.note},
          ),
          ApprovalKind.admInterviewer => (
            decideInterviewer(item.id),
            {'approve': d.approve, 'note': d.note},
          ),
          ApprovalKind.staffLeave || ApprovalKind.unknown => (
            decideStaffLeave(item.id, approve: d.approve),
            {'note': d.note, if (d.force) 'force': true},
          ),
        };
        await _dio.post<Object?>(path, data: body);
      });

  /// `GET students/summary/?search=&limit=25`
  Future<Result<List<FoundStudent>>> searchStudents(String query) =>
      safeCall(() async {
        final body = await _get(search, {
          'search': query,
          'limit': 25,
          'ordering': 'person__full_name',
        });
        return [
          for (final s in body['results'] as List<dynamic>? ?? const [])
            if (s is Map<String, dynamic>) FoundStudent.fromJson(s),
        ];
      });

  /// `GET subject-change/counselling/marks/?students=1,2` (bare): which of
  /// [ids] are frozen or flagged, by student ID. Refused for people who may
  /// not read counselling.
  Future<Result<Map<int, ({bool frozen, bool flagged})>>> fetchMarks(
    List<int> ids,
  ) => safeCall(() async {
    final body = await _get(marks, {'students': ids.join(',')});
    return {
      for (final m in body['marks'] as List<dynamic>? ?? const [])
        if (m is Map<String, dynamic>)
          m['student'] as int: (
            frozen: m['frozen'] == true,
            flagged: m['flagged'] == true,
          ),
    };
  });

  /// `GET students/{id}/360/?sections=…` (enveloped).
  Future<Result<StudentBrief>> fetchStudent(int id) => safeCall(
    () async => StudentBrief.fromServer(
      await _get(profile(id), {'sections': profileSections}),
    ),
  );

  /// `GET academic-ops/students/{id}/attendance/standing/` (bare).
  Future<Result<AttendanceStanding>> fetchStanding(int id) => safeCall(
    () async => AttendanceStanding.fromJson(await _get(standing(id))),
  );
}
