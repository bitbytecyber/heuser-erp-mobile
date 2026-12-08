import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/core/network/result.dart' as res;
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';

import '../../../helpers/pump_page.dart';

/// Pumps [page] over a `ReadCubit<T>` that answers [value] (or [failure]).
Future<ReadCubit<T>> pumpRead<T>(
  WidgetTester t,
  Widget page, {
  T? value,
  Failure? failure,
  double textScale = 1,
  bool dark = false,
  List<BlocProvider<dynamic>> extra = const [],
}) async {
  final cubit = ReadCubit<T>(
    cached: () async => null,
    fetch: () async => value != null
        ? res.ok(value)
        : res.fail(failure ?? const Failure.noConnection()),
  );
  await pumpPage(
    t,
    MultiBlocProvider(
      providers: [
        BlocProvider.value(value: cubit),
        ...extra,
      ],
      child: page,
    ),
    textScale: textScale,
    dark: dark,
  );
  await cubit.start();
  await t.pumpAndSettle();
  return cubit;
}

/// No layout overflow was reported.
void expectNoOverflow(WidgetTester t) => expect(t.takeException(), isNull);
