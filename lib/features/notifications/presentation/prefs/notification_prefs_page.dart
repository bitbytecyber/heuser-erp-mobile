import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/notifications/data/models/notification_prefs.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/parent_categories.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/pref_audience.dart';
import 'package:heuser_erp_mobile/features/notifications/domain/preference_matrix.dart';
import 'package:heuser_erp_mobile/features/notifications/presentation/prefs/category_rows.dart';
import 'package:heuser_erp_mobile/features/notifications/presentation/prefs/delivery_card.dart';
import 'package:heuser_erp_mobile/features/notifications/presentation/prefs/notification_prefs_bloc.dart';
import 'package:heuser_erp_mobile/shared/student_record/presentation/widgets/section_card.dart';

/// Notification preferences: quiet hours and the summary, then the
/// student's categories in a few groups with a chip per channel. Reads
/// [NotificationPrefsBloc].
class NotificationPrefsPage extends StatelessWidget {
  /// Creates the page.
  const NotificationPrefsPage({
    this.audience = PrefAudience.student,
    super.key,
  });

  /// Whose categories: a student's, a Guardian's (the Ward's `parent.*` ones
  /// first, locked ones "required by college policy") or a teacher's.
  final PrefAudience audience;

  static const _placeholder = NotificationPrefs(
    categories: [
      NotificationCategory(
        id: 0,
        key: 'announcement.general',
        label: 'General announcement',
        description: 'School-wide or campus announcements.',
        defaultTransports: ['in_app', 'push'],
      ),
      NotificationCategory(
        id: 1,
        key: 'announcement.emergency',
        label: 'Emergency announcement',
        description: 'Urgent school-wide or campus alerts.',
        defaultTransports: ['in_app', 'push'],
      ),
      NotificationCategory(
        id: 2,
        key: 'timetable.updated',
        label: 'Timetable updated',
        description: 'Your published timetable changed.',
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final bloc = context.read<NotificationPrefsBloc>();
    return BlocListener<NotificationPrefsBloc, NotificationPrefsState>(
      listenWhen: (a, b) =>
          b is NotificationPrefsReady &&
          b.saveFailure != null &&
          (a is! NotificationPrefsReady ||
              a.saveFailureSeq != b.saveFailureSeq),
      listener: (context, s) {
        HHaptics.error().ignore();
        HToast.error(
          context,
          failureMessage((s as NotificationPrefsReady).saveFailure!, t),
        );
      },
      child: BlocBuilder<NotificationPrefsBloc, NotificationPrefsState>(
        builder: (context, state) => HLargeTitleScaffold(
          title: t.notifications.prefs.title,
          refreshLabel: t.common.loading,
          onRefresh: () async {
            bloc.add(const NotificationPrefsEvent.refreshed());
            await bloc.stream
                .firstWhere(
                  (s) => s is! NotificationPrefsReady || !s.refreshing,
                )
                .timeout(
                  const Duration(seconds: 15),
                  onTimeout: () => bloc.state,
                );
          },
          children: switch (state) {
            NotificationPrefsLoading() => [
              HSkeleton(enabled: true, child: _body(context, _placeholder)),
            ],
            NotificationPrefsFailed(:final failure) => [
              HCard(
                elevation: HCardElevation.flat,
                child: HEmptyState(
                  compact: true,
                  icon: HIcons.warning,
                  tone: HTone.warning,
                  title: t.notifications.prefs.loadFailed,
                  message: failureMessage(failure, t),
                  actionLabel: t.common.retry,
                  onAction: () =>
                      bloc.add(const NotificationPrefsEvent.refreshed()),
                ),
              ),
            ],
            NotificationPrefsReady(:final prefs) => [_body(context, prefs)],
          },
        ),
      ),
    );
  }

  Widget _body(BuildContext context, NotificationPrefs prefs) {
    final t = Translations.of(context);
    final bloc = context.read<NotificationPrefsBloc>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HText(t.notifications.prefs.intro, tone: HTextTone.secondary),
        HSpace.gap4,
        DeliveryCard(
          settings: prefs.settings,
          onChanged: (s) => bloc.add(NotificationPrefsEvent.settingsChanged(s)),
        ),
        for (final (section, categories) in sectionsFor(
          audience,
          prefs.categories,
        )) ...[
          HSpace.gap4,
          SectionCard(
            title: sectionTitle(section, t),
            rows: [
              for (final c in categories)
                CategoryRow(
                  requiredLabel:
                      audience == PrefAudience.parent && isPolicyCategory(c)
                      ? t.notifications.prefs.requiredPolicy
                      : null,
                  category: c,
                  cells: cellsFor(c, prefs.preferences),
                  onToggle: (transport, {required enabled}) => bloc.add(
                    NotificationPrefsEvent.toggled(
                      categoryKey: c.key,
                      transport: transport,
                      enabled: enabled,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}
