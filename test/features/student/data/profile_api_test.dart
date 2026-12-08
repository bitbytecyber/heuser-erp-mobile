import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/student/data/datasources/overview_api.dart';
import 'package:heuser_erp_mobile/features/student/data/repositories/records_repositories_impl.dart';
import 'package:heuser_erp_mobile/features/student/domain/profile_rules.dart';

import '../../../helpers/path_adapter.dart';
import '../../../helpers/stub_adapter.dart';
import '../records_fixtures.dart';

void main() {
  late Directory dir;
  late JsonFileCache cache;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('profile');
    cache = JsonFileCache('student', root: () async => dir);
  });
  tearDown(() => dir.delete(recursive: true));

  Dio dio(HttpClientAdapter a) =>
      Dio(BaseOptions(baseUrl: 'https://api.test/'))..httpClientAdapter = a;

  test('names come with the contact details', () {
    final c = contactFixture();
    expect(
      (c.firstName, c.lastName, c.fullName),
      ('Zainab', 'Bukhari', 'Zainab Bukhari'),
    );
  });

  test('PATCH me/profile/ saves and replaces the cached contact', () async {
    final adapter = PathAdapter({
      'GET ${OverviewApi.overview}': StubReply(200, recordsJson('overview')),
      'GET ${OverviewApi.profile}': StubReply(200, recordsJson('me_profile')),
      'PATCH ${OverviewApi.profile}': StubReply(
        200,
        recordsJson('profile_patched'),
      ),
    });
    final repo = OverviewRepositoryImpl(OverviewApi(dio(adapter)), cache);
    await repo.fetch(userId: 1);
    final body = profilePayload(draftFrom(contactFixture()));
    final saved = (await repo.updateProfile(body, userId: 1)).valueOrNull!;
    final patch = adapter.requests.last;
    expect((patch.method, patch.path), ('PATCH', OverviewApi.profile));
    expect(patch.data, body);
    expect(saved.phone, '+923214567890');
    expect((await repo.cached(userId: 1))!.contact, saved);
  });

  test('nested field errors come back per field', () async {
    final adapter = PathAdapter({
      'PATCH ${OverviewApi.profile}': StubReply(
        400,
        recordsJson('profile_error_400'),
      ),
    });
    final repo = OverviewRepositoryImpl(OverviewApi(dio(adapter)), cache);
    final f = (await repo.updateProfile({}, userId: 1)).getLeft().toNullable();
    expect(f, isA<Validation>());
    final errors = (f! as Validation).fieldErrors;
    expect(
      ProfileField.fromServerKey(errors.keys.first),
      ProfileField.lastName,
    );
    expect(errors['person.full_name'], contains('255 characters'));
    expect(await repo.cached(userId: 1), isNull);
  });
}
