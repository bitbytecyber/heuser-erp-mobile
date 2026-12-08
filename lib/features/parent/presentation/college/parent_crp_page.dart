import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward_extras.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/college/crp_appeal_cubit.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/ward/ward_notices.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/widgets/ward_read_page.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_crp.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/crp/crp_rows.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/server_text.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/text_prompt_sheet.dart';

/// The Ward's Career Readiness places (the student's own cards, with the
/// CRP % kept apart from subjects), a CRP block if one is in force, and an
/// appeal against a withdrawal while it is open. Joining and leaving stay
/// the student's. Reads `ReadCubit<WardCrp>` and [CrpAppealCubit].
class ParentCrpPage extends StatelessWidget {
  /// Creates the page.
  const ParentCrpPage({required this.ward, this.clock, super.key});

  /// The Ward.
  final Ward ward;

  /// Today (appeal deadlines; tests).
  final DateTime Function()? clock;

  static const _placeholder = WardCrp(
    places: [
      CrpPlace(
        id: 0,
        crpName: 'Programme name',
        groupName: 'Programme · Group 1',
        statusLabel: 'Member',
        status: 'active',
      ),
    ],
  );

  Future<void> _appeal(BuildContext context, CrpPlace p) async {
    final t = Translations.of(context);
    final cubit = context.read<CrpAppealCubit>();
    final grounds = await TextPromptSheet.show(
      context,
      title: t.student.crp.appealTitle,
      label: t.student.crp.appealLabel,
      hint: t.parent.college.crpAppealHint,
      send: t.student.crp.appealSend,
      requiredMessage: t.student.crp.appealRequired,
      maxLength: 2000,
    );
    if (grounds != null) unawaited(cubit.appeal(p.withdrawal!.id, grounds));
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final c = t.parent.college;
    final today = (clock ?? DateTime.now)();
    return BlocListener<CrpAppealCubit, CrpAppealState>(
      listenWhen: (a, b) => a.seq != b.seq,
      listener: (context, s) {
        if (s.sent) {
          HToast.success(context, c.crpAppealSent);
          unawaited(context.read<ReadCubit<WardCrp>>().refresh());
        } else if (s.failure case final f?) {
          HToast.error(context, serverText(f, t));
        }
      },
      child: WardReadPage<WardCrp>(
        title: c.crpTitle,
        failedTitle: c.crpFailed,
        placeholder: _placeholder,
        builder: (context, crp) {
          final busy = context.select<CrpAppealCubit, int?>(
            (x) => x.state.busyId,
          );
          return [
            if (!ward.canAct) ...[ReadOnlyNotice(ward), HSpace.gap4],
            if (crp.blocked) ...[
              HCard(
                elevation: HCardElevation.flat,
                color: context.h.colors.dangerSoft,
                borderColor: context.h.colors.dangerSoft,
                child: HText(c.crpBlocked(name: ward.firstName)),
              ),
              HSpace.gap4,
            ],
            SectionCard(
              title: c.crpPlaces,
              empty: c.crpNone(name: ward.firstName),
              rows: [
                for (final p in crp.places)
                  PlaceRow(
                    place: p,
                    today: today,
                    busyKey: busy == null ? null : 'appeal:$busy',
                    onAppeal: ward.canAct && p.withdrawal != null
                        ? () => unawaited(_appeal(context, p))
                        : null,
                  ),
              ],
            ),
          ];
        },
      ),
    );
  }
}
