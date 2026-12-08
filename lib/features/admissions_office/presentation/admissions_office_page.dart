import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/models/office_rows.dart';
import 'package:heuser_erp_mobile/features/admissions_office/domain/admissions_repository.dart';
import 'package:heuser_erp_mobile/features/admissions_office/domain/admissions_rules.dart';
import 'package:heuser_erp_mobile/features/admissions_office/presentation/admissions_labels.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// The admissions office on the go: today's interviews and trials in time
/// order, the proposed rejections waiting on the approver (and the offers,
/// which are decided on the web), and the way into every application.
/// Reads `ReadCubit<AdmissionsDay>`.
class AdmissionsOfficePage extends StatelessWidget {
  /// Creates the page.
  const AdmissionsOfficePage({
    required this.onApplication,
    required this.onAll,
    super.key,
  });

  /// Opens an application (with the proposed rejection's reason, if any);
  /// resolves `true` when something on it changed.
  final Future<bool?> Function(int id, String name, String? rejectionReason)
  onApplication;

  /// Opens every application.
  final VoidCallback onAll;

  static const AdmissionsDay _placeholder = (
    sessions: [
      OfficeSession(
        application: 0,
        name: 'Applicant name',
        reference: 'HEU-00000',
        at: '2026-01-05T05:00:00Z',
        bucket: 'upcoming',
      ),
      OfficeSession(
        application: 1,
        name: 'Applicant name',
        reference: 'HEU-00001',
        at: '2026-01-05T05:30:00Z',
        bucket: 'upcoming',
      ),
    ],
    approvals: null,
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final a = t.admissionsOffice;
    final read = context.read<ReadCubit<AdmissionsDay>>();
    Future<void> open(int id, String name, String? reason) async {
      if (await onApplication(id, name, reason) == true) await read.refresh();
    }

    return ReadPage<AdmissionsDay>(
      title: a.title,
      failedTitle: a.loadFailed,
      placeholder: _placeholder,
      header: HButton.tonal(
        label: a.allApplications,
        icon: HIcons.search,
        onPressed: onAll,
      ),
      builder: (context, day) {
        final rejections = day.approvals?.rejections ?? const [];
        final offers = day.approvals?.offers ?? const [];
        final sessions = inTimeOrder(day.sessions);
        return [
          if (rejections.isNotEmpty || offers.isNotEmpty) ...[
            _Section(
              title: a.waitingTitle,
              children: [
                for (final r in rejections)
                  WorkRow(
                    title: r.candidate,
                    line: [r.reference, a.rejectionProposed].join(' · '),
                    detail: r.reason,
                    pill: (label: a.decide, tone: HTone.warning),
                    onTap: () => unawaited(
                      open(r.application, r.candidate, r.reason ?? ''),
                    ),
                  ),
                for (final o in offers)
                  WorkRow(
                    title: o.candidate,
                    line: [
                      o.reference,
                      a.offerVersion(n: o.version),
                    ].join(' · '),
                    detail: a.offerOnWeb,
                    pill: o.held
                        ? (label: a.offerHeld, tone: HTone.neutral)
                        : (label: a.offerWaiting, tone: HTone.brand),
                    onTap: () =>
                        unawaited(open(o.application, o.candidate, null)),
                  ),
              ],
            ),
            HSpace.gap6,
          ],
          _Section(
            title: a.todayTitle(n: sessions.length),
            empty: sessions.isEmpty ? a.noSessions : null,
            children: [
              for (final s in sessions)
                WorkRow(
                  title: s.name,
                  line: [
                    ?AdmissionsLabels.time(s.at),
                    if (s.kind == 'trial')
                      a.trial(sport: s.sport ?? '')
                    else
                      a.interview,
                    s.reference,
                  ].join(' · '),
                  detail: s.who?.name.isNotEmpty ?? false
                      ? a.withWho(name: s.who!.name)
                      : a.noInterviewer,
                  pill: AdmissionsLabels.bucket(s.bucket, t),
                  onTap: () => unawaited(open(s.application, s.name, null)),
                ),
            ],
          ),
          HSpace.gap4,
          HText(a.webNote, style: HTextStyle.bodySm, tone: HTextTone.tertiary),
        ];
      },
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children, this.empty});

  final String title;
  final List<Widget> children;
  final String? empty;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      HText(title, style: HTextStyle.titleMd),
      HSpace.gap2,
      HCard(
        elevation: HCardElevation.flat,
        padding: empty == null
            ? EdgeInsets.zero
            : const EdgeInsets.all(HSpace.x4),
        clip: true,
        child: empty != null
            ? HText(empty!, style: HTextStyle.bodySm, tone: HTextTone.secondary)
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (i, c) in children.indexed) ...[
                    if (i > 0) const HDivider(),
                    c,
                  ],
                ],
              ),
      ),
    ],
  );
}
