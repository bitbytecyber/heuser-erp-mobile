import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:heuser_erp_mobile/core/network/multipart.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/network/safe_call.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_meeting.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_overview.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_records.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_status.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_step.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_today.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/datasources/attendance_api.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_month.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/attendance_standing.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_results.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/subject_history.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/timetable_week.dart';

/// The parent portal (`/api/v1/parent-portal/`, `assessment_ops/api_parent.py`).
/// Every `child/{id}/…` answers `404` for a student who is not one of the
/// Guardian's Wards (or whose access has closed), so ids cannot be probed.
/// The Ward payloads reuse the student portal's shapes, as guardians see
/// them (parent-level steps only, marks translated).
class ParentApi {
  /// Creates the api.
  ParentApi(this._dio);

  final Dio _dio;

  /// `parent-portal/`
  static const base = 'api/v1/parent-portal/';

  /// `parent-portal/children/`
  static const children = '${base}children/';

  /// `parent-portal/child/{id}/`
  static String child(int ward) => '${base}child/$ward/';

  /// `child/{id}/overview/`
  static String overview(int ward) => '${child(ward)}overview/';

  /// `child/{id}/status/`
  static String status(int ward) => '${child(ward)}status/';

  /// `child/{id}/attendance/standing/`
  static String standing(int ward) => '${child(ward)}attendance/standing/';

  /// `child/{id}/attendance/calendar/` (`?month=YYYY-MM`)
  static String calendar(int ward) => '${child(ward)}attendance/calendar/';

  /// `child/{id}/attendance/subject/{course}/`
  static String subject(int ward, int course) =>
      '${child(ward)}attendance/subject/$course/';

  /// `child/{id}/steps/`
  static String steps(int ward) => '${child(ward)}steps/';

  /// `child/{id}/today/`
  static String today(int ward) => '${child(ward)}today/';

  /// `child/{id}/timetable/` (`?week=YYYY-MM-DD`)
  static String timetable(int ward) => '${child(ward)}timetable/';

  /// `child/{id}/results/`
  static String results(int ward) => '${child(ward)}results/';

  /// `child/{id}/meetings/`
  static String meetings(int ward) => '${child(ward)}meetings/';

  /// `child/{id}/leave/`
  static String leave(int ward) => '${child(ward)}leave/';

  /// `child/{id}/leave/{pk}/withdraw/`
  static String withdraw(int ward, int id) => '${leave(ward)}$id/withdraw/';

  /// `child/{id}/absences/{case}/documents/`
  static String absenceDocuments(int ward, int absence) =>
      '${child(ward)}absences/$absence/documents/';

  /// `child/{id}/reports/`
  static String reports(int ward) => '${child(ward)}reports/';

  /// `child/{id}/reports/{pk}/pdf/`
  static String reportPdf(int ward, int id) => '${reports(ward)}$id/pdf/';

  /// `child/{id}/appeals/`
  static String appeals(int ward) => '${child(ward)}appeals/';

  /// `child/{id}/subject-changes/`
  static String subjectChanges(int ward) => '${child(ward)}subject-changes/';

  Future<Result<T>> _get<T>(
    String path,
    T Function(Map<String, dynamic>) parse, {
    Map<String, dynamic>? query,
  }) => safeCall(() async {
    final r = await _dio.get<Map<String, dynamic>>(
      path,
      queryParameters: query,
    );
    return parse(r.data!);
  });

  /// `GET children/`
  Future<Result<WardList>> fetchWards() => _get(children, WardList.fromJson);

  /// `GET overview/`
  Future<Result<WardOverview>> fetchOverview(int ward) =>
      _get(overview(ward), WardOverview.fromJson);

  /// `GET status/`
  Future<Result<WardStatus>> fetchStatus(int ward) =>
      _get(status(ward), WardStatus.fromJson);

  /// `GET attendance/standing/` (`404` with no programme this year).
  Future<Result<AttendanceStanding>> fetchStanding(int ward) =>
      _get(standing(ward), AttendanceStanding.fromJson);

