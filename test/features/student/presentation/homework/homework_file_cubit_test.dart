import 'dart:typed_data';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/files/document_opener.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/homework_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/homework/homework_file_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../../homework_fixtures.dart';

class _Repo extends Mock implements HomeworkRepository;

class _Opener extends Mock implements DocumentOpener;

void main() {
  late _Repo repo;
  late _Opener opener;
  final file = homeworkFixture('homework_pending_files').attachments.first;
  final bytes = Uint8List.fromList([1, 2, 3]);
  setUp(() {
    repo = _Repo();
    opener = _Opener();
  });
  setUpAll(() => registerFallbackValue(Uint8List(0)));

  blocTest<HomeworkFileCubit, HomeworkFileState>(
    'downloads and opens; busy while it runs',
    setUp: () {
      when(() => repo.download(file.url))
          .thenAnswer((_) async => res.ok(bytes));
      when(() => opener.open(bytes, file.filename))
          .thenAnswer((_) async => true);
    },
    build: () => HomeworkFileCubit(repo, opener),
    act: (c) => c.open(file),
    expect: () => [
      HomeworkFileState(busy: {file.url}),
      const HomeworkFileState(),
    ],
  );

  blocTest<HomeworkFileCubit, HomeworkFileState>(
    'a refused download or nothing to open it: a failure once',
    setUp: () {
      when(() => repo.download(file.url))
          .thenAnswer((_) async => res.fail(const Failure.forbidden()));
    },
    build: () => HomeworkFileCubit(repo, opener),
    act: (c) async {
      await c.open(file);
      when(() => repo.download(file.url))
          .thenAnswer((_) async => res.ok(bytes));
      when(() => opener.open(any(), any())).thenAnswer((_) async => false);
      await c.open(file);
    },
    expect: () => [
      HomeworkFileState(busy: {file.url}),
      const HomeworkFileState(failure: Failure.forbidden(), seq: 1),
      HomeworkFileState(
        busy: {file.url},
        failure: const Failure.forbidden(),
        seq: 1,
      ),
      const HomeworkFileState(failure: Failure.unknown(), seq: 2),
    ],
  );
}
