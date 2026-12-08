import 'dart:async';

import 'package:fpdart/fpdart.dart' show Left, Right;
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';

/// Writes kept on the phone until the server has taken them (a register's
/// marks, a sitting's scores): one JSON file per user in the drafts folder
/// (`{name}_{userId}` → `{"pending": [...]}`), one entry per key, wiped on
/// sign-out. Every change runs through one queue, so two writers (the open
/// page and the shell's sync) never lose each other's entries.
class JsonOutbox<T> {
  /// Creates the outbox named [name] over [_file].
  JsonOutbox(
    this._file, {
    required this.name,
    required this.fromJson,
    required this.toJson,
    required this.keyOf,
  });

  final JsonFileCache _file;

  /// The file's name before the user id (`register_outbox`).
  final String name;

  /// Parses one entry.
  final T Function(Map<String, dynamic>) fromJson;

  /// Writes one entry.
  final Map<String, dynamic> Function(T) toJson;

  /// The entry's key: one entry per key (the newest wins).
  final Object Function(T) keyOf;

  Future<void> _queue = Future<void>.value();

  String _key(int userId) => '${name}_$userId';

  /// Every entry waiting for [userId]; entries an older build wrote in
  /// another shape are skipped.
  Future<List<T>> all({required int userId}) async {
    final rows = (await _file.read(_key(userId)))?['pending'];
    if (rows is! List) return <T>[];
    return [
      for (final r in rows)
        if (_parse(r) case final T e) e,
    ];
  }

  T? _parse(Object? raw) {
    try {
      return fromJson(Map<String, dynamic>.from(raw! as Map));
    } on Object {
      return null;
    }
  }

  /// The entry under [key], or `null`.
  Future<T?> find(Object key, {required int userId}) async =>
      (await all(userId: userId)).where((e) => keyOf(e) == key).firstOrNull;

  /// Keeps [entry], replacing any older one with the same key.
  Future<void> keep(T entry, {required int userId}) => _edit(
    userId,
    (all) => [
      for (final e in all)
        if (keyOf(e) != keyOf(entry)) e,
      entry,
    ],
  );

  /// Drops the entry under [key].
  Future<void> drop(Object key, {required int userId}) => _edit(
    userId,
    (all) => [
      for (final e in all)
        if (keyOf(e) != key) e,
    ],
  );

  /// Sends every entry through [runner] (one send at a time, shared with
  /// the open page): an entry the server took is dropped; one it refused by
  /// a rule is kept, marked by [markRefused], and skipped from then on
  /// ([isRefused]) until the page that owns it sends it again; a transient
  /// failure keeps it as it was. Each entry is read again inside the queue,
  /// so one the page already sent is not sent twice.
  Future<({int sent, int left})> flush({
    required int userId,
    required SerialRunner runner,
    required Future<Result<Object?>> Function(T) send,
    required bool Function(T) isRefused,
    required T Function(T, Failure) markRefused,
  }) async {
    var sent = 0;
    var left = 0;
    for (final queued in await all(userId: userId)) {
      if (isRefused(queued)) {
        left++;
        continue;
      }
      final took = await runner.run<bool?>(() async {
        final e = await find(keyOf(queued), userId: userId);
        if (e == null || isRefused(e)) return null;
        switch (await send(e)) {
          case Right():
            await drop(keyOf(e), userId: userId);
            return true;
          case Left(value: final f) when f.isTransient:
            return false;
          case Left(value: final f):
            await keep(markRefused(e, f), userId: userId);
            return false;
        }
      });
      if (took ?? false) {
        sent++;
      } else if (took != null) {
        left++;
      }
    }
    return (sent: sent, left: left);
  }

  Future<void> _edit(int userId, List<T> Function(List<T>) change) {
    final run = _queue.then((_) async {
      final next = change(await all(userId: userId));
      await (next.isEmpty
          ? _file.remove(_key(userId))
          : _file.write(_key(userId), {
              'pending': [for (final e in next) toJson(e)],
            }));
    });
    _queue = run.catchError((Object _) {});
    return run;
  }
}

/// Runs async jobs one after another: a send to the server never overlaps
/// another for the same outbox (the open page and the shell's sync both
/// send).
class SerialRunner {
  Future<Object?> _tail = Future<Object?>.value();

  /// Runs [job] after every job queued before it.
  Future<R> run<R>(Future<R> Function() job) {
    final next = _tail.then((_) => job());
    _tail = next.then<Object?>((_) => null, onError: (Object _) => null);
    return next;
  }
}
