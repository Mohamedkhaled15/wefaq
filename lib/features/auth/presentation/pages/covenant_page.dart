import 'package:go_router/go_router.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../domain/entities/registration_start.dart';
import '../widgets/auth_flow_widgets.dart';

/// "The covenant of legitimate marriage" screen from Figma (`78:1257`).
class CovenantPage extends StatelessWidget {
  const CovenantPage({super.key, this.start});

  /// Registration data kept alive until the account is created.
  final RegistrationStart? start;

  void _accept(BuildContext context) {
    // `start` (verified contact + gender) stays available here for the
    // account-creation call that will run before the profile builder.
    context.pushReplacement(AppRoutes.profileBuilder, extra: start);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final points = [
      l10n.wf_covenant_point_1,
      l10n.wf_covenant_point_2,
      l10n.wf_covenant_point_3,
      l10n.wf_covenant_point_4,
      l10n.wf_covenant_point_5,
      l10n.wf_covenant_point_6,
      l10n.wf_covenant_point_7,
    ];

    final content = Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            WefaqStyle.pagePadding,
            10,
            WefaqStyle.pagePadding,
            6,
          ),
          child: AuthFlowHeader(
            onBack:
                Navigator.of(context).canPop()
                    ? () => Navigator.of(context).maybePop()
                    : null,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: WefaqStyle.pagePadding,
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: context.brandTint,
                  borderRadius: BorderRadius.circular(WefaqStyle.tileRadius),
                ),
                child: Icon(
                  Icons.shield_outlined,
                  size: 20,
                  color: context.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.wf_covenant_title,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 19,
                    height: 1.4,
                    fontWeight: FontWeight.w700,
                    color: context.inkColor,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              WefaqStyle.pagePadding,
              4,
              WefaqStyle.pagePadding,
              18,
            ),
            child: Container(
              padding: const EdgeInsets.fromLTRB(18, 20, 18, 20),
              decoration: WefaqStyle.cardOf(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.wf_covenant_bismillah,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 16,
                      height: 1.7,
                      fontWeight: FontWeight.w700,
                      color: context.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.wf_covenant_intro,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 12.5,
                      height: 2,
                      color: context.inkColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.wf_covenant_commitments_title,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 13,
                      height: 1.7,
                      fontWeight: FontWeight.w700,
                      color: context.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  for (var i = 0; i < points.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${i + 1}.',
                            style: TextStyle(
                              fontFamily: AppTypography.fontFamily,
                              fontSize: 12.5,
                              height: 2,
                              fontWeight: FontWeight.w700,
                              color: context.mutedColor,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              points[i],
                              style: TextStyle(
                                fontFamily: AppTypography.fontFamily,
                                fontSize: 12.5,
                                height: 2,
                                color: context.inkColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.wf_covenant_closing,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 12.5,
                      height: 2,
                      fontWeight: FontWeight.w600,
                      color: context.inkColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );

    return WefaqScaffold(
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(
            WefaqStyle.pagePadding,
            10,
            WefaqStyle.pagePadding,
            14,
          ),
          decoration: BoxDecoration(
            color: context.canvasColor,
            border: Border(top: BorderSide(color: context.hairlineColor)),
          ),
          child: AppButton(
            title: l10n.wf_covenant_accept,
            backgroundColor: AppColors.primary,
            onPressed: () => _accept(context),
          ),
        ),
      ),
      child: content,
    );
  }
}
