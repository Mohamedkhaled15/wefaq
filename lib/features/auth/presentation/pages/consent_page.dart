import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/toasts/app_toast.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../domain/entities/registration_policy.dart';
import '../controllers/registration_cubit.dart';
import '../controllers/registration_options_cubit.dart';
import '../controllers/registration_options_state.dart';
import '../widgets/auth_flow_widgets.dart';

/// "Before we start" consent screen from Figma (`77:1113`).
class ConsentPage extends StatefulWidget {
  const ConsentPage({super.key});

  @override
  State<ConsentPage> createState() => _ConsentPageState();
}

class _ConsentPageState extends State<ConsentPage> {
  bool _isAdult = false;
  bool _acceptedTerms = false;
  bool _acceptedPrivacy = false;

  bool get _canContinue => _isAdult && _acceptedTerms && _acceptedPrivacy;

  void _continue() {
    if (!_canContinue) {
      AppToast.showWarning(
        context,
        message: AppStrings.of(context).wf_consent_must_accept,
      );
      return;
    }

    final optionsState = context.read<RegistrationOptionsCubit>().state;
    final policy =
        optionsState is RegistrationOptionsLoadedState
            ? optionsState.options.policy
            : RegistrationPolicy.defaults;

    context.read<RegistrationCubit>().acceptTermsAndPrivacy(
      termsVersion: policy.termsVersion,
      privacyVersion: policy.privacyVersion,
      covenantVersion: policy.covenantVersion,
    );
    context.push(AppRoutes.covenant);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    final content = SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        WefaqStyle.pagePadding,
        10,
        WefaqStyle.pagePadding,
        24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AuthFlowHeader(
            onBack:
                Navigator.of(context).canPop()
                    ? () => Navigator.of(context).maybePop()
                    : null,
          ),
          const SizedBox(height: 24),
          const Center(
            child: AuthIconBadge(
              icon: Icons.shield_outlined,
              badgeIcon: Icons.check_rounded,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            l10n.wf_consent_title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 26,
              height: 1.35,
              fontWeight: FontWeight.w700,
              color: context.inkColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.wf_consent_subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 12.5,
              height: 1.7,
              color: context.mutedColor,
            ),
          ),
          const SizedBox(height: 26),
          ConsentCheckTile(
            value: _isAdult,
            title: l10n.wf_consent_age,
            note: l10n.wf_consent_age_note,
            onChanged: (value) => setState(() => _isAdult = value),
          ),
          const SizedBox(height: 12),
          ConsentCheckTile(
            value: _acceptedTerms,
            title: l10n.wf_consent_terms,
            onChanged: (value) => setState(() => _acceptedTerms = value),
          ),
          const SizedBox(height: 12),
          ConsentCheckTile(
            value: _acceptedPrivacy,
            title: l10n.wf_consent_privacy,
            onChanged: (value) => setState(() => _acceptedPrivacy = value),
          ),
        ],
      ),
    );

    return WefaqScaffold(
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            WefaqStyle.pagePadding,
            8,
            WefaqStyle.pagePadding,
            14,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppButton(
                title: l10n.wf_consent_accept,
                onPressed: _canContinue ? _continue : null,
                isDisabled: !_canContinue,
              ),
              const SizedBox(height: 10),
              AuthAssuranceNote(text: l10n.wf_consent_secure),
            ],
          ),
        ),
      ),
      child: content,
    );
  }
}
