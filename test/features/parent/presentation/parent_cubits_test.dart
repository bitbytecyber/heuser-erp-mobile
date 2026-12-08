import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart' hide fail;
import 'package:heuser_erp_mobile/core/files/file_pick_service.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward.dart';
import 'package:heuser_erp_mobile/features/parent/domain/ward_repository.dart';
import 'package:heuser_erp_mobile/features/parent/domain/wards_repository.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/college/crp_appeal_cubit.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/leave/absence_documents_cubit.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/ward/ward_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_leave.dart';
import 'package:mocktail/mocktail.dart';

import '../parent_fixtures.dart';

class _Wards extends Mock implements WardsRepository;

class _Ward extends Mock implements WardRepository;

class _Files extends Mock implements FilePickService;

void main() {
  late _Wards wards;
  final list = WardList(children: wardsFixture());

  setUp(() {
    wards = _Wards();
    when(
      () => wards.rememberWard(
        userId: any(named: 'userId'),
        ward: any(named: 'ward'),
      ),
    ).thenAnswer((_) async {});
  });

  group('WardCubit', () {
    blocTest<WardCubit, WardState>(
      'cache first with the remembered Ward, then the network',
      build: () {
        when(() => wards.cachedWards(userId: 9)).thenAnswer((_) async => list);
        when(() => wards.rememberedWard(userId: 9))
            .thenAnswer((_) async => 1427);
        when(() => wards.fetchWards(userId: 9))
            .thenAnswer((_) async => ok(list));
        return WardCubit(wards, userId: 9);
      },
      act: (c) => c.start(),
      expect: () => [WardState.ready(wards: list.children, selected: zain())],
    );

    blocTest<WardCubit, WardState>(
      'no Wards is its own state; a first failure is failed',
      build: () {
        when(() => wards.cachedWards(userId: 9)).thenAnswer((_) async => null);
        when(() => wards.rememberedWard(userId: 9))
            .thenAnswer((_) async => null);
        when(() => wards.fetchWards(userId: 9))
            .thenAnswer((_) async => ok(const WardList()));
        return WardCubit(wards, userId: 9);
      },
      act: (c) => c.start(),
      expect: () => [const WardState.none()],
    );

    blocTest<WardCubit, WardState>(
      'a failed refresh keeps the list with the failure',
      build: () {
        when(() => wards.cachedWards(userId: 9)).thenAnswer((_) async => list);
        when(() => wards.rememberedWard(userId: 9))
            .thenAnswer((_) async => null);
        when(() => wards.fetchWards(userId: 9))
            .thenAnswer((_) async => fail(const Failure.timeout()));
        return WardCubit(wards, userId: 9);
      },
      act: (c) => c.start(),
      expect: () => [
        WardState.ready(wards: list.children, selected: minahil()),
        WardState.ready(
          wards: list.children,
          selected: minahil(),
          failure: const Failure.timeout(),
        ),
      ],
    );

    blocTest<WardCubit, WardState>(
      'first load failing with nothing cached',
      build: () {
        when(() => wards.cachedWards(userId: 9)).thenAnswer((_) async => null);
        when(() => wards.rememberedWard(userId: 9))
            .thenAnswer((_) async => null);
        when(() => wards.fetchWards(userId: 9))
            .thenAnswer((_) async => fail(const Failure.noConnection()));
        return WardCubit(wards, userId: 9);
      },
      act: (c) => c.start(),
      expect: () => [const WardState.failed(Failure.noConnection())],
    );

    blocTest<WardCubit, WardState>(
      'selecting switches every screen and remembers it; unknown ids ignored',
      build: () => WardCubit(wards, userId: 9),
      seed: () => WardState.ready(wards: list.children, selected: minahil()),
      act: (c) async {
        await c.select(1427);
        await c.select(1427);
        await c.select(5);
      },
      expect: () => [WardState.ready(wards: list.children, selected: zain())],
      verify: (c) {
        verify(() => wards.rememberWard(userId: 9, ward: 1427)).called(1);
        expect(c.ward, zain());
      },
    );
  });

  group('ReadCubit', () {
    blocTest<ReadCubit<int>, ReadState<int>>(
      'cached copy refreshing, then the fresh one',
      build: () =>
          ReadCubit<int>(cached: () async => 1, fetch: () async => ok(2)),
      act: (c) => c.start(),
      expect: () => [
        const ReadState<int>.ready(1, refreshing: true),
        const ReadState<int>.ready(2),
      ],
    );

    blocTest<ReadCubit<int>, ReadState<int>>(
      'a failure behind a copy keeps it; with none it fails; retry recovers',
      build: () {
        var calls = 0;
        return ReadCubit<int>(
          cached: () async => null,
          fetch: () async =>
              calls++ == 0 ? fail(const Failure.timeout()) : ok(3),
        );
      },
      act: (c) async {
        await c.start();
        await c.refresh();
        c.replace(4);
      },
      expect: () => [
        const ReadState<int>.failed(Failure.timeout()),
        const ReadState<int>.loading(),
        const ReadState<int>.ready(3),
        const ReadState<int>.ready(4),
      ],
    );

    blocTest<ReadCubit<int>, ReadState<int>>(
      'a refresh that fails behind content keeps the content',
      build: () => ReadCubit<int>(
        cached: () async => null,
        fetch: () async => fail(const Failure.server()),
      ),
      seed: () => const ReadState<int>.ready(1),
      act: (c) => c.refresh(),
      expect: () => [
        const ReadState<int>.ready(1, refreshing: true),
        const ReadState<int>.ready(1, failure: Failure.server()),
      ],
    );
  });

  group('AbsenceDocumentsCubit', () {
    late _Ward ward;
    late _Files files;
    final absence = StudentLeave.fromJson(parentJson('leave')).absences.single;
    setUp(() {
      ward = _Ward();
      files = _Files();
    });

    blocTest<AbsenceDocumentsCubit, AbsenceDocumentsState>(
      'picks, uploads and reports the absence as it now stands',
      build: () {
        when(() => files.pick(FileSource.document)).thenAnswer(
          (_) async =>
              const PickedFile(path: '/tmp/note.pdf', name: 'note.pdf'),
        );
        when(
          () => ward.sendAbsenceDocument(
            1028,
            filePath: '/tmp/note.pdf',
            fileName: 'note.pdf',
          ),
        ).thenAnswer((_) async => ok(absence));
        return AbsenceDocumentsCubit(ward, files);
      },
      act: (c) => c.send(1028, FileSource.document),
      expect: () => [
        const AbsenceDocumentsState(sendingId: 1028),
        AbsenceDocumentsState(sent: absence, seq: 1),
      ],
    );

    blocTest<AbsenceDocumentsCubit, AbsenceDocumentsState>(
      'a cancelled pick does nothing; a refusal is reported',
      build: () {
        var picks = 0;
        when(() => files.pick(FileSource.camera)).thenAnswer(
          (_) async => picks++ == 0
              ? null
              : const PickedFile(path: '/tmp/a.jpg', name: 'a.jpg'),
        );
        when(
          () => ward.sendAbsenceDocument(
            any(),
            filePath: any(named: 'filePath'),
            fileName: any(named: 'fileName'),
          ),
        ).thenAnswer(
          (_) async => fail(const Failure.validation(code: 'too_late')),
        );
        return AbsenceDocumentsCubit(ward, files);
      },
      act: (c) async {
        await c.send(1028, FileSource.camera);
        await c.send(1028, FileSource.camera);
      },
      expect: () => [
        const AbsenceDocumentsState(sendingId: 1028),
        const AbsenceDocumentsState(
          failure: Failure.validation(code: 'too_late'),
          seq: 1,
        ),
      ],
    );
  });

  group('CrpAppealCubit', () {
    late _Ward ward;
    setUp(() => ward = _Ward());

    blocTest<CrpAppealCubit, CrpAppealState>(
      'sends the grounds and reports it sent',
      build: () {
        when(() => ward.appealCrp(15, 'Tuition moved.'))
            .thenAnswer((_) async => ok(6));
        return CrpAppealCubit(ward);
      },
      act: (c) => c.appeal(15, 'Tuition moved.'),
      expect: () => [
        const CrpAppealState(busyId: 15),
        const CrpAppealState(sent: true, seq: 1),
      ],
    );

    blocTest<CrpAppealCubit, CrpAppealState>(
      'a refusal (already appealed, captured) is reported',
      build: () {
        when(() => ward.appealCrp(15, any())).thenAnswer(
          (_) async => fail(
            Failure.validation(
              code: 'already',
              message: parentJson('crp_appeal_error')['detail'] as String,
            ),
          ),
        );
        return CrpAppealCubit(ward);
      },
      act: (c) => c.appeal(15, 'Again.'),
      expect: () => [
        const CrpAppealState(busyId: 15),
        isA<CrpAppealState>()
            .having((s) => s.sent, 'sent', isFalse)
            .having((s) => s.failure, 'failure', isA<Validation>()),
      ],
    );
  });
}
