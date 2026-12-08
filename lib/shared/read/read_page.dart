import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:heuser_ds/heuser_ds.dart';
import 'package:heuser_erp_mobile/core/i18n/failure_messages.dart';
import 'package:heuser_erp_mobile/core/i18n/strings.g.dart';
import 'package:heuser_erp_mobile/core/network/failure.dart';
import 'package:heuser_erp_mobile/shared/read/read_cubit.dart';

/// A large-title page over a `ReadCubit<T>`: [placeholder] drawn under a
/// skeleton until the first copy arrives (layout-exact), a failure view when
/// nothing could be read, then [builder]'s content. Pull to refresh; a
/// refresh that fails behind cached content is toasted.
class ReadPage<T> extends StatelessWidget {
  /// Creates the page.
  const ReadPage({
    required this.title,
    required this.failedTitle,
    required this.placeholder,
    required this.builder,
    this.header,
    this.showBack,
    this.failureView,
    super.key,
  });

  /// The large title.
  final String title;

  /// "Couldn't load …".
  final String failedTitle;

  /// A representative value drawn under the skeleton.
  final T placeholder;

  /// The content for a value.
  final List<Widget> Function(BuildContext context, T value) builder;

  /// Above the content in every state (a switcher, a notice).
  final Widget? header;

  /// Whether to draw the back control (`null`: when the route can pop).
  final bool? showBack;

  /// Replaces the default failure card (the parent portal's closed-Ward
  /// view); gets the failure and the retry.
  final Widget Function(BuildContext context, Failure f, VoidCallback retry)?
  failureView;

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final cubit = context.read<ReadCubit<T>>();
    final top = header == null
        ? null
        : Padding(
            padding: const EdgeInsets.only(bottom: HSpace.x4),
            child: header,
          );
    return BlocListener<ReadCubit<T>, ReadState<T>>(
      listenWhen: (a, b) =>
          a is ReadReady<T> &&
          a.refreshing &&
          b is ReadReady<T> &&
          b.failure != null,
      listener: (context, _) => HToast.error(context, t.parent.refreshFailed),
      child: BlocBuilder<ReadCubit<T>, ReadState<T>>(
        builder: (context, state) => HLargeTitleScaffold(
          title: title,
          showBack: showBack,
          refreshLabel: t.common.loading,
          onRefresh: cubit.refresh,
          children: [
            ?top,
            ...switch (state) {
              ReadLoading() => [
                HSkeleton(
                  enabled: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: builder(context, placeholder),
                  ),
                ),
              ],
              ReadFailed(:final failure) => [
                failureView?.call(context, failure, cubit.refresh) ??
                    HCard(
                      elevation: HCardElevation.flat,
                      child: HEmptyState(
                        compact: true,
                        icon: HIcons.warning,
                        tone: HTone.warning,
                        title: failedTitle,
                        message: failureMessage(failure, t),
                        actionLabel: t.common.retry,
                        onAction: cubit.refresh,
                      ),
                    ),
              ],
              ReadReady(:final value) => builder(context, value),
            },
          ],
        ),
      ),
    );
  }
}
