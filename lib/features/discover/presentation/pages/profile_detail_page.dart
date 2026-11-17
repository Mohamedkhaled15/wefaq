import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_language.dart';
import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/toasts/app_toast.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../domain/entities/discover_profile.dart';

/// Full member profile, rebuilt from the Figma "MainApp 78:12630" frame.
class ProfileDetailPage extends StatelessWidget {
  const ProfileDetailPage({super.key, required this.profile});

  final DiscoverProfile profile;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final topInset = MediaQuery.paddingOf(context).top;

    return WefaqScaffold(
      safeArea: false,
      child: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                const Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: 430,
                  child: _PhotoHeader(),
                ),
                Column(
                  children: [
                    const SizedBox(height: 356),
                    Expanded(
                      child: Container(
                        decoration: const BoxDecoration(
                          color: AppColors.brandCream,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(28),
                          ),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(
                            WefaqStyle.pagePadding,
                            18,
                            WefaqStyle.pagePadding,
                            20,
                          ),
                          child: _ProfileBody(profile: profile),
                        ),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  top: topInset + 10,
                  left: WefaqStyle.pagePadding,
                  right: WefaqStyle.pagePadding,
                  child: Row(
                    children: [
                      WefaqIconButton(
                        icon:
                            Directionality.of(context) == TextDirection.rtl
                                ? Icons.arrow_forward_rounded
                                : Icons.arrow_back_rounded,
                        tooltip: 'Back',
                        onPressed: () => Navigator.of(context).maybePop(),
                      ),
                      const Spacer(),
                      WefaqIconButton(
                        icon: Icons.bookmark_border_rounded,
                        tooltip: l10n.wf_save,
                        onPressed:
                            () => AppToast.showSuccess(
                              context,
                              message: l10n.wf_saved,
                            ),
                      ),
                      const SizedBox(width: 8),
                      WefaqIconButton(
                        icon: Icons.more_horiz_rounded,
                        tooltip: l10n.wf_more,
                        onPressed: () => _showActions(context),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const _BottomBar(),
        ],
      ),
    );
  }

  void _showActions(BuildContext context) {
    final l10n = AppStrings.of(context);

    showModalBottomSheet<void>(
      context: context,
      builder:
          (sheetContext) => SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.flag_outlined,
                    color: AppColors.error,
                  ),
                  title: Text(l10n.wf_report),
                  onTap: () => Navigator.of(sheetContext).pop(),
                ),
                ListTile(
                  leading: const Icon(
                    Icons.block_rounded,
                    color: AppColors.stormGrey,
                  ),
                  title: Text(l10n.wf_block),
                  onTap: () => Navigator.of(sheetContext).pop(),
                ),
              ],
            ),
          ),
    );
  }
}

class _ProfileBody extends StatelessWidget {
  const _ProfileBody({required this.profile});

  final DiscoverProfile profile;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final isArabic = AppLanguage.isArabic;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          l10n.wf_name_age(
                            profile.name.resolve(isArabic),
                            '${profile.age}',
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 22,
                            height: 1.3,
                            fontWeight: FontWeight.w700,
                            color: AppColors.brandInk,
                          ),
                        ),
                      ),
                      if (profile.isVerified) ...[
                        const SizedBox(width: 6),
                        const Icon(
                          Icons.verified_rounded,
                          size: 17,
                          color: AppColors.accent,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    profile.profession.resolve(isArabic),
                    style: const TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 10,
                      color: AppColors.stormGrey,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const _RequestPhotoButton(),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            if (profile.isVerified)
              WefaqPill(
                text: l10n.wf_verified,
                tone: WefaqPillTone.gold,
                icon: Icons.verified_outlined,
                dense: true,
              ),
            WefaqPill(
              text: profile.nationality.resolve(isArabic),
              tone: WefaqPillTone.muted,
              icon: Icons.public_rounded,
              dense: true,
            ),
            WefaqPill(
              text: profile.city.resolve(isArabic),
              tone: WefaqPillTone.muted,
              icon: Icons.place_outlined,
              dense: true,
            ),
          ],
        ),
        const SizedBox(height: 16),
        _CompatibilityCard(profile: profile),
        const SizedBox(height: 20),
        Text(
          l10n.wf_about,
          style: const TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.brandInk,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          l10n.wf_demo_bio,
          style: const TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 12,
            height: 1.9,
            color: AppColors.stormGrey,
          ),
        ),
      ],
    );
  }
}

