import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/data/models/student_discipline.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_library.dart';
import 'package:heuser_erp_mobile/features/student/domain/campus_life_repositories.dart';
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/discipline/discipline_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/discipline/discipline_detail_page.dart';
import 'package:heuser_erp_mobile/features/student/presentation/discipline/discipline_page.dart';
import 'package:heuser_erp_mobile/features/student/presentation/library/catalog_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/library/library_page.dart';
import 'package:heuser_erp_mobile/features/student/presentation/library/loans_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_home.dart';

import '../../../helpers/pump_page.dart';
import '../campus_fixtures.dart';
import '../student_fixtures.dart';
import 'today_harness.dart' show iPhone;

class _Student extends Fake implements StudentRepository {
  _Student([this.home]);
  final StudentHome? home;
  @override
  Future<res.Result<StudentHome>> fetchHome({required int userId}) async =>
      res.ok(home ?? homeFixture('home'));
}

class _Discipline extends Fake implements DisciplineRepository {
  _Discipline(this.result);
  final res.Result<StudentDiscipline>? result;
  @override
  Future<StudentDiscipline?> cached({required int userId}) async => null;
  @override
  Future<res.Result<StudentDiscipline>> fetch({required int userId}) =>
      result == null
      ? Completer<res.Result<StudentDiscipline>>().future
      : Future.value(result);
}

class _Library extends Fake implements LibraryRepository {
  _Library(this.loans, {this.page});
  final res.Result<LibraryLoans> loans;
  final CatalogPage? page;
  final searches = <String>[];
  @override
  Future<LibraryLoans?> cachedLoans({required int userId}) async => null;
  @override
  Future<res.Result<LibraryLoans>> fetchLoans({required int userId}) async =>
      loans;
  @override
  Future<CatalogPage?> cachedCatalog({required int userId}) async => null;
  @override
  Future<res.Result<CatalogPage>> catalog({
    required int userId,
    String search = '',
    int offset = 0,
  }) async {
    searches.add(search);
    return res.ok(
      search.isEmpty ? page! : catalogFixture('library_catalog_search'),
    );
  }
}

void main() {
  group('Discipline', () {
    Future<void> pump(
      WidgetTester t,
      _Discipline repo, {
      StudentHome? home,
      double scale = 1,
      bool dark = false,
      ValueChanged<DisciplineRecord>? onOpen,
    }) async {
      iPhone(t);
      await pumpPage(
        t,
        BlocProvider(
          create: (_) =>
              DisciplineBloc(repo, _Student(home), userId: 1)
                ..add(const DisciplineEvent.started()),
          child: DisciplinePage(onOpen: onOpen),
        ),
        textScale: scale,
        dark: dark,
      );
    }

    testWidgets('summary and records; a row opens the record', (t) async {
      final opened = <String>[];
      await pump(
        t,
        _Discipline(res.ok(disciplineFixture())),
        onOpen: (r) => opened.add(r.id),
      );
      expect(find.text('demerit points'), findsOneWidget);
      expect(find.text('Behaviour'), findsOneWidget);
      expect(find.text('Dress code'), findsOneWidget);
      expect(find.text('Open'), findsOneWidget);
      expect(find.text('Resolved'), findsNWidgets(2));
      await t.tap(find.text('Behaviour'));
      expect(opened, [disciplineFixture().items.first.id]);
    });

    testWidgets('nothing on file: a calm empty state', (t) async {
      await pump(t, _Discipline(res.ok(const StudentDiscipline())));
      expect(find.text('Nothing on your file'), findsOneWidget);
    });

    testWidgets('switched off: says so, no retry', (t) async {
      await pump(
        t,
        _Discipline(
          res.fail(const Failure.moduleDisabled(code: 'module_disabled')),
        ),
      );
      expect(find.text("Discipline isn't available"), findsOneWidget);
      expect(find.text('Try again'), findsNothing);
    });

    testWidgets('a Restriction closes it', (t) async {
      await pump(
        t,
        _Discipline(res.ok(disciplineFixture())),
        home: homeFixture('home_restricted'),
      );
      expect(find.text('Behaviour'), findsNothing);
    });

    testWidgets('2x text, dark: nothing overflows', (t) async {
      await pump(
        t,
        _Discipline(res.ok(disciplineFixture())),
        scale: 2,
        dark: true,
      );
      expect(t.takeException(), isNull);
    });

    testWidgets('the record in full', (t) async {
      iPhone(t);
      await pumpPage(
        t,
        DisciplineDetailPage(record: disciplineFixture().items[1]),
        textScale: 2,
      );
      expect(find.textContaining('titration'), findsOneWidget);
      expect(find.text('2 points'), findsOneWidget);
      expect(find.textContaining('Abdul Ghani Noor'), findsNWidgets(2));
      expect(t.takeException(), isNull);
    });
  });

  group('Library', () {
    Future<_Library> pump(
      WidgetTester t,
      res.Result<LibraryLoans> loans, {
      double scale = 1,
    }) async {
      iPhone(t);
      final repo = _Library(loans, page: catalogFixture());
      await pumpPage(
        t,
        MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) =>
                  LoansBloc(repo, _Student(), userId: 1)
                    ..add(const LoansEvent.started()),
            ),
            BlocProvider(
              create: (_) =>
                  CatalogBloc(repo, userId: 1, debounce: Duration.zero)
                    ..add(const CatalogEvent.started()),
            ),
          ],
          child: LibraryPage(clock: () => captureDay),
        ),
        textScale: scale,
      );
      return repo;
    }

    testWidgets('loans: overdue first, returned below', (t) async {
      await pump(t, res.ok(loansFixture()));
      expect(find.text('2 books are overdue'), findsOneWidget);
      expect(find.textContaining('Return them'), findsOneWidget);
      expect(find.text('Overdue by 4 days'), findsOneWidget);
      expect(find.text('Overdue by 1 day'), findsOneWidget);
      expect(find.text('Due in 5 days'), findsOneWidget);
      expect(find.text('Returned'), findsOneWidget);
      expect(find.text('A Brief History of Time'), findsOneWidget);
    });

    testWidgets('catalogue: the shelf, and a search', (t) async {
      final repo = await pump(t, res.ok(loansFixture()));
      await t.tap(find.text('Catalogue'));
      await t.pumpAndSettle();
      expect(find.text('8 titles'), findsOneWidget);
      expect(find.text('2 of 2 on the shelf'), findsWidgets);
      await t.enterText(find.byType(EditableText), 'chem');
      await t.pumpAndSettle();
      expect(repo.searches.last, 'chem');
      expect(find.text('Results for “chem”'), findsOneWidget);
      expect(find.text('1 title'), findsOneWidget);
    });

    testWidgets('switched off: no tabs, a plain message', (t) async {
      await pump(
        t,
        res.fail(const Failure.moduleDisabled(code: 'module_disabled')),
      );
      expect(find.text("The library isn't available"), findsOneWidget);
      expect(find.text('Catalogue'), findsNothing);
    });

    testWidgets('2x text: nothing overflows', (t) async {
      await pump(t, res.ok(loansFixture()), scale: 2);
      expect(t.takeException(), isNull);
    });
  });
}
