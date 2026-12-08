import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/student/data/models/student_library.dart';
import 'package:heuser_erp_mobile/features/student/presentation/library/catalog_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// "Catalogue": search the campus library by title, author or shelf mark,
/// with how many copies are on the shelf. Reads [CatalogBloc].
class CatalogSection extends StatelessWidget {
  /// Creates the section.
  const CatalogSection({super.key});

  static const _placeholder = [
    CatalogBook(
      id: 1,
      title: 'A book title in the catalogue',
      author: 'Author name',
      classificationNo: '540 ABC',
      available: 2,
      totalStock: 4,
    ),
    CatalogBook(
      id: 2,
      title: 'A book title',
      author: 'Author name',
      classificationNo: '004 ABC',
      available: 1,
      totalStock: 3,
    ),
    CatalogBook(
      id: 3,
      title: 'A longer book title in the catalogue',
      author: 'Author name',
      classificationNo: '823 ABC',
      totalStock: 2,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final tr = Translations.of(context);
    final t = tr.student.library;
    final bloc = context.read<CatalogBloc>();
    final state = context.watch<CatalogBloc>().state;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HTextField(
          // Back from My loans, the field shows what is still searched for.
          initialValue: switch (state) {
            CatalogLoading(:final query) ||
            CatalogReady(:final query) ||
            CatalogFailed(:final query) => query,
          },
          hint: t.searchHint,
          leadingIcon: HIcons.search,
          autocorrect: false,
          onChanged: (q) => bloc.add(CatalogEvent.searched(q)),
        ),
        HSpace.gap4,
        switch (state) {
          CatalogLoading() => HSkeleton(
            enabled: true,
            child: _list(context, _placeholder, 3, ''),
          ),
          CatalogFailed(:final failure) => HCard(
            elevation: HCardElevation.flat,
            child: HEmptyState(
              compact: true,
              icon: HIcons.warning,
              tone: HTone.warning,
              title: t.catalogFailed,
              message: failureMessage(failure, tr),
              actionLabel: tr.common.retry,
              onAction: () => bloc.add(const CatalogEvent.refreshed()),
            ),
          ),
          CatalogReady(
            :final books,
            :final count,
            :final query,
            :final loadingMore,
          ) =>
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _list(context, books, count, query),
                if (books.length < count) ...[
                  HSpace.gap3,
                  HButton.tonal(
                    label: t.showMore(n: count - books.length),
                    loading: loadingMore,
                    onPressed: loadingMore
                        ? null
                        : () => bloc.add(const CatalogEvent.moreRequested()),
                  ),
                ],
              ],
            ),
        },
      ],
    );
  }

  Widget _list(
    BuildContext context,
    List<CatalogBook> books,
    int count,
    String query,
  ) {
    final t = Translations.of(context).student.library;
    return SectionCard(
      title: query.isEmpty ? t.catalogTitle : t.resultsFor(query: query),
      empty: query.isEmpty ? t.catalogEmpty : t.noMatches,
      lead: books.isEmpty
          ? null
          : HText(
              t.titles(n: count),
              style: HTextStyle.bodySm,
              tone: HTextTone.secondary,
            ),
      rows: [for (final b in books) _BookRow(b)],
    );
  }
}

class _BookRow extends StatelessWidget {
  const _BookRow(this.book);
  final CatalogBook book;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context).student.library;
    final b = book;
    final shelf = b.classificationNo.isNotEmpty
        ? b.classificationNo
        : b.accessionNo;
    final line = [b.author, shelf].where((s) => s.isNotEmpty).join(' · ');
    return Padding(
      padding: const EdgeInsets.all(HSpace.x3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HText(b.title, style: HTextStyle.titleSm),
          if (line.isNotEmpty)
            HText(line, style: HTextStyle.bodySm, tone: HTextTone.secondary),
          HSpace.gap2,
          if (b.available > 0)
            HStatusPill(
              t.available(n: b.available, total: b.totalStock),
              tone: HTone.success,
            )
          else
            HStatusPill(t.allOut),
        ],
      ),
    );
  }
}
