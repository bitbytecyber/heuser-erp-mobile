import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/datasources/student_api.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_results.dart';

import '../../../helpers/stub_adapter.dart';
import '../student_fixtures.dart';

void main() {
  (StudentApi, StubAdapter) api(StubReply reply) {
    final adapter = StubAdapter([reply]);
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = adapter;
    return (StudentApi(dio), adapter);
  }

  T value<T>(Result<T> r) => r.getOrElse((f) => throw StateError('$f'));

  test('paths end with a slash', () {
    for (final p in [
      StudentApi.timetable,
      StudentApi.results,
      StudentApi.reports,
      StudentApi.downloads,
      StudentApi.transcriptPdf,
      StudentApi.reportPdf(7),
    ]) {
      expect(p, startsWith('api/v1/student-portal/'));
      expect(p, endsWith('/'));
    }
    expect(StudentApi.reportPdf(7), 'api/v1/student-portal/reports/7/pdf/');
  });

  test('timetable: GET with ?week= and the captured week parses', () async {
    final (a, adapter) = api(StubReply(200, fixtureJson('timetable')));
    final w = value(await a.fetchWeek(DateTime(2026, 11, 25)));
    final req = adapter.requests.single;
    expect((req.method, req.path), ('GET', 'api/v1/student-portal/timetable/'));
    expect(req.queryParameters, {'week': '2026-11-25'});
    expect(w.weekOf, '2026-11-23');
    expect(w.classes, hasLength(20));
    final first = w.classes.first;
    expect(
      (first.subject, first.room, first.teacher, first.group),
      ('Computer Science', 'R103', 'Zafar Ali Khan', 'A2 CS – Zafar Ali Khan'),
    );
    expect(first.start, DateTime(2026, 11, 23, 10));
  });

  test('results: marks and upcoming parse', () async {
    final (a, adapter) = api(StubReply(200, fixtureJson('results')));
    final r = value(await a.fetchResults());
    expect(adapter.requests.single.path, StudentApi.results);
    expect(r.marks, hasLength(3));
    final m = r.marks.first;
    expect(
      (m.subject, m.state, m.marks, m.maxMarks, m.percent, m.raised),
      ('Physics', MarkState.sat, 47.0, 50.0, 94.0, false),
    );
    expect(r.upcoming.single.subject, 'Business Studies');
    expect(r.upcoming.single.seat, isNull);
    expect(r.promotion, isNull);
  });

  test('an unknown mark state is kept as unknown', () {
    final m = MarkRow.fromJson({'state': 'future_state', 'marks': 3});
    expect(m.state, MarkState.unknown);
  });

  test('reports: the list parses', () async {
    final (a, adapter) = api(StubReply(200, fixtureJson('reports')));
    final list = value(await a.fetchReports());
    expect(adapter.requests.single.path, StudentApi.reports);
    expect(list.map((r) => (r.id, r.kind, r.title)), [
      (2593, 'cycle', 'Cycle 1 report'),
      (1186, 'monthly', 'Monthly statement'),
    ]);
    expect(list.last.period, 'October 2026');
  });

  test('downloads: the lock parses', () async {
    final (a, _) = api(StubReply(200, fixtureJson('downloads')));
    final d = value(await a.fetchDownloads());
    expect((d.downloads, d.message), (true, null));
  });

  test('a report PDF comes back as bytes', () async {
    final (a, adapter) = api(const StubReply(200, {'pdf': 'bytes'}));
    final bytes = value(await a.fetchReportPdf(2593));
    expect(adapter.requests.single.path, StudentApi.reportPdf(2593));
    expect(adapter.requests.single.responseType, ResponseType.bytes);
    expect(bytes, isNotEmpty);
  });

  test('the finance lock (403) arrives with its official text', () async {
    final (a, _) = api(
      const StubReply(403, {
        'code': 'finance_not_cleared',
        'detail': financeLockMessage,
        'details': <String, Object?>{},
      }),
    );
    final report = await a.fetchReportPdf(2593);
    expect(
      report.failureOrNull,
      const Failure.forbidden(message: financeLockMessage),
    );
    final (b, adapter) = api(
      const StubReply(403, {'code': 'finance_not_cleared', 'detail': 'x'}),
    );
    expect((await b.fetchTranscriptPdf()).failureOrNull, isA<Forbidden>());
    expect(adapter.requests.single.path, StudentApi.transcriptPdf);
  });

  test(
    'the captured transcript is a JSON object (PDF is what the app opens)',
    () {
      final json = fixtureJson('transcript')! as Map<String, dynamic>;
      expect((json['student'] as Map)['std_id'], '2025000327');
    },
  );
}
