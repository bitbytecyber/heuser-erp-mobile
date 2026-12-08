import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:heuser_ds/src/theme/h_theme.dart';

/// System bars that follow the theme: dark status-bar glyphs on light
/// surfaces and light glyphs on dark ones, transparent bars so content runs
/// edge to edge (Android included).
///
/// The status bar starts hidden (Info.plist) so the native splash is a clean
/// brand frame; [reveal] brings it in once the app is on screen.
class HSystemChrome extends StatelessWidget {
  /// Applies the theme's overlay style to [child].
  const HSystemChrome({required this.child, super.key});

  /// Subtree.
  final Widget child;

  /// Shows the system bars (call once the first frame is up).
  static Future<void> reveal() =>
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  @override
  Widget build(BuildContext context) {
    final dark = context.h.colors.brightness == Brightness.dark;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: (dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark)
          .copyWith(
            statusBarColor: const Color(0x00000000),
            systemNavigationBarColor: const Color(0x00000000),
            systemNavigationBarContrastEnforced: false,
          ),
      child: child,
    );
  }
}
