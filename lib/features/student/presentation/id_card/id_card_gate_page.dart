import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/presentation/id_card/id_card_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/id_card/id_card_face.dart';
import 'package:heuser_erp_mobile/features/student/presentation/id_card/me_id_card.dart';

/// "Show at the gate": the ID card large with the barcode large on white,
/// over the whole app. Works from the cache without signal. Reads
/// [IdCardBloc] from the route.
class IdCardGatePage extends StatelessWidget {
  /// Creates the page.
  const IdCardGatePage({required this.campus, super.key});

  /// Campus name.
  final String campus;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.idCard;
    final state = context.watch<IdCardBloc>().state;
    return HScaffold(
      appBar: HAppBar(title: t.showAtGate, showBack: true),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(HSpace.gutter),
          child: switch (state) {
            IdCardReady(:final card) => IdCardFace(
              bundle: card,
              campus: campus,
              large: true,
            ),
            IdCardLoading() => HSkeleton(
              enabled: true,
              child: IdCardFace(
                bundle: MeIdCard.placeholder,
                campus: campus,
                large: true,
              ),
            ),
            IdCardFailed() => HText(
              t.loadFailed,
              tone: HTextTone.secondary,
              align: TextAlign.center,
            ),
          },
        ),
      ),
    );
  }
}
