import 'package:go_router/go_router.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../localization/app_strings.dart';
import '../../router/app_routes.dart';
import 'wefaq_segment.dart';
import 'wefaq_style.dart';

enum WefaqAccountTab { profile, plans, alerts, settings }

/// The four-way account switcher that sits under the Account-area headers.
///
/// It is the same component on profile, plans, alerts and settings so the
/// selected pill always announces where the member is.
class WefaqAccountTabs extends StatelessWidget {
  const WefaqAccountTabs({super.key, required this.current});

  final WefaqAccountTab current;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: WefaqStyle.pagePadding),
      child: WefaqSegment(
        layout: WefaqSegmentLayout.stacked,
        index: WefaqAccountTab.values.indexOf(current),
        labelSize: 12,
        iconSize: 18,
        items: [
          WefaqSegmentItem(
            label: l10n.wf_tab_profile,
            icon: Icons.person_outline_rounded,
          ),
          WefaqSegmentItem(
            label: l10n.wf_tab_packages,
            icon: Icons.auto_awesome,
          ),
          WefaqSegmentItem(
            label: l10n.wf_tab_notifications,
            icon: Icons.notifications_none_rounded,
          ),
          WefaqSegmentItem(
            label: l10n.wf_tab_settings,
            icon: Icons.settings_outlined,
          ),
        ],
        onChanged: (index) {
          final tab = WefaqAccountTab.values[index];
          if (tab == current) return;
          context.go(switch (tab) {
            WefaqAccountTab.profile => AppRoutes.account,
            WefaqAccountTab.plans => AppRoutes.packages,
            WefaqAccountTab.alerts => AppRoutes.notifications,
            WefaqAccountTab.settings => AppRoutes.settings,
          });
        },
      ),
    );
  }
}
