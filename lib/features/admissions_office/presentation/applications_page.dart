import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/admissions_office/data/models/office_rows.dart';
import 'package:heuser_erp_mobile/features/admissions_office/domain/admissions_rules.dart';
import 'package:heuser_erp_mobile/features/admissions_office/presentation/admissions_labels.dart';
import 'package:heuser_erp_mobile/features/admissions_office/presentation/applications_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// Every application (drafts aside), newest first: search by name,
/// reference or email, narrow by status, more on demand. A row opens the
/// application. Reads [ApplicationsCubit].
class OfficeApplicationsPage extends StatefulWidget {
  /// Creates the page.
  const OfficeApplicationsPage({required this.onOpen, super.key});

  /// Opens one.
  final void Function(ApplicationRow row) onOpen;

  @override
  State<OfficeApplicationsPage> createState() => _ApplicationsPageState();
}

class _ApplicationsPageState extends State<OfficeApplicationsPage> {
  static const _pause = Duration(milliseconds: 350);
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _changed(String q) {
    _debounce?.cancel();
    _debounce = Timer(
      _pause,
      () => unawaited(context.read<ApplicationsCubit>().search(q)),
    );
  }

  static const _placeholder = [
    ApplicationRow(
      id: 0,
      fullName: 'Applicant name',
      reference: 'HEU-00000',
      statusLabel: 'Under review',
    ),
    ApplicationRow(
      id: 1,
      fullName: 'Applicant name',
      reference: 'HEU-00001',
      statusLabel: 'Under review',
    ),
    ApplicationRow(
      id: 2,
      fullName: 'Applicant name',
      reference: 'HEU-00002',
      statusLabel: 'Under review',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final a = t.admissionsOffice;
    final cubit = context.read<ApplicationsCubit>();
    return BlocConsumer<ApplicationsCubit, ApplicationsState>(
      listenWhen: (x, y) => x.moreFailure == null && y.moreFailure != null,
      listener: (context, s) =>
          HToast.error(context, failureMessage(s.moreFailure!, t)),
      builder: (context, s) => HLargeTitleScaffold(
        title: a.applicationsTitle,
        refreshLabel: t.common.loading,
        onRefresh: cubit.refresh,
        children: [
          HTextField(
            hint: a.searchHint,
            leadingIcon: HIcons.search,
            textInputAction: TextInputAction.search,
            onChanged: _changed,
          ),
          HSpace.gap3,
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final st in [null, ...applicationStatuses]) ...[
                  HChip(
                    st == null ? a.everyStatus : AdmissionsLabels.status(st, t),
                    selected: s.status == st,
                    onTap: () => unawaited(cubit.filter(st)),
                  ),
                  HSpace.hgap2,
                ],
              ],
            ),
          ),
          HSpace.gap4,
          ...switch (s.read) {
            ReadLoading() => [
              HSkeleton(enabled: true, child: _list(context, _placeholder)),
            ],
            ReadFailed(:final failure) => [
              HCard(
                elevation: HCardElevation.flat,
                child: HEmptyState(
                  compact: true,
                  icon: HIcons.warning,
                  tone: HTone.warning,
                  title: a.listFailed,
                  message: failureMessage(failure, t),
                  actionLabel: t.common.retry,
                  onAction: () => unawaited(cubit.refresh()),
                ),
              ),
            ],
            ReadReady(:final value) when value.results.isEmpty => [
              HCard(
                elevation: HCardElevation.flat,
                child: HEmptyState(
                  compact: true,
                  icon: HIcons.search,
                  title: a.noneFound,
                  message: a.noneFoundBody,
                ),
              ),
            ],
            ReadReady(:final value) => [
              HText(
                a.count(n: value.count),
                style: HTextStyle.bodySm,
                tone: HTextTone.secondary,
              ),
              HSpace.gap2,
              _list(context, value.results),
              if (value.next != null) ...[
                HSpace.gap3,
                HButton.ghost(
                  label: t.common.more,
                  loading: s.loadingMore,
                  onPressed: () => unawaited(cubit.loadMore()),
                ),
              ],
            ],
          },
        ],
      ),
    );
  }

  Widget _list(BuildContext context, List<ApplicationRow> rows) => HCard(
    elevation: HCardElevation.flat,
    padding: EdgeInsets.zero,
    clip: true,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, r) in rows.indexed) ...[
          if (i > 0) const HDivider(),
          WorkRow(
            title: r.fullName,
            line: [
              r.reference,
              r.level,
              ?r.school,
            ].where((x) => x.isNotEmpty).join(' · '),
            detail: [
              if (AdmissionsLabels.date(r.submittedAt) case final d?)
                Translations.of(context).admissionsOffice.submitted(date: d),
              ?r.officerName,
            ].join(' · '),
            pill: (label: r.statusLabel, tone: HTone.neutral),
            onTap: () => widget.onOpen(r),
          ),
        ],
      ],
    ),
  );
}
