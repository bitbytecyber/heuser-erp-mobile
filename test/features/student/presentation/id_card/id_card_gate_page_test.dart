import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/features/student/presentation/id_card/id_card_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/id_card/id_card_face.dart';
import 'package:heuser_erp_mobile/features/student/presentation/id_card/id_card_gate_page.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/pump_page.dart';

class _Bloc extends MockBloc<IdCardEvent, IdCardState> implements IdCardBloc;

void main() {
  testWidgets('loading shows a skeleton of the large card, no spinner', (
    tester,
  ) async {
    final bloc = _Bloc();
    when(() => bloc.state).thenReturn(const IdCardState.loading());
    await pumpPage(
      tester,
      BlocProvider<IdCardBloc>.value(
        value: bloc,
        child: const IdCardGatePage(campus: 'Campus'),
      ),
    );
    expect(find.byType(HSkeleton), findsOneWidget);
    expect(find.byType(IdCardFace), findsOneWidget);
    expect(find.byType(HSpinner), findsNothing);
  });
}
