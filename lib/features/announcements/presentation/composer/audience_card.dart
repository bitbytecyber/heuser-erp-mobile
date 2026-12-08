import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/announcements/data/models/audience_options.dart';
import 'package:heuser_erp_mobile/features/announcements/domain/audience.dart';
import 'package:heuser_erp_mobile/shared/forms/lookup_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';

/// "Who it reaches" in the composer: the people and roles picked (each
/// removable), the server's count of who that is, and a button to pick.
/// Reads `LookupCubit<Audience, AudiencePreview>`.
class AudienceCard extends StatelessWidget {
  /// Creates the card.
  const AudienceCard({
    required this.audience,
    required this.missing,
    required this.onPick,
    required this.onRemove,
    super.key,
  });

  /// The audience so far.
  final Audience audience;

  /// Whether to say that nobody is picked (after a try to send).
  final bool missing;

  /// Opens the picker.
  final VoidCallback onPick;

  /// The audience without one entry.
  final ValueChanged<Audience> onRemove;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.announcements;
    return HCard(
      elevation: HCardElevation.flat,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HText(t.whoTitle, style: HTextStyle.labelMd),
          HSpace.gap2,
          if (audience.isEmpty)
            HText(
              missing ? t.needAudience : t.nobodyYet,
              style: HTextStyle.bodySm,
              tone: missing ? HTextTone.danger : HTextTone.secondary,
            )
          else
            Wrap(
              spacing: HSpace.x2,
              runSpacing: HSpace.x2,
              children: [
                for (final e in audience.people.entries)
                  HChip(
                    // A saved draft knows people by id until the count names them.
                    e.value.startsWith('#') ? t.personOnDraft : e.value,
                    icon: HIcons.person,
                    deleteLabel: tr.common.remove,
                    onDelete: () =>
                        onRemove(audience.togglePerson(e.key, e.value)),
                  ),
                for (final e in audience.roles.entries)
                  HChip(
                    t.everyRole(role: e.value),
                    icon: HIcons.family,
                    deleteLabel: tr.common.remove,
                    onDelete: () =>
                        onRemove(audience.toggleRole(e.key, e.value)),
                  ),
              ],
            ),
          HSpace.gap3,
          BlocBuilder<
            LookupCubit<Audience, AudiencePreview>,
            ReadState<AudiencePreview>?
          >(
            builder: (context, s) => switch (s) {
              null => const SizedBox.shrink(),
              ReadLoading() => HText(
                t.counting,
                style: HTextStyle.bodySm,
                tone: HTextTone.secondary,
              ),
              ReadFailed(:final failure) => HText(
                failureMessage(failure, tr),
                style: HTextStyle.bodySm,
                tone: HTextTone.danger,
              ),
              ReadReady(:final value) => HText(
                t.reaches(n: value.count),
                style: HTextStyle.titleSm,
                tone: value.count == 0 ? HTextTone.danger : HTextTone.brand,
              ),
            },
          ),
          HSpace.gap3,
          HButton.tonal(
            label: audience.isEmpty ? t.pick : t.changeWho,
            icon: HIcons.add,
            onPressed: onPick,
          ),
        ],
      ),
    );
  }
}
