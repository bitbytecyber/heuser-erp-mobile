import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/domain/results_rules.dart';
import 'package:heuser_erp_mobile/features/student/presentation/results/reports_section.dart';
import 'package:heuser_erp_mobile/features/student/presentation/results/result_rows.dart';
import 'package:heuser_erp_mobile/features/student/presentation/results/results_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/issued_report.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_records.dart';
import 'package:heuser_erp_mobile/shared/student_record/data/models/student_results.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/results/student_pdf_cubit.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/restriction_view.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/server_text.dart';

/// The Student portal's Results tab: assessments coming up, marks so far and
/// issued reports with the transcript. Reads [ResultsBloc] and
/// [StudentPdfCubit] from the route.
class ResultsPage extends StatefulWidget {
  /// Creates the page.
  const ResultsPage({
    this.title,
    this.header,
    this.footer,
    this.showTranscript = true,
    super.key,
  });

  /// The page title; "Results" by default.
  final String? title;

  /// Above the sections (the parent portal's child switcher).
  final Widget? header;

  /// Below the sections (the parent portal's links to more records).
  final Widget? footer;

  /// Lists the transcript among the reports (the student's own portal only).
  final bool showTranscript;

  @override
  State<ResultsPage> createState() => _ResultsPageState();
}

class _ResultsPageState extends State<ResultsPage> {
  late final AppLifecycleListener _lifecycle = AppLifecycleListener(
    onResume: () => context.read<ResultsBloc>().add(
      const ResultsEvent.refreshed(force: true),
    ),
  );

  @override
  void initState() {
    super.initState();
    _lifecycle; // ignore: unnecessary_statements, creates the listener
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    final bloc = context.read<ResultsBloc>()
      ..add(const ResultsEvent.refreshed(force: true));
    await bloc.stream
        .firstWhere(
          (s) => switch (s) {
            ResultsReady(:final refreshing) => !refreshing,
            ResultsLoading() => false,
            ResultsFailed() || ResultsRestricted() => true,
          },
        )
        .timeout(const Duration(seconds: 15), onTimeout: () => bloc.state);
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    return MultiBlocListener(
      listeners: [
        BlocListener<ResultsBloc, ResultsState>(
          listenWhen: (a, b) =>
              a is ResultsReady &&
              a.refreshing &&
              b is ResultsReady &&
              b.failure != null,
          listener: (context, _) =>
              HToast.error(context, t.student.refreshFailed),
        ),
        BlocListener<StudentPdfCubit, StudentPdfState>(
          // A PDF that would not open; the finance lock's own text included.
          listenWhen: (a, b) => a.seq != b.seq && b.failure != null,
          listener: (context, s) =>
              HToast.error(context, serverText(s.failure!, t)),
        ),
      ],
      child: BlocBuilder<ResultsBloc, ResultsState>(
        builder: (context, state) => HLargeTitleScaffold(
          title: widget.title ?? t.student.results.title,
          showBack: false,
          refreshLabel: t.common.loading,
          onRefresh: _refresh,
          children: switch (state) {
            ResultsLoading() => [
              ?widget.header,
              const HSkeleton(enabled: true, child: _Sections(_placeholder)),
            ],
            ResultsFailed(:final failure) => [
              ?widget.header,
              HCard(
                elevation: HCardElevation.flat,
                child: HEmptyState(
                  compact: true,
                  icon: HIcons.warning,
                  tone: HTone.warning,
                  title: t.student.results.loadFailedTitle,
                  message: failureMessage(failure, t),
                  actionLabel: t.common.retry,
                  onAction: () => context.read<ResultsBloc>().add(
                    const ResultsEvent.refreshed(force: true),
                  ),
                ),
              ),
            ],
            ResultsRestricted(:final restriction) => [
              RestrictionView(restriction: restriction),
            ],
            ResultsReady(:final records) => [
              ?widget.header,
              _Sections(records, showTranscript: widget.showTranscript),
              ?widget.footer,
            ],
          },
        ),
      ),
    );
  }

  static const _mark = MarkRow(
    subject: 'Subject name',
    title: 'Assessment title',
    date: '2026-01-01',
    marks: 40,
    maxMarks: 50,
    percent: 80,
  );

  static const _placeholder = StudentRecords(
    results: StudentResults(
      marks: [_mark, _mark, _mark],
      upcoming: [
        UpcomingAssessment(
          subject: 'Subject name',
          date: '2026-01-01',
          kind: 'Assessment',
        ),
      ],
    ),
    reports: [IssuedReport(id: 0, title: 'Report title', period: 'Period')],
  );
}

/// The three sections, in order.
class _Sections extends StatelessWidget {
  const _Sections(this.records, {this.showTranscript = true});
  final StudentRecords records;
  final bool showTranscript;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.results;
    final r = records.results;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionCard(
          title: t.comingUp,
          empty: t.noUpcoming,
          rows: [for (final a in soonestFirst(r.upcoming)) UpcomingRow(a)],
        ),
        HSpace.gap4,
        SectionCard(
          title: t.marks,
          empty: t.noMarks,
          rows: [for (final m in r.marks) MarkRowView(m)],
        ),
        HSpace.gap4,
        ReportsSection(records: records, showTranscript: showTranscript),
      ],
    );
  }
}
