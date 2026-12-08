import 'dart:async';
import 'dart:io';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart' hide fail;
import 'package:heuser_erp_mobile/core/storage/json_file_cache.dart';
import 'package:heuser_erp_mobile/features/auth/data/file_portal_choice_store.dart';
import 'package:heuser_erp_mobile/features/auth/domain/auth_outcome.dart';
import 'package:heuser_erp_mobile/features/auth/domain/auth_repository.dart';
import 'package:heuser_erp_mobile/features/auth/domain/auth_user.dart';
import 'package:heuser_erp_mobile/features/auth/domain/portal_choice_store.dart';
import 'package:heuser_erp_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:heuser_erp_mobile/features/me/domain/abilities.dart';
import 'package:mocktail/mocktail.dart';

import '../../parent/parent_fixtures.dart';

class _MockRepo extends Mock implements AuthRepository;

void main() {
  const user = AuthUser(id: 7, email: 'p@heuser.test', firstName: 'P');
  // A parent who also applied (applicant + parent).
  const both = Abilities(
    capabilities: {'adm_apply.use', 'dashboard.view_parent'},
    portalCodes: ['parent'],
  );
  late _MockRepo repo;
  late StreamController<SessionEvent> events;

  setUp(() {
    repo = _MockRepo();
    events = StreamController<SessionEvent>.broadcast();
    when(() => repo.events).thenAnswer((_) => events.stream);
  });
  tearDown(() => events.close());

  test('the captured parent abilities open the Parent portal alone', () {
    final a = Abilities.fromJson(parentJson('abilities'));
    expect(a.portalCodes, ['parent']);
    expect(a.portals, [Portal.parent]);
    expect(a.portal, Portal.parent);
    // The snapshot round trip keeps the list.
    expect(Abilities.fromJson(a.toJson()).portals, [Portal.parent]);
  });

  test('several roles list every portal, Apply first by default', () {
    expect(both.portals, [Portal.apply, Portal.parent]);
    expect(both.portal, Portal.apply);
    expect(
      const Abilities(portalCodes: ['staff', 'parent']).portal,
      Portal.parent,
    );
  });

  blocTest<AuthBloc, AuthState>(
    'switching portal changes the shell and is remembered',
    build: () => AuthBloc(repo, choices: InMemoryPortalChoiceStore()),
    seed: () => const AuthState.authenticated(
      user: user,
      abilities: both,
      portal: Portal.apply,
    ),
    act: (b) => b
      ..add(const AuthEvent.portalSwitched(Portal.parent))
      // Not held: ignored.
      ..add(const AuthEvent.portalSwitched(Portal.student)),
    expect: () => [
      const AuthState.authenticated(
        user: user,
        abilities: both,
        portal: Portal.parent,
      ),
    ],
  );

  blocTest<AuthBloc, AuthState>(
    'a sign-in opens the portal last chosen while it is still held',
    build: () {
      final store = InMemoryPortalChoiceStore()..choices[7] = Portal.parent;
      return AuthBloc(repo, choices: store);
    },
    act: (_) =>
        events.add(const SessionEvent.signedIn(user: user, abilities: both)),
    expect: () => [
      const AuthState.authenticated(
        user: user,
        abilities: both,
        portal: Portal.parent,
      ),
    ],
  );

  blocTest<AuthBloc, AuthState>(
    'a remembered portal the account lost falls back to the default',
    build: () {
      final store = InMemoryPortalChoiceStore()..choices[7] = Portal.student;
      return AuthBloc(repo, choices: store);
    },
    act: (_) =>
        events.add(const SessionEvent.signedIn(user: user, abilities: both)),
    expect: () => [
      const AuthState.authenticated(
        user: user,
        abilities: both,
        portal: Portal.apply,
      ),
    ],
  );

  test('the file store keeps the choice per user', () async {
    final dir = await Directory.systemTemp.createTemp('portal_choice');
    addTearDown(() => dir.delete(recursive: true));
    final store = FilePortalChoiceStore(
      JsonFileCache('student', root: () async => dir),
    );
    expect(await store.read(7), isNull);
    await store.write(7, Portal.parent);
    expect(await store.read(7), Portal.parent);
    expect(await store.read(8), isNull);
  });
}
