import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart' hide fail;
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/announcements/data/datasources/announcements_api.dart';

import '../../../helpers/path_adapter.dart';
import '../../../helpers/stub_adapter.dart';
import '../announcements_fixtures.dart';

void main() {
  (AnnouncementsApi, PathAdapter) api(Map<String, StubReply> replies) {
    final a = PathAdapter(replies);
    final d = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = a;
    return (AnnouncementsApi(d), a);
  }

  test('paths end with a slash', () {
    for (final p in [
      AnnouncementsApi.list,
      AnnouncementsApi.one(1),
      AnnouncementsApi.publishPath(1),
      AnnouncementsApi.previewPath,
      AnnouncementsApi.rolesPath,
      AnnouncementsApi.peoplePath,
    ]) {
      expect(p.startsWith('api/v1/'), isTrue, reason: p);
      expect(p.endsWith('/'), isTrue, reason: p);
    }
  });

  test('reads parse the captured bodies', () async {
    final (c, a) = api({
      'GET ${AnnouncementsApi.list}': StubReply(200, announcementsJson('list')),
      'GET ${AnnouncementsApi.one(1)}': StubReply(
        200,
        announcementsJson('detail'),
      ),
      AnnouncementsApi.previewPath: StubReply(
        200,
        announcementsJson('preview'),
      ),
      AnnouncementsApi.rolesPath: StubReply(200, announcementsJson('roles')),
      AnnouncementsApi.peoplePath: StubReply(
        200,
        announcementsJson('users_search'),
      ),
    });
    final page = (await c.fetchList('draft', 20)).valueOrNull!;
    expect(page.count, 2);
    expect(page.results.map((x) => x.status), ['draft', 'published']);
    expect(a.requests.last.queryParameters, {
      'status': 'draft',
      'ordering': '-created_at',
      'limit': 20,
      'offset': 20,
    });
    final one = (await c.fetchOne(1)).valueOrNull!;
    expect(one.title, 'Staff meeting moved to Thursday');
    expect(one.priority, 'high');
    expect(one.createdBy!.name, 'Bilal Zindani');
    expect(one.audienceSummary!.items.single.label, '1 person');
    expect(one.attachments.single.originalFilename, 'Term plan template.pdf');
    final p = (await c.preview({'combinator': 'OR', 'clauses': <Object>[]}))
        .valueOrNull!;
    expect(p.count, 1);
    expect(p.sampleUsers.single.displayName, 'Bilal Zindani');
    final roles = (await c.roles()).valueOrNull!;
    expect(roles, hasLength(44));
    expect(roles.first.name, 'Academic Coordinator');
    expect(a.requests.last.queryParameters, {'ordering': 'name', 'limit': 100});
    final people = (await c.people('asma')).valueOrNull!;
    expect(people.single.fullname, 'Asma Abbas');
  });

  test(
    'writes: a new draft POSTs, a saved one PATCHes, send publishes now',
    () async {
      final detail = announcementsJson('detail');
      final (c, a) = api({
        'POST ${AnnouncementsApi.list}': StubReply(201, detail),
        'PATCH ${AnnouncementsApi.one(1)}': StubReply(200, detail),
        'POST ${AnnouncementsApi.publishPath(1)}': StubReply(200, detail),
      });
      expect((await c.save({'title': 'T'})).isRight(), isTrue);
      expect(a.requests.last.method, 'POST');
      expect(a.requests.last.data, {'title': 'T'});
      expect((await c.save({'title': 'U'}, id: 1)).isRight(), isTrue);
      expect(a.requests.last.method, 'PATCH');
      expect((await c.publish(1)).valueOrNull!.id, 1);
      expect(a.requests.last.data, <String, Object?>{});
    },
  );

  test('a refusal comes back as a failure', () async {
    final (c, _) = api({
      AnnouncementsApi.list: const StubReply(403, {'detail': 'no'}),
    });
    expect((await c.fetchList(null, 0)).failureOrNull, isA<Forbidden>());
  });
}
