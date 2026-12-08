import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/presentation/records/appeals_bloc.dart';

/// The Me tab's "Your record" rows: Overview, Subject changes and Appeals,
/// the last with how many decisions can still be appealed in time (from
/// the route's [AppealsBloc]).
class RecordLinks extends StatelessWidget {
  /// Creates the section.
  const RecordLinks({
    required this.onOverview,
    required this.onChanges,
    required this.onAppeals,
    super.key,
  });

  /// Opens the overview.
  final VoidCallback onOverview;

  /// Opens Subject changes.
  final VoidCallback onChanges;

  /// Opens Appeals.
  final VoidCallback onAppeals;

  /// Appealable decisions still in time in [s] (0 when unknown).
  static int toAppeal(AppealsState s) => switch (s) {
    AppealsReady(:final appeals) =>
      appeals.appealable.where((a) => a.inTime).length,
    _ => 0,
  };

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.records;
    final n = context.select<AppealsBloc, int>((b) => toAppeal(b.state));
    return HListSection(
      header: t.section,
      children: [
        HListTile(
          icon: HIcons.person,
          title: t.overviewRow,
          subtitle: t.overviewRowHint,
          onTap: onOverview,
        ),
        HListTile(
          icon: HIcons.studies,
          tone: HTone.info,
          title: t.changesRow,
          onTap: onChanges,
        ),
        HListTile(
          icon: HIcons.review,
          tone: HTone.neutral,
          title: t.appealsRow,
          additionalInfo: n == 0 ? null : t.toAppeal(n: n),
          onTap: onAppeals,
        ),
      ],
    );
  }
}
