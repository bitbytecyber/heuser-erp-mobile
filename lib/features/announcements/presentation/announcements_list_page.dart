import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/announcements/data/models/announcement.dart';
import 'package:heuser_erp_mobile/features/announcements/presentation/announcement_labels.dart';
import 'package:heuser_erp_mobile/features/announcements/presentation/announcements_cubit.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';
import 'package:heuser_erp_mobile/shared/widgets/work_row.dart';

/// Announcements the person may see (theirs, their campus's if they write
/// them, and what they were sent), newest first, by status. "Write" opens
/// the composer for whoever may send; a draft opens in it, anything else
/// opens to read. Reads [AnnouncementsCubit].
class AnnouncementsListPage extends StatelessWidget {
  /// Creates the page.
  const AnnouncementsListPage({required this.onOpen, this.onWrite, super.key});

  /// Opens one; resolves `true` when it changed (a draft sent or saved).
  final Future<bool?> Function(Announcement a) onOpen;

  /// Opens the composer (`null` for a reader).
  final Future<bool?> Function()? onWrite;

  static const _filters = <String?>[null, 'published', 'draft', 'scheduled'];

  static const _placeholder = AnnouncementsPage(
    results: [
      Announcement(id: 0, title: 'An announcement title', status: 'published'),
      Announcement(id: 1, title: 'Another announcement'),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final a = t.announcements;
    final cubit = context.read<AnnouncementsCubit>();
    Future<void> reopen(Future<bool?> f) async {
      if (await f == true) await cubit.refresh();
    }

    return BlocConsumer<AnnouncementsCubit, AnnouncementsState>(
      listenWhen: (x, y) =>
          (x.read is ReadReady &&
              (x.read as ReadReady).refreshing &&
              y.read is ReadReady &&
              (y.read as ReadReady).failure != null) ||
          (x.moreFailure == null && y.moreFailure != null),
      listener: (context, _) => HToast.error(context, t.parent.refreshFailed),
      builder: (context, s) => HLargeTitleScaffold(
        title: a.title,
        refreshLabel: t.common.loading,
        onRefresh: cubit.refresh,
        actions: [
          if (onWrite case final write?)
            HIconButton(
              icon: HIcons.edit,
              semanticsLabel: a.write,
              onPressed: () => unawaited(reopen(write())),
            ),
        ],
        children: [
          Wrap(
            spacing: HSpace.x2,
            runSpacing: HSpace.x2,
            children: [
              for (final f in _filters)
                HChip(
                  _filterName(f, t),
                  selected: s.status == f,
                  onTap: () => unawaited(cubit.select(f)),
                ),
            ],
          ),
          HSpace.gap4,
          ...switch (s.read) {
            ReadLoading() => [
              HSkeleton(
                enabled: true,
                child: _list(context, _placeholder.results, null),
              ),
            ],
            ReadFailed(:final failure) => [
              HCard(
                elevation: HCardElevation.flat,
                child: HEmptyState(
                  compact: true,
                  icon: HIcons.warning,
                  tone: HTone.warning,
                  title: a.loadFailed,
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
                  icon: HIcons.bell,
                  title: s.status == 'draft' ? a.noDrafts : a.empty,
                  message: onWrite == null ? a.emptyReader : a.emptyWriter,
                ),
              ),
            ],
            ReadReady(:final value) => [
              _list(
                context,
                value.results,
                (x) => unawaited(reopen(onOpen(x))),
              ),
              if (value.next != null) ...[
                HSpace.gap3,
                HButton.ghost(
                  label: a.more(n: value.count - value.results.length),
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

  String _filterName(String? f, Translations t) => switch (f) {
    'published' => t.announcements.filterSent,
    'draft' => t.announcements.filterDrafts,
    'scheduled' => t.announcements.filterScheduled,
    _ => t.announcements.filterAll,
  };

  Widget _list(
    BuildContext context,
    List<Announcement> rows,
    void Function(Announcement)? onTap,
  ) {
    final t = Translations.of(context);
    return HCard(
      elevation: HCardElevation.flat,
      padding: EdgeInsets.zero,
      clip: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, x) in rows.indexed) ...[
            if (i > 0) const HDivider(),
            WorkRow(
              title: x.title,
              line: [
                AnnouncementLabels.priority(x.priority, t),
                AnnouncementLabels.audience(x, t),
              ].nonNulls.join(' · '),
              detail: AnnouncementLabels.when(x),
              pill: (
                label: AnnouncementLabels.status(x.status, t),
                tone: AnnouncementLabels.statusTone(x.status),
              ),
              onTap: onTap == null ? null : () => onTap(x),
            ),
          ],
        ],
      ),
    );
  }
}
