import 'package:flutter/services.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../theme/app_colors.dart';

/// Cream page shell used by every Wefaq screen.
///
/// It also owns the system overlay style: the cream canvas needs dark status
/// bar icons (they were white-on-cream before), while plum headers switch to
/// light icons automatically because the style is derived from the background
/// luminance.
class WefaqScaffold extends StatelessWidget {
  const WefaqScaffold({
    super.key,
    required this.child,
    this.bottomNavigationBar,
    this.safeArea = true,
    this.backgroundColor = AppColors.brandCream,
    this.floatingActionButton,
  });

  final Widget child;
  final Widget? bottomNavigationBar;
  final bool safeArea;
  final Color backgroundColor;
  final Widget? floatingActionButton;

  @override
  Widget build(BuildContext context) {
    final isLightCanvas = backgroundColor.computeLuminance() > 0.5;
    final overlayStyle =
        isLightCanvas
            ? SystemUiOverlayStyle.dark.copyWith(
              statusBarColor: Colors.transparent,
              systemNavigationBarColor: backgroundColor,
              systemNavigationBarDividerColor: backgroundColor,
              systemNavigationBarIconBrightness: Brightness.dark,
            )
            : SystemUiOverlayStyle.light.copyWith(
              statusBarColor: Colors.transparent,
              systemNavigationBarColor: backgroundColor,
              systemNavigationBarDividerColor: backgroundColor,
              systemNavigationBarIconBrightness: Brightness.light,
            );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle,
      child: Scaffold(
        backgroundColor: backgroundColor,
        resizeToAvoidBottomInset: true,
        floatingActionButton: floatingActionButton,
        body: safeArea ? SafeArea(bottom: false, child: child) : child,
        bottomNavigationBar: bottomNavigationBar,
      ),
    );
  }
}
