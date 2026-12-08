import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/features/parent/data/models/ward.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/ward/ward_cubit.dart';

/// Builds a Ward screen for the Ward on screen, and rebuilds it from
/// scratch (fresh blocs) when the Guardian switches child. Before the Wards
/// are known it shows [placeholder]; with none, or when they cannot be read,
/// it says so in [title]'s page.
class WardScope extends StatelessWidget {
  /// Creates the scope.
  const WardScope({
    required this.title,
    required this.builder,
    this.placeholder,
    super.key,
  });

  /// The page title while there is no Ward to show.
  final String title;

  /// The screen for [Ward].
  final Widget Function(BuildContext context, Ward ward) builder;

  /// A layout-exact skeleton for the first launch (no cached Wards).
  final Widget? placeholder;

  @override
  Widget build(BuildContext context) => BlocBuilder<WardCubit, WardState>(
    buildWhen: (a, b) => switch ((a, b)) {
      (WardReady(selected: final x), WardReady(selected: final y)) => x != y,
      _ => true,
    },
    builder: (context, s) => switch (s) {
      WardReady(:final selected) => KeyedSubtree(
        key: ValueKey('ward_${selected.id}'),
        child: builder(context, selected),
      ),
      WardLoading() =>
        placeholder ??
            HLargeTitleScaffold(
              title: title,
              children: const [
                HSkeleton(enabled: true, child: SizedBox(height: 240)),
              ],
            ),
      WardNone() => _Message(title: title, none: true),
      WardFailed(:final failure) => _Message(
        title: title,
        message: failureMessage(failure, Translations.of(context)),
      ),
    },
  );
}

class _Message extends StatelessWidget {
  const _Message({required this.title, this.none = false, this.message});
  final String title;
  final bool none;
  final String? message;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final cubit = context.read<WardCubit>();
    return HLargeTitleScaffold(
      title: title,
      refreshLabel: t.common.loading,
      onRefresh: cubit.refresh,
      children: [
        HCard(
          elevation: HCardElevation.flat,
          child: HEmptyState(
            compact: true,
            icon: none ? HIcons.family : HIcons.warning,
            tone: none ? HTone.brand : HTone.warning,
            title: none
                ? t.parent.ward.noneTitle
                : t.parent.ward.loadFailedTitle,
            message: none
                ? t.parent.ward.noneBody(email: t.parent.academicsEmail)
                : message,
            actionLabel: t.common.retry,
            onAction: cubit.refresh,
          ),
        ),
      ],
    );
  }
}
