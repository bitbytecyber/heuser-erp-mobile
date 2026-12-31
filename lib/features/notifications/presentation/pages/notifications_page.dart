import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/notifications/data/models/inbox_item.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/notification_link.dart';
import 'package:heuser_erp_mobile/features/notifications/presentation/bloc/notifications_bloc.dart';
import 'package:heuser_erp_mobile/features/notifications/presentation/cubit/unread_cubit.dart';
import 'package:heuser_erp_mobile/features/notifications/presentation/widgets/notification_card.dart';
import 'package:heuser_erp_mobile/features/notifications/presentation/widgets/notifications_skeleton.dart';

/// Notifications tab: the inbox, newest first. Reads [NotificationsBloc]
/// from the route and the shell's [UnreadCubit].
class NotificationsPage extends StatelessWidget {
  /// Creates the page.
  const NotificationsPage({required this.onOpenLink, super.key});

  /// Opens a notification's in-app destination.
  final bool Function(AppLink) onOpenLink;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    return MultiBlocListener(
      listeners: [
        BlocListener<UnreadCubit, UnreadState>(
          // A live push: show it at the top of the list.
          listenWhen: (a, b) => a.pushSeq != b.pushSeq,
          listener: (context, _) => context.read<NotificationsBloc>().add(
            const NotificationsEvent.refreshed(),
          ),
        ),
        BlocListener<NotificationsBloc, NotificationsState>(
          // A read / dismiss / read-all settled on the server: the count
          // read now includes it.
          listenWhen: (a, b) => a.readSyncSeq != b.readSyncSeq,
          listener: (context, _) =>
              unawaited(context.read<UnreadCubit>().refresh()),
        ),
        BlocListener<NotificationsBloc, NotificationsState>(
          listenWhen: (a, b) =>
              a.actionFailureSeq != b.actionFailureSeq &&
              b.actionFailure != null,
          listener: (context, s) =>
              HToast.error(context, failureMessage(s.actionFailure!, t)),
        ),
      ],
      child: BlocBuilder<NotificationsBloc, NotificationsState>(
        builder: (context, state) {
          final bloc = context.read<NotificationsBloc>();
          return NotificationListener<ScrollNotification>(
            onNotification: (n) {
              if (state.items.isNotEmpty && n.metrics.extentAfter < 400) {
                bloc.add(const NotificationsEvent.moreRequested());
              }
              return false;
            },
            child: HLargeTitleScaffold(
              title: t.notifications.title,
              showBack: false,
              refreshLabel: t.common.loading,
              actions: [
                if (state.anyUnread)
                  HButton.ghost(
                    label: t.notifications.markAllRead,
                    size: HButtonSize.sm,
                    onPressed: () {
                      bloc.add(const NotificationsEvent.allRead());
                      context.read<UnreadCubit>().set(0);
                    },
                  ),
              ],
              onRefresh: () async {
                bloc.add(const NotificationsEvent.refreshed());
                unawaited(context.read<UnreadCubit>().refresh());
                await bloc.stream
                    .firstWhere((s) => !s.loading)
                    .timeout(
                      const Duration(seconds: 15),
                      onTimeout: () => bloc.state,
                    );
              },
              slivers: _slivers(context, state, t),
            ),
          );
        },
      ),
    );
  }

  List<Widget> _slivers(
    BuildContext context,
    NotificationsState state,
    Translations t,
  ) {
    final bloc = context.read<NotificationsBloc>();
    Widget fill(Widget child) =>
        SliverFillRemaining(hasScrollBody: false, child: Center(child: child));
    if (state.loading) {
      // Layout-exact skeleton: the real group header and cards, shimmering.
      return const [SliverToBoxAdapter(child: NotificationsSkeleton())];
    }
    final f = state.failure;
    if (f != null && state.items.isEmpty) {
      return [
        fill(
          HEmptyState(
            icon: HIcons.warning,
            tone: HTone.warning,
            title: t.notifications.loadFailed,
            message: failureMessage(f, t),
            actionLabel: t.common.retry,
            onAction: () => bloc.add(const NotificationsEvent.refreshed()),
          ),
        ),
      ];
    }
    if (state.items.isEmpty) {
      return [
        fill(
          HEmptyState(
            icon: HIcons.bell,
            tone: HTone.neutral,
            title: t.notifications.emptyTitle,
            message: t.notifications.emptyBody,
          ),
        ),
      ];
    }
    final now = DateTime.now();
    bool isToday(InboxItem i) {
      final d = i.createdAtTime;
      return d != null &&
          d.year == now.year &&
          d.month == now.month &&
          d.day == now.day;
    }

    final today = state.items.where(isToday).toList();
    final earlier = state.items.where((i) => !isToday(i)).toList();
    return [
      if (today.isNotEmpty) ..._group(context, t.notifications.today, today),
      if (earlier.isNotEmpty)
        ..._group(context, t.notifications.earlier, earlier),
      if (state.loadingMore)
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(HSpace.x4),
            child: Center(child: HSpinner()),
          ),
        ),
    ];
  }

  List<Widget> _group(
    BuildContext context,
    String label,
    List<InboxItem> items,
  ) {
    final bloc = context.read<NotificationsBloc>();
    final t = Translations.of(context);
    return [
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(
          HSpace.gutter,
          HSpace.x3,
          HSpace.gutter,
          HSpace.x2,
        ),
        sliver: SliverToBoxAdapter(
          child: HText(
            label.toUpperCase(),
            style: HTextStyle.labelSm,
            tone: HTextTone.secondary,
          ),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: HSpace.gutter),
        sliver: SliverList.separated(
          itemCount: items.length,
          separatorBuilder: (_, _) => HSpace.gap2,
          itemBuilder: (context, i) {
            final item = items[i];
            return Dismissible(
              key: ValueKey(item.id),
              direction: DismissDirection.endToStart,
              background: const _DismissBackground(),
              // No undo: the swipe itself is the confirmation, felt as a
              // haptic. A refused dismissal puts the row back.
              onDismissed: (_) {
                HHaptics.success().ignore();
                bloc.add(NotificationsEvent.dismissed(item.id));
              },
              child: HContextMenu(
                actions: [
                  HMenuAction(
                    label: t.notifications.open,
                    icon: HIcons.chevronRight,
                    onPressed: () => _open(context, item),
                  ),
                  HMenuAction(
                    label: t.notifications.dismiss,
                    icon: HIcons.delete,
                    destructive: true,
                    onPressed: () {
                      HHaptics.success().ignore();
                      bloc.add(NotificationsEvent.dismissed(item.id));
                    },
                  ),
                ],
                child: NotificationCard(
                  item: item,
                  onTap: () => _open(context, item),
                ),
              ),
            );
          },
        ),
      ),
    ];
  }

  void _open(BuildContext context, InboxItem item) {
    // The badge is re-read once the server has marked it (readSyncSeq).
    context.read<NotificationsBloc>().add(NotificationsEvent.opened(item));
    final link = AppLink.parse(item.link);
    if (link != null && onOpenLink(link)) return;
    // No screen for it here: the whole message (the card clips it).
    unawaited(
      HDialog.show<void>(
        context,
        builder: (context) => HDialog(
          title: item.title,
          message: item.body,
          actions: [
            HButton.filled(
              label: Translations.of(context).common.close,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}

/// Behind a row being swiped away: the danger tint with a bin at the end.
class _DismissBackground extends StatelessWidget {
  const _DismissBackground();

  @override
  Widget build(BuildContext context) {
    final c = context.h.colors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: c.dangerSoft,
        borderRadius: const BorderRadius.all(Radius.circular(HRadius.lg)),
      ),
      child: const Align(
        alignment: Alignment.centerRight,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: HSpace.x5),
          child: HIcon(HIcons.delete, tone: HTextTone.danger),
        ),
      ),
    );
  }
}
