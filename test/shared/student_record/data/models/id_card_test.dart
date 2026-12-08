import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/features/student/domain/student_repository.dart';
import 'package:heuser_erp_mobile/features/student/presentation/fees/fees_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/fees/fees_row.dart';
import 'package:heuser_erp_mobile/features/student/presentation/id_card/id_card_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/id_card/id_card_gate_page.dart';
import 'package:heuser_erp_mobile/features/student/presentation/id_card/me_id_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/id_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_fees.dart';

import '../../../../features/student/presentation/today_harness.dart'
    show iPhone;
import '../../../../features/student/student_fixtures.dart';
import '../../../../helpers/pump_page.dart';

class _Repo extends Fake implements StudentRepository {
  _Repo({this.cached, this.fetched, this.fees});
  final IdCardBundle? cached;
  final res.Result<IdCardBundle>? fetched;
  final StudentFees? fees;

  @override
  Future<IdCardBundle?> cachedIdCard({required int userId}) async => cached;

  @override
  Future<res.Result<IdCardBundle>> fetchIdCard({required int userId}) =>
      fetched == null
      ? Completer<res.Result<IdCardBundle>>().future
      : Future.value(fetched);

  @override
  Future<StudentFees?> cachedFees({required int userId}) async => null;

  @override
  Future<res.Result<StudentFees>> fetchFees({required int userId}) async =>
      res.ok(fees ?? feesFixture('fees'));
}

void main() {
  Future<void> pump(
    WidgetTester tester,
    _Repo repo,
    Widget child, {
    double textScale = 1,
  }) async {
    iPhone(tester);
    await pumpPage(
      tester,
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) =>
                IdCardBloc(repo, userId: 1)..add(const IdCardEvent.started()),
          ),
          BlocProvider(
            create: (_) =>
                FeesBloc(repo, userId: 1)..add(const FeesEvent.started()),
          ),
        ],
        child: HScaffold(body: SingleChildScrollView(child: child)),
      ),
      textScale: textScale,
    );
  }

  testWidgets('Me: the card with the barcode; a tap opens the gate view', (
    tester,
  ) async {
    var opened = 0;
    await pump(
      tester,
      _Repo(fetched: res.ok(idCardFixture())),
      MeIdCard(campus: 'Heuser College', onOpen: () => opened++),
    );
    expect(find.text('Rayan Naqvi'), findsOneWidget);
    expect(find.text('ID 2025000020'), findsOneWidget);
    expect(find.text('Heuser College'), findsOneWidget);
    expect(find.byType(HBarcode), findsOneWidget);
    expect(find.text('HEU-5HTQKW4S'), findsOneWidget);
    await tester.tap(find.text('Rayan Naqvi'));
    expect(opened, 1);
  });

  testWidgets('offline: the cached card still shows at once', (tester) async {
    await pump(
      tester,
      _Repo(
        cached: idCardFixture(),
        fetched: res.fail(const Failure.noConnection()),
      ),
      MeIdCard(campus: '', onOpen: () {}),
    );
    expect(find.byType(HBarcode), findsOneWidget);
  });

  testWidgets('nothing cached yet: a skeleton of the card', (tester) async {
    await pump(tester, _Repo(), MeIdCard(campus: '', onOpen: () {}));
    expect(find.byType(HSkeleton), findsOneWidget);
  });

  testWidgets('no barcode yet: says it will show online', (tester) async {
    await pump(
      tester,
      _Repo(fetched: res.ok(idCardFixture(withBarcode: false))),
      MeIdCard(campus: '', onOpen: () {}),
    );
    expect(
      find.text('The barcode will show once you are online.'),
      findsOneWidget,
    );
  });

  testWidgets('first load failed: a quiet note', (tester) async {
    await pump(
      tester,
      _Repo(fetched: res.fail(const Failure.noConnection())),
      MeIdCard(campus: '', onOpen: () {}),
    );
    expect(find.textContaining("couldn't be loaded"), findsOneWidget);
  });

  testWidgets('gate view: the card large', (tester) async {
    iPhone(tester);
    await pumpPage(
      tester,
      BlocProvider(
        create: (_) =>
            IdCardBloc(_Repo(cached: idCardFixture()), userId: 1)
              ..add(const IdCardEvent.started()),
        child: const IdCardGatePage(campus: 'Heuser College'),
      ),
    );
    expect(find.text('Show at the gate'), findsOneWidget);
    expect(find.text('Rayan Naqvi'), findsOneWidget);
    final bar = tester.widget<HBarcode>(find.byType(HBarcode));
    expect(bar.height, greaterThan(100));
  });

  testWidgets('the Fees row shows the outstanding total', (tester) async {
    var opened = 0;
    await pump(tester, _Repo(), FeesRow(onOpen: () => opened++));
    expect(find.text('Rs 6,000'), findsOneWidget);
    await tester.tap(find.text('Fees'));
    expect(opened, 1);
  });

  testWidgets('the Fees row says "All paid" at zero', (tester) async {
    await pump(
      tester,
      _Repo(fees: feesFixture('fees_empty')),
      FeesRow(onOpen: () {}),
    );
    expect(find.text('All paid'), findsOneWidget);
  });

  testWidgets('card and row lay out at 200% text', (tester) async {
    await pump(
      tester,
      _Repo(fetched: res.ok(idCardFixture())),
      Column(
        children: [
          MeIdCard(campus: 'Heuser College', onOpen: () {}),
          FeesRow(onOpen: () {}),
        ],
      ),
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
  });
}
