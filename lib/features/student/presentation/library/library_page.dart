import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_library.dart';
import 'package:heuser_erp_mobile/features/student/presentation/library/catalog_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/library/catalog_section.dart';
import 'package:heuser_erp_mobile/features/student/presentation/library/loans_bloc.dart';
import 'package:heuser_erp_mobile/features/student/presentation/library/loans_section.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/restriction_view.dart';

/// The two halves of the Library page, as on the web.
enum LibraryTab {
  /// My loans.
  loans,

  /// The catalogue.
  catalog,
}

/// Library (web `/student/library`): the student's loans (past due first,
/// fines owed, returned) and the campus catalogue to search. Reads
/// [LoansBloc]; the catalogue reads [CatalogBloc] once opened.
class LibraryPage extends StatefulWidget {
  /// Creates the page.
  const LibraryPage({this.clock, super.key});

  /// Today, for due dates (tests).
  final DateTime Function()? clock;

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  LibraryTab _tab = LibraryTab.loans;

  static const _placeholder = LibraryLoans(
    count: 2,
    items: [
      LibraryLoan(
        title: 'A book title on loan',
        author: 'Author name',
        dueDate: '2026-12-06',
      ),
      LibraryLoan(
        title: 'Another book title',
        author: 'Author name',
        dueDate: '2026-12-12',
      ),
    ],
  );

  Future<void> _refresh() async {
    if (_tab == LibraryTab.catalog) {
      context.read<CatalogBloc>().add(const CatalogEvent.refreshed());
    }
    final bloc = context.read<LoansBloc>()..add(const LoansEvent.refreshed());
    await bloc.stream
        .firstWhere((s) => s is! LoansReady || !s.refreshing)
        .timeout(const Duration(seconds: 15), onTimeout: () => bloc.state);
  }

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final today = (widget.clock ?? DateTime.now)();
    return BlocListener<LoansBloc, LoansState>(
      listenWhen: (a, b) =>
          a is LoansReady &&
          a.refreshing &&
          b is LoansReady &&
          b.failure != null,
      listener: (context, _) => HToast.error(context, t.student.refreshFailed),
      child: BlocBuilder<LoansBloc, LoansState>(
        builder: (context, state) => HLargeTitleScaffold(
          title: t.student.library.title,
          refreshLabel: t.common.loading,
          onRefresh: _refresh,
          children: switch (state) {
            LoansRestricted(:final restriction) => [
              RestrictionView(restriction: restriction),
            ],
            LoansFailed(:final failure) when failure is ModuleDisabled => [
              _off(context),
            ],
            _ => [_tabs(context), HSpace.gap4, _content(context, state, today)],
          },
        ),
      ),
    );
  }

  Widget _tabs(BuildContext context) {
    final t = Translations.of(context).student.library;
    return HSegmented<LibraryTab>(
      segments: [
        HSegment(value: LibraryTab.loans, label: t.loansTab),
        HSegment(value: LibraryTab.catalog, label: t.catalogTab),
      ],
      value: _tab,
      onChanged: (v) {
        unawaited(HHaptics.selection());
        setState(() => _tab = v);
      },
    );
  }

  Widget _content(BuildContext context, LoansState state, DateTime today) {
    final tr = Translations.of(context);
    if (_tab == LibraryTab.catalog) return const CatalogSection();
    return switch (state) {
      LoansLoading() || LoansRestricted() => HSkeleton(
        enabled: true,
        child: LoansSection(loans: _placeholder, today: today),
      ),
      LoansFailed(:final failure) => HCard(
        elevation: HCardElevation.flat,
        child: HEmptyState(
          compact: true,
          icon: HIcons.warning,
          tone: HTone.warning,
          title: tr.student.library.loadFailedTitle,
          message: failureMessage(failure, tr),
          actionLabel: tr.common.retry,
          onAction: () =>
              context.read<LoansBloc>().add(const LoansEvent.refreshed()),
        ),
      ),
      LoansReady(:final loans) => LoansSection(loans: loans, today: today),
    };
  }

  Widget _off(BuildContext context) {
    final t = Translations.of(context).student.library;
    return HCard(
      elevation: HCardElevation.flat,
      child: HEmptyState(
        compact: true,
        icon: HIcons.lock,
        tone: HTone.neutral,
        title: t.offTitle,
        message: t.offMessage,
      ),
    );
  }
}
