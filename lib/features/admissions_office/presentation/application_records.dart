import 'package:flutter/widgets.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/models/staff_application.dart';
import 'package:heuser_erp_mobile/features/admissions_office/domain/admissions_rules.dart';
import 'package:heuser_erp_mobile/features/admissions_office/presentation/admissions_labels.dart';

/// The documents: a tally, then each one and its state.
class DocumentsCard extends StatelessWidget {
  /// Creates the card.
  const DocumentsCard({
    required this.documents,
    required this.cleared,
    super.key,
  });

  /// The documents.
  final List<ApplicationDocumentRow> documents;

  /// Whether the office cleared them for interview.
  final bool cleared;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final a = t.admissionsOffice;
    final n = docTally(documents);
    if (documents.isEmpty) {
      return HCard(
        elevation: HCardElevation.flat,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HText(a.documentsTitle, style: HTextStyle.titleSm),
            HSpace.gap1,
            HText(
              a.noDocuments,
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            ),
          ],
        ),
      );
    }
    final summary = [
      a.docsApproved(n: n.approved),
      if (n.pending > 0) a.docsPending(n: n.pending),
      if (n.missing + n.rejected > 0) a.docsMissing(n: n.missing + n.rejected),
      if (cleared) a.docsCleared,
    ].join(' · ');
    return HCard(
      elevation: HCardElevation.flat,
      padding: EdgeInsets.zero,
      clip: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              HSpace.x4,
              HSpace.x4,
              HSpace.x4,
              HSpace.x2,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                HText(a.documentsTitle, style: HTextStyle.titleSm),
                HSpace.gap1,
                HText(
                  summary,
                  style: HTextStyle.bodySm,
                  tone: HTextTone.secondary,
                ),
              ],
            ),
          ),
          for (final d in documents) ...[
            const HDivider(),
            HListTile(
              title: d.name,
              subtitle: d.reason.isEmpty ? null : d.reason,
              showChevron: false,
              trailing: Builder(
                builder: (context) {
                  final s = AdmissionsLabels.document(d.state, t);
                  return HStatusPill(s.label, tone: s.tone);
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// The applicant's contact and the family on the form.
class FamilyCard extends StatelessWidget {
  /// Creates the card.
  const FamilyCard({required this.app, super.key});

  /// The application.
  final StaffApplication app;

  @override
  Widget build(BuildContext context) {
    final a = Translations.of(context).admissionsOffice;
    return HCard(
      elevation: HCardElevation.flat,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HText(a.familyTitle, style: HTextStyle.titleSm),
          HSpace.gap2,
          HKeyValue(label: a.email, value: app.profile.email),
          HKeyValue(label: a.mobile, value: app.profile.mobile),
          if (app.schoolName.isNotEmpty)
            HKeyValue(label: a.school, value: app.schoolName),
          for (final g in app.guardians) ...[
            HSpace.gap2,
            HKeyValue(
              label: a.guardian(
                relation: g.relation.isEmpty ? a.parent : g.relation,
              ),
              value: [
                '${g.firstName} ${g.lastName}'.trim(),
                g.mobile,
                g.email,
              ].where((x) => x.isNotEmpty).join(' · '),
            ),
          ],
        ],
      ),
    );
  }
}

/// Offers and what has been paid against them.
class OffersCard extends StatelessWidget {
  /// Creates the card.
  const OffersCard({required this.offers, super.key});

  /// The offers, newest version first.
  final List<StaffOffer> offers;

  @override
  Widget build(BuildContext context) {
    // Side by side up to 1.3× text; stacked above that, so no label breaks.
    final inline = MediaQuery.textScalerOf(context).scale(1) <= 1.3;
    final a = Translations.of(context).admissionsOffice;
    return HCard(
      elevation: HCardElevation.flat,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HText(a.offersTitle, style: HTextStyle.titleSm),
          for (final o in offers) ...[
            HSpace.gap2,
            HKeyValue(
              label: a.offerVersion(n: o.version),
              value: [
                o.stateLabel,
                if (AdmissionsLabels.date(o.deadline) case final d?)
                  a.deadline(date: d),
              ].join(' · '),
            ),
            for (final i in o.instalments)
              HKeyValue(
                inline: inline,
                label: a.instalment(n: i.sequence),
                value: i.paid
                    ? a.paid(amount: i.amount)
                    : a.due(
                        amount: i.remaining,
                        date: AdmissionsLabels.date(i.dueDate) ?? '—',
                      ),
              ),
          ],
        ],
      ),
    );
  }
}
