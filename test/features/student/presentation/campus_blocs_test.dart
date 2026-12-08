import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/data/models/student_discipline.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_library.dart';
import 'package:heuser_erp_mobile/features/student/domain/campus_life_repositories.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/discipline/discipline_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/library/catalog_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/library/loans_bloc.dart';
import 'package:mocktail/mocktail.dart';

import '../campus_fixtures.dart';
import '../student_fixtures.dart';

class _Discipline extends Mock implements DisciplineRepository;

class _Library extends Mock implements LibraryRepository;

class _Student extends Mock implements StudentRepository;

void main() {
  late _Discipline discipline;
  late _Library library;
  late _Student student;
  final file = disciplineFixture();
  final loans = loansFixture();
  final all = catalogFixture();
  final chem = catalogFixture('library_catalog_search');
  const offline = Failure.noConnection();
  const off = Failure.moduleDisabled(code: 'module_disabled');
  final restricted = homeFixture('home_restricted');

  setUp(() {
    discipline = _Discipline();
    library = _Library();
    student = _Student();
    when(() => student.fetchHome(userId: 1))
        .thenAnswer((_) async => res.ok(homeFixture('home')));
  });

  group('DisciplineBloc', () {
    DisciplineBloc build() => DisciplineBloc(discipline, student, userId: 1);
    void cache(StudentDiscipline? d) =>
        when(() => discipline.cached(userId: 1)).thenAnswer((_) async => d);
    void network(res.Result<StudentDiscipline> r) =>
        when(() => discipline.fetch(userId: 1)).thenAnswer((_) async => r);

    blocTest<DisciplineBloc, DisciplineState>(
      'cache, then fresh',
      setUp: () {
        cache(const StudentDiscipline());
        network(res.ok(file));
      },
      build: build,
      act: (b) => b.add(const DisciplineEvent.started()),
      expect: () => [
        const DisciplineState.ready(
          discipline: StudentDiscipline(),
          refreshing: true,
        ),
        DisciplineState.ready(discipline: file),
      ],
    );

    blocTest<DisciplineBloc, DisciplineState>(
      'switched off with nothing cached: the failure says so',
      setUp: () {
        cache(null);
        network(res.fail(off));
      },
      build: build,
      act: (b) => b.add(const DisciplineEvent.started()),
      expect: () => [const DisciplineState.failure(off)],
    );

    blocTest<DisciplineBloc, DisciplineState>(
      'a failed refresh keeps the file; a retry after failure loads again',
      setUp: () => network(res.fail(offline)),
      build: build,
      seed: () => DisciplineState.ready(discipline: file),
      act: (b) => b.add(const DisciplineEvent.refreshed()),
      expect: () => [
        DisciplineState.ready(discipline: file, refreshing: true),
        DisciplineState.ready(discipline: file, failure: offline),
      ],
    );

    blocTest<DisciplineBloc, DisciplineState>(
      'a Restriction closes it, as the web portal does',
      setUp: () {
        cache(file);
        network(res.ok(file));
        when(() => student.fetchHome(userId: 1))
            .thenAnswer((_) async => res.ok(restricted));
      },
      build: build,
      act: (b) => b.add(const DisciplineEvent.started()),
      expect: () => [
        DisciplineState.ready(discipline: file, refreshing: true),
        DisciplineState.restricted(restricted.restriction!),
      ],
    );

    blocTest<DisciplineBloc, DisciplineState>(
      'from a failure, a refresh shows loading first',
      setUp: () => network(res.ok(file)),
      build: build,
      seed: () => const DisciplineState.failure(offline),
      act: (b) => b.add(const DisciplineEvent.refreshed()),
      expect: () => [
        const DisciplineState.loading(),
        DisciplineState.ready(discipline: file),
      ],
    );
  });

  group('LoansBloc', () {
    LoansBloc build() => LoansBloc(library, student, userId: 1);
    void cache(LibraryLoans? l) =>
        when(() => library.cachedLoans(userId: 1)).thenAnswer((_) async => l);
    void network(res.Result<LibraryLoans> r) =>
        when(() => library.fetchLoans(userId: 1)).thenAnswer((_) async => r);

    blocTest<LoansBloc, LoansState>(
      'no cache: the loans',
      setUp: () {
        cache(null);
        network(res.ok(loans));
      },
      build: build,
      act: (b) => b.add(const LoansEvent.started()),
      expect: () => [LoansState.ready(loans: loans)],
    );

    blocTest<LoansBloc, LoansState>(
      'cached, then the refresh fails: the cache with the failure',
      setUp: () {
        cache(loans);
        network(res.fail(offline));
      },
      build: build,
      act: (b) => b.add(const LoansEvent.started()),
      expect: () => [
        LoansState.ready(loans: loans, refreshing: true),
        LoansState.ready(loans: loans, failure: offline),
      ],
    );

    blocTest<LoansBloc, LoansState>(
      'restricted, then lifted: loading, then the loans',
      setUp: () => network(res.ok(loans)),
      build: build,
      seed: () => LoansState.restricted(restricted.restriction!),
      act: (b) => b.add(const LoansEvent.refreshed()),
      expect: () => [
        const LoansState.loading(),
        LoansState.ready(loans: loans),
      ],
    );

    blocTest<LoansBloc, LoansState>(
      'switched off: the failure',
      setUp: () {
        cache(null);
        network(res.fail(off));
        when(() => student.fetchHome(userId: 1))
            .thenAnswer((_) async => res.fail(offline));
      },
      build: build,
      act: (b) => b.add(const LoansEvent.started()),
      expect: () => [const LoansState.failure(off)],
    );
  });

  group('CatalogBloc', () {
    CatalogBloc build() =>
        CatalogBloc(library, userId: 1, debounce: Duration.zero);
    void page(String search, int offset, res.Result<CatalogPage> r) =>
        when(() => library.catalog(userId: 1, search: search, offset: offset))
            .thenAnswer((_) async => r);

    blocTest<CatalogBloc, CatalogState>(
      'cached first page, then fresh',
      setUp: () {
        when(() => library.cachedCatalog(userId: 1))
            .thenAnswer((_) async => all);
        page('', 0, res.ok(all));
      },
      build: build,
      act: (b) => b.add(const CatalogEvent.started()),
      expect: () => [CatalogState.ready(books: all.items, count: all.count)],
    );

    blocTest<CatalogBloc, CatalogState>(
      'search: loading for the query, then its results; same query ignored',
      setUp: () => page('chem', 0, res.ok(chem)),
      build: build,
      seed: () => CatalogState.ready(books: all.items, count: all.count),
      act: (b) async {
        b.add(const CatalogEvent.searched(' chem '));
        await b.stream.firstWhere((s) => s is CatalogReady);
        b.add(const CatalogEvent.searched('chem'));
      },
      expect: () => [
        const CatalogState.loading(query: 'chem'),
        CatalogState.ready(books: chem.items, count: 1, query: 'chem'),
      ],
    );

    blocTest<CatalogBloc, CatalogState>(
      'a failed search is a failure for that query; refresh retries it',
      setUp: () => page('zz', 0, res.fail(offline)),
      build: build,
      act: (b) async {
        b.add(const CatalogEvent.searched('zz'));
        await b.stream.firstWhere((s) => s is CatalogFailed);
        page('zz', 0, res.ok(const CatalogPage()));
        b.add(const CatalogEvent.refreshed());
      },
      expect: () => [
        const CatalogState.loading(query: 'zz'),
        const CatalogState.failure(offline, query: 'zz'),
        const CatalogState.ready(books: [], count: 0, query: 'zz'),
      ],
    );

    final first = all.items.take(5).toList();
    final rest = CatalogPage(count: 8, items: all.items.skip(5).toList());
    blocTest<CatalogBloc, CatalogState>(
      'more: the next page appended; nothing more once all are shown',
      setUp: () => page('', 5, res.ok(rest)),
      build: build,
      seed: () => CatalogState.ready(books: first, count: 8),
      act: (b) async {
        b.add(const CatalogEvent.moreRequested());
        await b.stream.firstWhere((s) => s is CatalogReady && !s.loadingMore);
        b.add(const CatalogEvent.moreRequested());
      },
      expect: () => [
        CatalogState.ready(books: first, count: 8, loadingMore: true),
        CatalogState.ready(books: all.items, count: 8),
      ],
    );

    blocTest<CatalogBloc, CatalogState>(
      'a failed next page keeps the list with the failure',
      setUp: () => page('', 5, res.fail(offline)),
      build: build,
      seed: () => CatalogState.ready(books: first, count: 8),
      act: (b) => b.add(const CatalogEvent.moreRequested()),
      expect: () => [
        CatalogState.ready(books: first, count: 8, loadingMore: true),
        CatalogState.ready(books: first, count: 8, failure: offline),
      ],
    );
  });
}
