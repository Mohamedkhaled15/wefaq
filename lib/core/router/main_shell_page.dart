import 'package:go_router/go_router.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../localization/app_strings.dart';
import '../theme/app_colors.dart';
import '../widgets/wefaq/wefaq_bottom_nav.dart';

/// Five-tab shell that keeps each branch's state alive.
///
/// Branch order matches the Figma navigation: Discover, Likes, Chats,
/// Success stories and Account.
class MainShellPage extends StatelessWidget {
  const MainShellPage({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return PopScope(
      canPop: navigationShell.currentIndex == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        navigationShell.goBranch(0);
      },
      child: Scaffold(
        backgroundColor: AppColors.brandCream,
        body: navigationShell,
        bottomNavigationBar: WefaqBottomNav(
          index: navigationShell.currentIndex,
          onSelected: (index) {
            navigationShell.goBranch(
              index,
              initialLocation: index == navigationShell.currentIndex,
            );
          },
          items: [
            WefaqNavItem(
              label: l10n.wf_nav_discover,
              icon: Icons.explore_outlined,
              activeIcon: Icons.explore_rounded,
            ),
            WefaqNavItem(
              label: l10n.wf_nav_likes,
              icon: Icons.favorite_border_rounded,
              activeIcon: Icons.favorite_rounded,
            ),
            WefaqNavItem(
              label: l10n.wf_nav_chats,
              icon: Icons.chat_bubble_outline_rounded,
              activeIcon: Icons.chat_bubble_rounded,
            ),
            WefaqNavItem(
              label: l10n.wf_nav_stories,
              icon: Icons.auto_awesome_outlined,
              activeIcon: Icons.auto_awesome,
            ),
            WefaqNavItem(
              label: l10n.wf_nav_account,
              icon: Icons.person_outline_rounded,
              activeIcon: Icons.person_rounded,
            ),
          ],
        ),
      ),
    );
  }
}
