import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/core/storage/json_outbox.dart';

typedef _E = ({int key, String body, String? refused});

void main() {
  late Directory dir;
  late JsonOutbox<_E> box;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('outbox');
    box = JsonOutbox<_E>(
      JsonFileCache('drafts', root: () async => dir),
      name: 'test_outbox',
      fromJson: (j) => (
        key: j['key'] as int,
        body: j['body'] as String,
        refused: j['refused'] as String?,
      ),
      toJson: (e) => {'key': e.key, 'body': e.body, 'refused': e.refused},
      keyOf: (e) => e.key,
    );
  });
  tearDown(() => dir.delete(recursive: true));

  test('one entry per key, the newest wins, per user', () async {
    await box.keep((key: 1, body: 'a', refused: null), userId: 7);
    await box.keep((key: 1, body: 'b', refused: null), userId: 7);
    await box.keep((key: 2, body: 'c', refused: null), userId: 7);
    expect([for (final e in await box.all(userId: 7)) e.body], ['b', 'c']);
    expect(await box.all(userId: 8), isEmpty);
    expect((await box.find(2, userId: 7))!.body, 'c');
    await box.drop(1, userId: 7);
    await box.drop(2, userId: 7);
    expect(await box.all(userId: 7), isEmpty);
  });

  test('concurrent writes are queued, none lost', () async {
    await Future.wait([
      for (var i = 0; i < 10; i++)
        box.keep((key: i, body: '$i', refused: null), userId: 1),
    ]);
    expect((await box.all(userId: 1)).length, 10);
  });

  test('an entry an older build wrote in another shape is skipped', () async {
    final file = JsonFileCache('drafts', root: () async => dir);
    await file.write('test_outbox_1', {
      'pending': [
        {'nope': true},
        {'key': 3, 'body': 'ok', 'refused': null},
      ],
    });
    expect([for (final e in await box.all(userId: 1)) e.key], [3]);
  });

  test('flush: taken is dropped, a rule refusal kept and skipped, a lost connection kept', () async {
    for (final k in [1, 2, 3]) {
      await box.keep((key: k, body: '$k', refused: null), userId: 1);
    }
    await box.keep((key: 4, body: '4', refused: 'earlier'), userId: 1);
    final sent = <int>[];
    final r = await box.flush(
      userId: 1,
      runner: SerialRunner(),
      send: (e) async {
        sent.add(e.key);
        return switch (e.key) {
          1 => res.ok<Object?>(null),
          2 => res.fail<Object?>(
            const Failure.validation(code: 'no', message: 'Refused'),
          ),
          _ => res.fail<Object?>(const Failure.noConnection()),
        };
      },
      isRefused: (e) => e.refused != null,
      markRefused: (e, f) => (key: e.key, body: e.body, refused: 'x'),
    );
    expect(sent, [1, 2, 3]); // 4 was refused before: not sent again
    expect(r, (sent: 1, left: 3));
    final left = {for (final e in await box.all(userId: 1)) e.key: e.refused};
    expect(left, {2: 'x', 3: null, 4: 'earlier'});
  });

  test('flush skips an entry the page sent meanwhile', () async {
    await box.keep((key: 1, body: '1', refused: null), userId: 1);
    final runner = SerialRunner();
    // The page's own send is queued first and clears it.
    final page = runner.run(() => box.drop(1, userId: 1));
    final sent = <int>[];
    final r = await box.flush(
      userId: 1,
      runner: runner,
      send: (e) async {
        sent.add(e.key);
        return res.ok<Object?>(null);
      },
      isRefused: (_) => false,
      markRefused: (e, _) => e,
    );
    await page;
    expect(sent, isEmpty);
    expect(r, (sent: 0, left: 0));
  });

  test('a serial runner runs jobs one after another, past a failure', () async {
    final runner = SerialRunner();
    final order = <String>[];
    final a = runner.run(() async {
      order.add('a');
      throw StateError('x');
    });
    final b = runner.run(() async => order.add('b'));
    await expectLater(a, throwsStateError);
    await b;
    expect(order, ['a', 'b']);
  });
}
