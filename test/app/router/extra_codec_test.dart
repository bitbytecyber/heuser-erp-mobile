import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:heuser_erp_mobile/app/router/extra_codec.dart';

/// A model like the app's freezed ones: it has `toJson`, so go_router's
/// default JSON round trip turns it into a map.
class _Album {
  const _Album(this.title);

  final String title;

  Map<String, dynamic> toJson() => {'title': title};
}

GoRouter _router({Codec<Object?, Object?>? codec}) => GoRouter(
  initialLocation: '/',
  extraCodec: codec,
  routes: [
    GoRoute(path: '/', builder: (_, _) => const Text('home')),
    GoRoute(
      path: '/album',
      // The generated typed routes cast the same way.
      builder: (_, state) => Text((state.extra! as _Album).title),
    ),
  ],
);

/// Opens the album, then restores the route the way the platform does after
/// a configuration change: from the route information go_router reported.
Future<void> _openAndRestore(WidgetTester t, GoRouter router) async {
  await t.pumpWidget(
    WidgetsApp.router(routerConfig: router, color: const Color(0xFF000000)),
  );
  unawaited(router.push<void>('/album', extra: const _Album('Sports day')));
  await t.pumpAndSettle();
  expect(find.text('Sports day'), findsOneWidget);

  final parser = router.routeInformationParser;
  final reported = parser.restoreRouteInformation(
    router.routerDelegate.currentConfiguration,
  )!;
  final context = t.element(find.text('Sports day'));
  final restored = await parser.parseRouteInformationWithDependencies(
    RouteInformation(uri: reported.uri, state: reported.state),
    context,
  );
  await router.routerDelegate.setNewRoutePath(restored);
  await t.pumpAndSettle();
}

void main() {
  testWidgets('without the codec a restored route gets a map and crashes', (
    t,
  ) async {
    await _openAndRestore(t, _router());
    expect(
      t.takeException(),
      isA<TypeError>().having(
        (e) => e.toString(),
        'message',
        contains("is not a subtype of type '_Album'"),
      ),
    );
  });

  testWidgets('with the codec a restored route gets the object pushed', (
    t,
  ) async {
    await _openAndRestore(t, _router(codec: InMemoryExtraCodec()));
    expect(t.takeException(), isNull);
    expect(find.text('Sports day'), findsOneWidget);
  });

  group('InMemoryExtraCodec', () {
    test('null stays null', () {
      final codec = InMemoryExtraCodec();
      expect(codec.encode(null), isNull);
      expect(codec.decode(null), isNull);
    });

    test('the same object keeps one key', () {
      final codec = InMemoryExtraCodec();
      const album = _Album('a');
      expect(codec.encode(album), codec.encode(album));
      expect(codec.decode(codec.encode(album)), same(album));
    });

    test('keeps the most recently used extras only', () {
      final codec = InMemoryExtraCodec(capacity: 2);
      const a = _Album('a');
      const b = _Album('b');
      const c = _Album('c');
      final keyA = codec.encode(a);
      final keyB = codec.encode(b);
      codec
        ..encode(a) // a is used again, so b is now the oldest
        ..encode(c);
      expect(codec.decode(keyA), same(a));
      expect(codec.decode(keyB), isNull);
    });

    test('an unknown key reads as null', () {
      expect(InMemoryExtraCodec().decode('not a key'), isNull);
    });
  });
}
