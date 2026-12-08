import 'package:flutter/widgets.dart';
import 'package:heuser_erp_mobile/features/parent/presentation/ward/ward_notices.dart';
import 'package:heuser_erp_mobile/shared/read/read_page.dart';

/// The shared [ReadPage] with the Ward failure view: a `404` means the Ward's
/// records have closed, anything else offers a retry.
class WardReadPage<T> extends StatelessWidget {
  /// Creates the page.
  const WardReadPage({
    required this.title,
    required this.failedTitle,
    required this.placeholder,
    required this.builder,
    this.header,
    this.showBack,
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

  @override
  Widget build(BuildContext context) => ReadPage<T>(
    title: title,
    failedTitle: failedTitle,
    placeholder: placeholder,
    builder: builder,
    header: header,
    showBack: showBack,
    failureView: (context, failure, retry) =>
        WardFailureView(failure: failure, title: failedTitle, onRetry: retry),
  );
}