class _PhotoHeader extends StatelessWidget {
  const _PhotoHeader();

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return Stack(
      fit: StackFit.expand,
      children: [
        const ProtectedPhoto(showSheen: false),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.brandInk.withValues(alpha: 0.18),
                AppColors.brandInk.withValues(alpha: 0.04),
                AppColors.brandInk.withValues(alpha: 0.32),
              ],
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 90,
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.92),
                borderRadius: BorderRadius.circular(WefaqStyle.pillRadius),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.lock_outline_rounded,
                    size: 12,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    l10n.wf_protected_photo,
                    style: const TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _RequestPhotoButton extends StatelessWidget {
  const _RequestPhotoButton();

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return GestureDetector(
      onTap:
          () => AppToast.showSuccess(context, message: l10n.wf_photo_requested),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(WefaqStyle.pillRadius),
          border: WefaqStyle.hairline,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.image_outlined,
              size: 13,
              color: AppColors.primary,
            ),
            const SizedBox(width: 5),
            Text(
              l10n.wf_request_photo,
              style: const TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CompatibilityCard extends StatelessWidget {
  const _CompatibilityCard({required this.profile});

  final DiscoverProfile profile;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return WefaqCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.star_rounded,
                          size: 9,
                          color: AppColors.premium,
                        ),
                        Icon(
                          Icons.star_rounded,
                          size: 9,
                          color: AppColors.premium,
                        ),
                        Icon(
                          Icons.star_rounded,
                          size: 9,
                          color: AppColors.premium,
                        ),
                      ],
                    ),
                    Text(
                      '${profile.matchPercent}%',
                      style: const TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 13,
                        height: 1.2,
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.wf_strong_match,
                      style: const TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.brandInk,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.wf_match_basis,
                      style: const TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 9,
                        height: 1.5,
                        color: AppColors.stormGrey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _MatchBar(label: l10n.wf_values, value: 0.96),
          const SizedBox(height: 10),
          _MatchBar(label: l10n.wf_lifestyle, value: 0.88),
          const SizedBox(height: 10),
          _MatchBar(label: l10n.wf_marriage_goals, value: 0.93),
        ],
      ),
    );
  }
}

class _MatchBar extends StatelessWidget {
  const _MatchBar({required this.label, required this.value});

  final String label;
  final double value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 74,
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 9,
              color: AppColors.stormGrey,
            ),
          ),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: value,
              minHeight: 6,
              backgroundColor: AppColors.brandSand.withValues(alpha: 0.55),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.accent),
            ),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 30,
          child: Text(
            '${(value * 100).round()}%',
            textAlign: TextAlign.end,
            style: const TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 9,
              fontWeight: FontWeight.w600,
              color: AppColors.brandInk,
            ),
          ),
        ),
      ],
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar();

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.brandCream,
        border: Border(top: BorderSide(color: AppColors.hairline)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            WefaqStyle.pagePadding,
            10,
            WefaqStyle.pagePadding,
            10,
          ),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: SizedBox(
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed:
                        () => AppToast.showSuccess(
                          context,
                          message: l10n.wf_photo_requested,
                        ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: const Icon(Icons.auto_awesome, size: 16),
                    label: Text(
                      l10n.wf_express_interest,
                      style: const TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: OutlinedButton.icon(
                    onPressed:
                        () => AppToast.showSuccess(
                          context,
                          message: l10n.wf_saved,
                        ),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: AppColors.white,
                      foregroundColor: AppColors.primary,
                      side: const BorderSide(color: AppColors.lightBorder),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: const Icon(Icons.bookmark_border_rounded, size: 16),
                    label: Text(
                      l10n.wf_save,
                      style: const TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