  /// `GET attendance/calendar/?month=`
  Future<Result<AttendanceMonth>> fetchMonth(int ward, DateTime month) => _get(
    calendar(ward),
    AttendanceMonth.fromJson,
    query: {'month': AttendanceApi.monthKey(month)},
  );

  /// `GET attendance/subject/{course}/`
  Future<Result<SubjectHistory>> fetchSubject(int ward, int course) =>
      _get(subject(ward, course), SubjectHistory.fromJson);

  /// `GET steps/`
  Future<Result<WardSteps>> fetchSteps(int ward) =>
      _get(steps(ward), WardSteps.fromJson);

  /// `GET today/`
  Future<Result<WardToday>> fetchToday(int ward) =>
      _get(today(ward), WardToday.fromJson);

  /// `GET timetable/?week=` (any day of the week).
  Future<Result<TimetableWeek>> fetchWeek(int ward, DateTime day) => _get(
    timetable(ward),
    TimetableWeek.fromJson,
    query: {'week': isoDay(day)},
  );

  /// `GET results/`
  Future<Result<StudentResults>> fetchResults(int ward) =>
      _get(results(ward), StudentResults.fromJson);

  /// `GET meetings/`
  Future<Result<WardMeetings>> fetchMeetings(int ward) =>
      _get(meetings(ward), WardMeetings.fromJson);

  /// `GET leave/`
  Future<Result<StudentLeave>> fetchLeave(int ward) =>
      _get(leave(ward), StudentLeave.fromJson);

  /// `POST leave/` (multipart): from tomorrow on, a reason, an optional
  /// document under 5 MB. A refusal is `400 {code, detail, details}`.
  Future<Result<LeaveRow>> submitLeave(
    int ward, {
    required DateTime start,
    required DateTime end,
    required String reason,
    String? filePath,
    String? fileName,
  }) => safeCall(() async {
    final form = FormData.fromMap({
      'start_date': isoDay(start),
      'end_date': isoDay(end),
      'reason': reason,
      if (filePath != null)
        'document': await MultipartFile.fromFile(filePath, filename: fileName),
    });
    final r = await _dio.post<Map<String, dynamic>>(
      leave(ward),
      data: form,
      options: uploadOptions(),
    );
    return LeaveRow.fromJson(r.data!);
  });

  /// `POST leave/{pk}/withdraw/` while pending.
  Future<Result<LeaveRow>> withdrawLeave(int ward, int id) =>
      safeCall(() async {
        final r = await _dio.post<Map<String, dynamic>>(withdraw(ward, id));
        return LeaveRow.fromJson(r.data!);
      });

  /// `POST absences/{case}/documents/` (multipart `document`): the absence
  /// as it now stands.
  Future<Result<AbsenceRow>> sendAbsenceDocument(
    int ward,
    int absence, {
    required String filePath,
    required String fileName,
  }) => safeCall(() async {
    final form = FormData.fromMap({
      'document': await MultipartFile.fromFile(filePath, filename: fileName),
    });
    final r = await _dio.post<Map<String, dynamic>>(
      absenceDocuments(ward, absence),
      data: form,
      options: uploadOptions(),
    );
    return AbsenceRow.fromJson(r.data!);
  });

  /// `GET reports/`
  Future<Result<WardReports>> fetchReports(int ward) =>
      _get(reports(ward), WardReports.fromJson);

  /// `GET reports/{pk}/pdf/`: `403` with the finance lock's own text while
  /// fees are not cleared.
  Future<Result<Uint8List>> fetchReportPdf(int ward, int id) =>
      safeCall(() => getBytes(_dio, reportPdf(ward, id)));

  /// `GET appeals/`
  Future<Result<WardAppeals>> fetchAppeals(int ward) =>
      _get(appeals(ward), WardAppeals.fromJson);

  /// `GET subject-changes/`
  Future<Result<WardSubjectChanges>> fetchSubjectChanges(int ward) =>
      _get(subjectChanges(ward), WardSubjectChanges.fromJson);

  /// `YYYY-MM-DD` of [d].
  static String isoDay(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';
}
