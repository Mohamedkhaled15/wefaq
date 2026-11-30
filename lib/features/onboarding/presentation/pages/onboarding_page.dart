import 'package:go_router/go_router.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/theme/global_theme_ext.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';

/// Three-page brand intro, rebuilt from the Figma onboarding frames.
///
/// The illustrations are the exported brand artwork, so no placeholder art is
/// involved; the step rail mirrors the "01 / 02 / 03" indicator in the design.
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  static const String seenPrefKey = 'wefaq_onboarding_seen';

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  int _index = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(OnboardingPage.seenPrefKey, true);
    if (!mounted) return;
    context.go(AppRoutes.landing);
  }

  void _next() {
    if (_index == 2) {
      _finish();
      return;
    }
    _controller.nextPage(
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    final slides = [
      _OnboardingSlideData(
        image: 'assets/images/wefaq/onboarding-connection.png',
        title: l10n.wf_onb_connection_title,
        body: l10n.wf_onb_connection_body,
      ),
      _OnboardingSlideData(
        image: 'assets/images/wefaq/onboarding-privacy.png',
        title: l10n.wf_onb_privacy_title,
        body: l10n.wf_onb_privacy_body,
      ),
      _OnboardingSlideData(
        image: 'assets/images/wefaq/onboarding-marriage.png',
        title: l10n.wf_onb_marriage_title,
        body: l10n.wf_onb_marriage_body,
      ),
    ];

    return WefaqScaffold(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              WefaqStyle.pagePadding,
              10,
              WefaqStyle.pagePadding,
              4,
            ),
            child: Row(
              children: [
                GestureDetector(
                  onTap: _finish,
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 12,
                    ),
                    child: Text(
                      l10n.wf_skip,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: context.mutedColor,
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                const WefaqLanguagePill(),
              ],
            ),
          ),
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: slides.length,
              onPageChanged: (value) => setState(() => _index = value),
              itemBuilder:
                  (context, index) => _OnboardingSlide(
                    data: slides[index],
                    index: index,
                    total: slides.length,
                    actionLabel:
                        index == slides.length - 1
                            ? l10n.wf_start_journey
                            : l10n.wf_next,
                    onAction: _next,
                    onBack:
                        index == 0
                            ? null
                            : () => _controller.previousPage(
                              duration: const Duration(milliseconds: 320),
                              curve: Curves.easeOutCubic,
                            ),
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingSlideData {
  const _OnboardingSlideData({
    required this.image,
    required this.title,
    required this.body,
  });

  final String image;
  final String title;
  final String body;
}

class _OnboardingSlide extends StatelessWidget {
  const _OnboardingSlide({
    required this.data,
    required this.index,
    required this.total,
    required this.actionLabel,
    required this.onAction,
    required this.onBack,
  });

  final _OnboardingSlideData data;
  final int index;
  final int total;
  final String actionLabel;
  final VoidCallback onAction;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        WefaqStyle.pagePadding,
        4,
        WefaqStyle.pagePadding,
        12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 340),
                child: AspectRatio(
                  aspectRatio: 342 / 320,
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: context.cardColor,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    padding: const EdgeInsets.all(8),
                    child: Image.asset(
                      data.image,
                      fit: BoxFit.contain,
                      filterQuality: FilterQuality.medium,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            (index + 1).toString().padLeft(2, '0'),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 12,
              height: 1.4,
              fontWeight: FontWeight.w700,
              color: AppColors.accent,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            data.title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 26,
              height: 1.3,
              fontWeight: FontWeight.w700,
              color: context.inkColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            data.body,
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 13,
              height: 1.75,
              fontWeight: FontWeight.w400,
              color: context.mutedColor,
            ),
          ),
          const SizedBox(height: 16),
          _StepDots(index: index, total: total),
          const SizedBox(height: 16),
          Row(
            children: [
              if (onBack != null) ...[
                GestureDetector(
                  onTap: onBack,
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: context.tileColor,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Transform.flip(
                      flipX: Directionality.of(context) == TextDirection.rtl,
                      child: const Icon(
                        Icons.arrow_back_rounded,
                        size: 20,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
              ],
              Expanded(
                child: AppButton(
                  title: actionLabel,
                  height: 50,
                  onPressed: onAction,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StepDots extends StatelessWidget {
  const _StepDots({required this.index, required this.total});

  final int index;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < total; i++) ...[
          AnimatedContainer(
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOut,
            width: i == index ? 18 : 7,
            height: 7,
            decoration: BoxDecoration(
              color: i == index ? AppColors.accent : AppColors.brandSand,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          if (i != total - 1) const SizedBox(width: 6),
        ],
      ],
    );
  }
}
