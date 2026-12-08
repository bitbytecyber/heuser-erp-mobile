import 'dart:collection';
import 'dart:convert';

/// Keeps a route's `extra` as the object that was pushed.
///
/// go_router stores each route's extra with its route information and reads
/// it back when the platform restores the route (Android recreating the
/// activity after a text-size or other configuration change). Without a codec
/// it round-trips the extra through JSON, so a page typed for a model got a
/// `Map` (or `null` for a model without `toJson`) and its route crashed on
/// the cast.
///
/// The app is still running when that happens, so this codec stores the
/// object in memory and hands back a key; reading the key returns the same
/// object. The store keeps the most recently used [capacity] extras, which is
/// far more than any navigation stack holds. A key it no longer has reads as
/// `null`, as it would after the app restarted.
class InMemoryExtraCodec extends Codec<Object?, Object?> {
  /// Creates a codec that keeps up to [capacity] extras.
  InMemoryExtraCodec({this.capacity = 64});

  /// How many extras are kept.
  final int capacity;

  final LinkedHashMap<int, Object> _store = LinkedHashMap<int, Object>();
  int _next = 0;

  @override
  Converter<Object?, Object?> get encoder => _Encoder(this);

  @override
  Converter<Object?, Object?> get decoder => _Decoder(this);

  int _keep(Object extra) {
    int? key;
    for (final entry in _store.entries) {
      if (identical(entry.value, extra)) {
        key = entry.key;
        break;
      }
    }
    key ??= _next++;
    // Re-inserting moves the entry to the newest end.
    _store
      ..remove(key)
      ..[key] = extra;
    while (_store.length > capacity) {
      _store.remove(_store.keys.first);
    }
    return key;
  }

  Object? _find(Object? key) => key is int ? _store[key] : null;
}

class _Encoder extends Converter<Object?, Object?> {
  const _Encoder(this._codec);

  final InMemoryExtraCodec _codec;

  @override
  Object? convert(Object? input) => input == null ? null : _codec._keep(input);
}

class _Decoder extends Converter<Object?, Object?> {
  const _Decoder(this._codec);

  final InMemoryExtraCodec _codec;

  @override
  Object? convert(Object? input) => _codec._find(input);
}
