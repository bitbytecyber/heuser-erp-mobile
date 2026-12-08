import 'package:flutter/widgets.dart';

/// Lets the text in [child] grow to [max]× and no further: for one-line
/// buttons (the DS button keeps its height), which stay whole and in
/// reach at the largest accessibility sizes while the content around them
/// grows freely.
class CappedText extends StatelessWidget {
  /// Creates the wrapper.
  const CappedText({required this.child, this.max = 1.6, super.key});

  /// The buttons.
  final Widget child;

  /// The largest text scale inside.
  final double max;

  @override
  Widget build(BuildContext context) =>
      MediaQuery.withClampedTextScaling(maxScaleFactor: max, child: child);
}
