import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart' hide fail;
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/ward/ward_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/pump_page.dart';
import '../../student/presentation/today_harness.dart' show iPhone;
import '../parent_fixtures.dart';

/// A [WardCubit] fixed at a state.
class FakeWardCubit extends MockCubit<WardState> implements WardCubit;

/// A [WardCubit] showing [selected] among the captured Wards.
FakeWardCubit wardCubit({Ward? selected, List<Ward>? wards}) {
  final all = wards ?? wardsFixture();
  final state = WardState.ready(wards: all, selected: selected ?? all.last);
  final c = FakeWardCubit();
  whenListen(c, const Stream<WardState>.empty(), initialState: state);
  when(c.refresh).thenAnswer((_) async {});
  return c;
}

/// Pumps [page] at iPhone size under a [WardCubit] (Zain by default) and,
/// when [read] is given, a `ReadCubit<T>` answering with it.
Future<void> pumpWardPage<T>(
  WidgetTester tester,
  Widget page, {
  Result<T>? read,
  T? cached,
  WardCubit? wards,
  List<BlocProvider> extra = const [],
  double textScale = 1,
  bool dark = false,
}) async {
  iPhone(tester);
  await pumpPage(
    tester,
    MultiBlocProvider(
      // A fresh tree per pump, so a second pump in one test starts over.
      key: UniqueKey(),
      providers: [
        BlocProvider<WardCubit>.value(value: wards ?? wardCubit()),
        if (read != null)
          BlocProvider(
            create: (_) => ReadCubit<T>(
              cached: () async => cached,
              fetch: () async => read,
            )..start().ignore(),
          ),
        ...extra,
      ],
      child: page,
    ),
    textScale: textScale,
    dark: dark,
  );
}

/// A failure every page shows its own way.
const offline = Failure.noConnection();

/// A Ward whose records have closed.
const closed = Failure.notFound(message: 'Not one of your children.');
