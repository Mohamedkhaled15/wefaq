import 'package:flutter/services.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../theme/global_theme_ext.dart';

/// Page shell used by every Wefaq screen.
///
/// It owns two things every screen needs:
/// * the canvas color — the warm cream in light mode, the deep plum in dark
///   mode, resolved from the active theme so [ThemeMode] actually switches;
/// * the system overlay style, derived from the background luminance, so
///   status/navigation bar icons stay readable on both.
class WefaqScaffold extends StatelessWidget {
  const WefaqScaffold({
    super.key,
    required this.child,
    this.bottomNavigationBar,
    this.safeArea = true,
    this.backgroundColor,
    this.floatingActionButton,
  });

  final Widget child;
  final Widget? bottomNavigationBar;
  final bool safeArea;

  /// Overrides the themed canvas (used by the plum brand headers).
  final Color? backgroundColor;
  final Widget? floatingActionButton;

  @override
  Widget build(BuildContext context) {
    final canvas = backgroundColor ?? context.canvasColor;
    final isLightCanvas = canvas.computeLuminance() > 0.5;
    final overlayStyle =
        isLightCanvas
            ? SystemUiOverlayStyle.dark.copyWith(
              statusBarColor: Colors.transparent,
              systemNavigationBarColor: canvas,
              systemNavigationBarDividerColor: canvas,
              systemNavigationBarIconBrightness: Brightness.dark,
            )
            : SystemUiOverlayStyle.light.copyWith(
              statusBarColor: Colors.transparent,
              systemNavigationBarColor: canvas,
              systemNavigationBarDividerColor: canvas,
              systemNavigationBarIconBrightness: Brightness.light,
            );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle,
      child: Scaffold(
        backgroundColor: canvas,
        resizeToAvoidBottomInset: true,
        floatingActionButton: floatingActionButton,
        body: safeArea ? SafeArea(bottom: false, child: child) : child,
        bottomNavigationBar: bottomNavigationBar,
      ),
    );
  }
}
