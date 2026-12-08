import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/presentation/id_card/id_card_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/id_card/id_card_face.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/id_card.dart';

/// The ID card at the top of the Me tab: the cached card at once, a
/// skeleton of the same card while nothing is cached. Reads [IdCardBloc].
class MeIdCard extends StatelessWidget {
  /// Creates the header.
  const MeIdCard({required this.campus, required this.onOpen, super.key});

  /// Campus name.
  final String campus;

  /// Opens the gate view.
  final VoidCallback onOpen;

  /// Placeholder data the loading skeleton is drawn with.
  static const placeholder = IdCardBundle(
    card: IdCard(fullName: 'Student name', stdId: '0000000000'),
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.idCard;
    final state = context.watch<IdCardBloc>().state;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        HSpace.gutter,
        HSpace.x2,
        HSpace.gutter,
        HSpace.x4,
      ),
      child: switch (state) {
        IdCardLoading() => HSkeleton(
          enabled: true,
          child: IdCardFace(bundle: placeholder, campus: campus),
        ),
        IdCardFailed() => HCard(
          elevation: HCardElevation.flat,
          child: HText(t.loadFailed, tone: HTextTone.secondary),
        ),
        IdCardReady(:final card) => IdCardFace(
          bundle: card,
          campus: campus,
          onTap: onOpen,
        ),
      },
    );
  }
}
