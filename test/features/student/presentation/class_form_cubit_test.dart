import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/data/models/student_peer.dart';
import 'package:heuser_erp_mobile/features/student/domain/peer_repository.dart';
import 'package:heuser_erp_mobile/features/student/domain/peer_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/peer/class_form_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../student_fixtures.dart';

class _Repo extends Mock implements PeerRepository;

void main() {
  late _Repo repo;
  final today = DateTime(2026, 11, 29);
  const lab = RoomOption(id: 4, name: 'Lab-Computing', capacity: 30);
  final created = peerClassFixture('peer_class_created');
  const refused = Failure.validation(
    code: 'room_taken',
    message: 'Lab-Computing is taken at that time.',
  );
  const offline = Failure.noConnection();

  setUpAll(
    () => registerFallbackValue((
      approval: 0,
      title: '',
      period: 0,
      room: 0,
      startsOn: DateTime(2026),
      until: null,
      capacity: 0,
    )),
  );
  setUp(() => repo = _Repo());

  ClassFormCubit build() =>
      ClassFormCubit(repo, approval: 18, clock: () => today);

  void fill(ClassFormCubit c) => c
    ..titleChanged('  Python loops clinic ')
    ..periodChanged(3)
    ..roomChanged(lab)
    ..startsOnChanged(DateTime(2026, 12, 4))
    ..untilChanged(DateTime(2026, 12, 18))
    ..capacityChanged('8');

  test('starts with the one approved subject picked', () {
    expect(build().state.approval, 18);
  });

  blocTest<ClassFormCubit, ClassFormState>(
    'an empty form: problems keyed by the backend fields, nothing sent',
    build: () => ClassFormCubit(repo, clock: () => today),
    act: (c) => c.submit(),
    expect: () => [
      isA<ClassFormState>().having((s) => s.problems.keys.toSet(), 'problems', {
        'approval',
        'title',
        'period',
        'room',
        'starts_on',
        'capacity',
      }),
    ],
    verify: (_) => verifyNever(() => repo.createClass(any())),
  );

  blocTest<ClassFormCubit, ClassFormState>(
    'more places than the room holds',
    build: build,
    act: (c) {
      fill(c);
      c.capacityChanged('31');
      return c.submit();
    },
    skip: 7,
    expect: () => [
      isA<ClassFormState>().having((s) => s.problems, 'problems', {
        'capacity': ClassFormProblem.overRoom,
      }),
    ],
  );

  blocTest<ClassFormCubit, ClassFormState>(
    'sends the trimmed form and closes with the new class',
    setUp: () =>
        when(() => repo.createClass(any()))
            .thenAnswer((_) async => res.ok(created)),
    build: build,
    act: (c) {
      fill(c);
      return c.submit();
    },
    skip: 6,
    expect: () => [
      isA<ClassFormState>().having((s) => s.sending, 'sending', isTrue),
      isA<ClassFormState>()
          .having((s) => s.sending, 'sending', isFalse)
          .having((s) => s.created, 'created', created),
    ],
    verify: (_) {
      final sent =
          verify(() => repo.createClass(captureAny())).captured.single
              as NewPeerClass;
      expect(sent.title, 'Python loops clinic');
      expect(sent.room, 4);
      expect(sent.capacity, 8);
      expect(sent.until, DateTime(2026, 12, 18));
    },
  );

  blocTest<ClassFormCubit, ClassFormState>(
    "a refusal keeps the form and shows the server's words; an edit clears it",
    setUp: () =>
        when(() => repo.createClass(any()))
            .thenAnswer((_) async => res.fail(refused)),
    build: build,
    act: (c) async {
      fill(c);
      await c.submit();
      c.roomChanged(const RoomOption(id: 5, name: 'R101', capacity: 30));
    },
    skip: 7,
    expect: () => [
      isA<ClassFormState>()
          .having((s) => s.sending, 'sending', isFalse)
          .having(
            (s) => s.serverError,
            'serverError',
            'Lab-Computing is taken at that time.',
          )
          .having((s) => s.failure, 'failure', isNull)
          .having((s) => s.title, 'title', '  Python loops clinic '),
      isA<ClassFormState>()
          .having((s) => s.serverError, 'serverError', isNull)
          .having((s) => s.room?.id, 'room', 5),
    ],
  );

  blocTest<ClassFormCubit, ClassFormState>(
    'offline: a failure, no server text',
    setUp: () =>
        when(() => repo.createClass(any()))
            .thenAnswer((_) async => res.fail(offline)),
    build: build,
    act: (c) {
      fill(c);
      return c.submit();
    },
    skip: 7,
    expect: () => [
      isA<ClassFormState>()
          .having((s) => s.failure, 'failure', offline)
          .having((s) => s.serverError, 'serverError', isNull),
    ],
  );
}
