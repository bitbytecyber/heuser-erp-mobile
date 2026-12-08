import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/features/me/data/me_api.dart';

import '../../helpers/stub_adapter.dart';

void main() {
  test('profile: {user, person, guardian} becomes the account', () async {
    final adapter = StubAdapter([
      const StubReply(200, {
        'user': {
          'id': 12,
          'email': 'sara.family@example.test',
          'first_name': 'Sara',
          'last_name': 'Ahmed',
          'username': 'sara.family@example.test',
        },
        'person': {'full_name': 'Sara Ahmed Khan'},
        'guardian': null,
      }),
    ]);
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test/'))
      ..httpClientAdapter = adapter;

    final user = (await MeApi(
      dio,
    ).fetchProfile()).getOrElse((f) => throw StateError('$f'));

    expect(adapter.requests.single.path, MeApi.profile);
    expect((user.id, user.email), (12, 'sara.family@example.test'));
    expect(user.displayName, 'Sara Ahmed Khan');
  });
}
