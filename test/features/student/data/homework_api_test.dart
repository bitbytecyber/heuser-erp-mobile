import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/homework_api.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_homework.dart';

import '../../../helpers/stub_adapter.dart';
import '../homework_fixtures.dart';

/// Answers one canned body as bytes (for downloads).
class _Bytes implements HttpClientAdapter {
  _Bytes(this.status, this.body);
  final int status;
  final List<int> body;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions o,
    Stream<Uint8List>? s,
    Future<void>? c,
  ) async {
    requests.add(o);
    return ResponseBody.fromBytes(
      body,
      status,
      headers: {
        Headers.contentTypeHeader: [
          if (status == 200) 'application/pdf' else Headers.jsonContentType,
        ],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  (HomeworkApi, StubAdapter) api(StubReply reply) {
    final adapter = StubAdapter([reply]);
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = adapter;
    return (HomeworkApi(dio), adapter);
  }

  T value<T>(Result<T> r) => r.getOrElse((f) => throw StateError('$f'));

  test('paths end with a slash', () {
    expect(HomeworkApi.list, 'api/v1/student-portal/homework/');
    expect(HomeworkApi.detail('a1'), 'api/v1/student-portal/homework/a1/');
    expect(
      HomeworkApi.submit('a1'),
      'api/v1/student-portal/homework/a1/submit/',
    );
    expect(HomeworkApi.guidedStudy, 'api/v1/student-portal/guided-study/');
  });

  test('the captured list: subjects and every status', () async {
    final (a, adapter) = api(StubReply(200, homeworkJson('homework_list')));
    final l = value(await a.fetchList());
    expect(adapter.requests.single.path, HomeworkApi.list);
    expect(l.subjects.map((s) => s.code), ['ACC', 'CHE', 'CS', 'MED']);
    expect(l.items, hasLength(14));
    final marked = l.items.firstWhere(
      (i) => i.code == 'CHE' && i.marksObtained != null,
    );
    expect(
      (marked.status, marked.marksObtained, marked.maxMarks),
      (HomeworkStatus.graded, 17, 20),
    );
    expect(l.items.where((i) => i.status == HomeworkStatus.late), hasLength(1));
    expect(l.items.where((i) => i.dueDate == null), hasLength(1));
    expect(l.items.first.isDetail, isFalse);
  });

  test('a detail carries files, the submission and the feedback', () async {
    final (a, adapter) = api(StubReply(200, homeworkJson('homework_marked')));
    final i = value(await a.fetchDetail('x'));
    expect(adapter.requests.single.path, HomeworkApi.detail('x'));
    expect(i.isDetail, isTrue);
    expect(i.submission!.attachments.single.filename, 'titration-results.png');
    expect(i.submission!.feedback, startsWith('Clear method'));
    final files = homeworkFixture('homework_pending_files').attachments;
    expect(files.map((f) => f.filename), [
      'advert-sheet.pdf',
      'advert-stills.png',
    ]);
    expect(files.first.url, contains('/files/'));
    // A late joiner: no row until they hand in.
    expect(homeworkFixture('homework_not_started').submission!.id, isNull);
  });

  test('handing in posts multipart text and repeated attachments', () async {
    final dir = await Directory.systemTemp.createTemp('hw_upload');
    addTearDown(() async {
      try {
        await dir.delete(recursive: true);
      } on FileSystemException {
        // Windows keeps the file open: the stub never reads the upload.
      }
    });
    final f = File('${dir.path}/p.jpg')..writeAsBytesSync([1, 2, 3]);
    final (a, adapter) = api(
      StubReply(200, homeworkJson('homework_submitted')),
    );
    final i = value(
      await a.handIn(
        'x',
        text: 'Answers',
        files: [
          (path: f.path, name: 'photo-1.jpg'),
          (path: f.path, name: 'photo-2.jpg'),
        ],
      ),
    );
    final req = adapter.requests.single;
    expect((req.method, req.path), ('POST', HomeworkApi.submit('x')));
    final form = req.data as FormData;
    expect(form.fields.map((e) => (e.key, e.value)), [('text', 'Answers')]);
    expect(form.files.map((e) => (e.key, e.value.filename)), [
      ('attachments', 'photo-1.jpg'),
      ('attachments', 'photo-2.jpg'),
    ]);
    expect(req.sendTimeout, const Duration(seconds: 60));
    expect(i.status, HomeworkStatus.late);
    expect(i.submission!.attachments.single.filename, 'ws3.jpg');
  });

  test('refusals arrive as validation failures with the server text', () async {
    for (final (name, text) in [
      ('homework_submit_error_empty', 'Provide submission text or a file.'),
      ('homework_submit_error_graded', 'This submission is already graded'),
    ]) {
      final (a, _) = api(StubReply(400, homeworkJson(name)));
      final f = (await a.handIn('x', text: '')).failureOrNull;
      expect(f, isA<Validation>(), reason: name);
      expect((f! as Validation).message, startsWith(text));
    }
    final (a, _) = api(StubReply(404, homeworkJson('homework_not_found')));
    expect((await a.fetchDetail('x')).failureOrNull, isA<NotFound>());
  });

  test('Guided Study: placements, stream and Distinction Track', () async {
    final (a, adapter) = api(StubReply(200, homeworkJson('guided_study')));
    final g = value(await a.fetchGuidedStudy());
    expect(adapter.requests.single.path, HomeworkApi.guidedStudy);
    final p = g.guided.single;
    expect(
      (p.subject, p.stream!.room, p.stream!.takenBy, p.stream!.byPeer),
      ('Chemistry', 'R121', 'Fahad Iqbal', false),
    );
    expect(g.distinction.single.extensionWork, contains('Flask'));
    expect(guidedFixture('guided_study_empty').isEmpty, isTrue);
  });

  test('downloads return bytes; a refusal decodes its JSON body', () async {
    final ok = _Bytes(200, [37, 80, 68, 70]);
    final a = HomeworkApi(Dio()..httpClientAdapter = ok);
    expect(value(await a.download('https://api.test/f/1/')), [37, 80, 68, 70]);
    expect(ok.requests.single.responseType, ResponseType.bytes);
    final refused = _Bytes(403, utf8.encode(jsonEncode({'detail': 'No.'})));
    final b = HomeworkApi(Dio()..httpClientAdapter = refused);
    final f = (await b.download('https://api.test/f/1/')).failureOrNull;
    expect(f, isA<Forbidden>());
    expect((f! as Forbidden).message, 'No.');
  });
}
