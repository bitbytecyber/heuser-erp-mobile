import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/restriction.dart';
import 'package:intl/intl.dart';

/// A Restriction replaces the scoreboard: what it is, the server's own
/// explanation, and the office / reason / since when given. Where the page
/// passes them, the two ways that stay open: the overview (always readable)
/// and, while suspended, Appeals.
class RestrictionView extends StatelessWidget {
  /// Creates the view.
  const RestrictionView({
    required this.restriction,
    this.onOverview,
    this.onAppeals,
    this.showPullHint = true,
    super.key,
  });

  /// The restriction in force.
  final Restriction restriction;

  /// Opens the overview.
  final VoidCallback? onOverview;

  /// Opens Appeals (shown only while suspended).
  final VoidCallback? onAppeals;

  /// "Pull down to check again" (off where the page cannot be pulled).
  final bool showPullHint;

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.student.restriction;
    final r = restriction;
    final (title, icon) = switch (r.code) {
      RestrictionCode.calledToOffice => (t.calledToOffice, HIcons.school),
      RestrictionCode.suspended => (t.suspended, HIcons.lock),
      RestrictionCode.portalFrozen => (t.portalFrozen, HIcons.hourglass),
      RestrictionCode.crpBlocked => (t.crpBlocked, HIcons.shield),
      RestrictionCode.unknown => (t.unknown, HIcons.info),
    };
    final since = r.since;
    final facts = [
      if (r.office != null) (t.office, r.office!),
      if (r.reason != null) (t.reason, r.reason!),
      if (since != null)
        (
          t.since,
          DateFormat(r.sinceHasTime ? 'd MMM yyyy, H:mm' : 'd MMM yyyy')
              .format(since),
        ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HEmptyState(
          icon: icon,
          title: title,
          message: r.detail.isEmpty ? null : r.detail,
        ),
        if (facts.isNotEmpty) ...[
          HSpace.gap4,
          HCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, (label, value)) in facts.indexed) ...[
                  if (i > 0) HSpace.gap3,
                  HKeyValue(label: label, value: value),
                ],
              ],
            ),
          ),
        ],
        if (onAppeals != null && r.code == RestrictionCode.suspended) ...[
          HSpace.gap4,
          HButton.filled(
            label: tr.student.overview.openAppeals,
            icon: HIcons.review,
            onPressed: onAppeals,
          ),
        ],
        if (onOverview != null) ...[
          HSpace.gap3,
          HButton.outline(
            label: tr.student.overview.seeOverview,
            icon: HIcons.person,
            onPressed: onOverview,
          ),
        ],
        if (showPullHint) ...[
          HSpace.gap4,
          HText(
            t.pullToCheck,
            style: HTextStyle.bodySm,
            tone: HTextTone.tertiary,
            align: TextAlign.center,
          ),
        ],
      ],
    );
  }
}
