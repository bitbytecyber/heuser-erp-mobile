import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';

/// What a tutor does to an approval.
enum ApprovalAction {
  /// Accept an offer.
  accept,

  /// Decline an offer.
  decline,

  /// Withdraw an application or offer.
  withdraw,
}

/// What a student does to a class.
enum ClassAction {
  /// Join as a learner.
  join,

  /// Leave as a learner.
  leave,

  /// Cancel the whole class (the tutor; needs a reason).
  cancel,
}

/// The student's Peer Learning endpoints
/// (`/api/v1/student-portal/peer-learning/…`). Refusals are
/// `400 {code, detail, details}`.
class PeerLearningApi {
  /// Creates the api.
  PeerLearningApi(this._dio);

  final Dio _dio;

  /// `student-portal/peer-learning/`
  static const page = 'api/v1/student-portal/peer-learning/';

  /// `peer-learning/apply/`
  static const apply = '${page}apply/';

  /// `peer-learning/classes/`
  static const classes = '${page}classes/';

  /// `peer-learning/approvals/{id}/{action}/`
  static String approval(int id, ApprovalAction a) =>
      '${page}approvals/$id/${a.name}/';

  /// `peer-learning/classes/{id}/`
  static String classPath(int id) => '$classes$id/';

  /// `peer-learning/classes/{id}/{action}/` (`check` too)
  static String classAction(int id, String action) => '$classes$id/$action/';

  /// `peer-learning/sessions/{id}/cancel/`
  static String cancelSession(int id) => '${page}sessions/$id/cancel/';

  /// `GET peer-learning/`
  Future<Result<StudentPeer>> fetch() => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(page);
    return StudentPeer.fromJson(r.data!);
  });

  /// `POST apply/ {course, note}`
  Future<Result<TutorApprovalRow>> applyToTutor(int course, String note) =>
      safeCall(() async {
        final r = await _dio.post<Map<String, dynamic>>(
          apply,
          data: {'course': course, 'note': note},
        );
        return TutorApprovalRow.fromJson(r.data!);
      });

  /// `POST approvals/{id}/{accept|decline|withdraw}/`
  Future<Result<TutorApprovalRow>> actOnApproval(int id, ApprovalAction a) =>
      safeCall(() async {
        final r = await _dio.post<Map<String, dynamic>>(approval(id, a));
        return TutorApprovalRow.fromJson(r.data!);
      });

  /// `POST classes/`: a tutor's new class (one date, or weekly to [until]).
  Future<Result<PeerClassRow>> createClass({
    required int approval,
    required String title,
    required int period,
    required int room,
    required String startsOn,
    required int capacity,
    String? until,
  }) => safeCall(() async {
    final r = await _dio.post<Map<String, dynamic>>(
      classes,
      data: {
        'approval': approval,
        'title': title,
        'period': period,
        'room': room,
        'starts_on': startsOn,
        'until': ?until,
        'capacity': capacity,
      },
    );
    return PeerClassRow.fromJson(r.data!);
  });

  /// `PATCH classes/{id}/ {title?, capacity?, room?}`
  Future<Result<PeerClassRow>> editClass(
    int id, {
    String? title,
    int? capacity,
    int? room,
  }) => safeCall(() async {
    final r = await _dio.patch<Map<String, dynamic>>(
      classPath(id),
      data: {'title': ?title, 'capacity': ?capacity, 'room': ?room},
    );
    return PeerClassRow.fromJson(r.data!);
  });

  /// `GET classes/{id}/check/`
  Future<Result<PeerCheck>> checkClass(int id) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(classAction(id, 'check'));
    return PeerCheck.fromJson(r.data!);
  });

  /// `POST classes/{id}/{join|leave|cancel}/` (cancel: `{reason}`).
  Future<Result<PeerClassRow>> actOnClass(
    int id,
    ClassAction a, {
    String reason = '',
  }) => safeCall(() async {
    final r = await _dio.post<Map<String, dynamic>>(
      classAction(id, a.name),
      data: {if (a == ClassAction.cancel) 'reason': reason},
    );
    return PeerClassRow.fromJson(r.data!);
  });

  /// `POST sessions/{id}/cancel/ {reason}`
  Future<Result<PeerSessionRow>> cancelOneSession(int id, String reason) =>
      safeCall(() async {
        final r = await _dio.post<Map<String, dynamic>>(
          cancelSession(id),
          data: {'reason': reason},
        );
        return PeerSessionRow.fromJson(r.data!);
      });
}
