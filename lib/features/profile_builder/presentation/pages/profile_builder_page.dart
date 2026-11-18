import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/errors/full_screen_error_widget.dart';
import '../../../../core/widgets/toasts/app_toast.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../domain/entities/profile_draft.dart';
import '../controllers/profile_builder_cubit.dart';
import '../controllers/profile_builder_state.dart';
import '../widgets/steps/step_about.dart';
import '../widgets/steps/step_education.dart';
import '../widgets/steps/step_guardian.dart';
import '../widgets/steps/step_identity.dart';
import '../widgets/steps/step_lifestyle.dart';
import '../widgets/steps/step_optional_details.dart';
import '../widgets/steps/step_partner.dart';
import '../widgets/steps/step_photos.dart';
import '../widgets/steps/step_review.dart';
import '../widgets/steps/step_values.dart';
import '../widgets/steps/step_what_sets_apart.dart';

/// The 11-step profile wizard from the Figma frames `2008:2` … `2008:1993`.
///
/// The cubit is provided by the route so the whole wizard (and the local
/// draft) survives step changes but is released when the flow ends.
class ProfileBuilderPage extends StatelessWidget {
  const ProfileBuilderPage({super.key});

  @override
  Widget build(BuildContext context) => const _ProfileBuilderView();
}

class _ProfileBuilderView extends StatefulWidget {
  const _ProfileBuilderView();

  @override
  State<_ProfileBuilderView> createState() => _ProfileBuilderViewState();
}

class _ProfileBuilderViewState extends State<_ProfileBuilderView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToTop() {
    if (!_scrollController.hasClients) return;
    _scrollController.jumpTo(0);
  }

  void _goBack(BuildContext context, int stepIndex) {
    if (stepIndex > 0) {
      context.read<ProfileBuilderCubit>().previousStep();
      return;
    }

    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.maybePop();
    } else {
      context.go(AppRoutes.landing);
    }
  }

  Future<void> _saveDraft(BuildContext context) async {
    FocusScope.of(context).unfocus();
    final saved = await context.read<ProfileBuilderCubit>().saveDraft();
    if (!context.mounted || !saved) return;

    AppToast.showSuccess(
      context,
      message: AppStrings.of(context).wf_pb_draft_saved,
    );
  }

  Future<void> _advance(
    BuildContext context,
    ProfileBuilderReadyState state,
  ) async {
    FocusScope.of(context).unfocus();
    final cubit = context.read<ProfileBuilderCubit>();

    if (!state.isLastStep) {
      await cubit.nextStep();
      return;
    }

    final submitted = await cubit.submitProfile();
    if (!context.mounted || submitted == null) return;

    AppToast.showSuccess(
      context,
      message: AppStrings.of(context).wf_pb_published,
    );
    context.go(AppRoutes.profileStatus);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileBuilderCubit, ProfileBuilderState>(
      listenWhen: (previous, current) {
        if (current is! ProfileBuilderReadyState) return false;

        final previousStep =
            previous is ProfileBuilderReadyState ? previous.stepIndex : -1;
        return previousStep != current.stepIndex ||
            current.errorMessage != null;
      },
      listener: (context, state) {
        if (state is! ProfileBuilderReadyState) return;

        if (state.errorMessage != null) {
          AppToast.showError(context, message: state.errorMessage!);
          context.read<ProfileBuilderCubit>().clearError();
        }
        _scrollToTop();
      },
      builder: (context, state) {
        if (state is ProfileBuilderLoadingState) {
          return WefaqScaffold(
            child: Column(
              children: [
                WefaqWizardHeader(onBack: () => _goBack(context, 0)),
                const Expanded(
                  child: Center(child: CircularProgressIndicator.adaptive()),
                ),
              ],
            ),
          );
        }

        if (state is ProfileBuilderFailureState) {
          return WefaqScaffold(
            child: Column(
              children: [
                WefaqWizardHeader(onBack: () => _goBack(context, 0)),
                Expanded(
                  child: FullScreenErrorWidget(
                    message: state.message,
                    onRetry: () => context.read<ProfileBuilderCubit>().load(),
                  ),
                ),
              ],
            ),
          );
        }

        final ready = state as ProfileBuilderReadyState;
        return _buildWizard(context, ready);
      },
    );
  }

  Widget _buildWizard(BuildContext context, ProfileBuilderReadyState state) {
    final l10n = AppStrings.of(context);
    final stepProgress = (state.stepNumber / kProfileBuilderStepCount).clamp(
      0.0,
      1.0,
    );
    final stepPercent = (stepProgress * 100).round();

    String stepTitle(int index) => switch (index) {
      0 => l10n.wf_pb_step1_title,
      1 => l10n.wf_pb_step2_title,
      2 => l10n.wf_pb_step3_title,
      3 => l10n.wf_pb_step4_title,
      4 => l10n.wf_pb_step5_title,
      5 => l10n.wf_pb_step6_title,
      6 => l10n.wf_pb_step7_title,
      7 => l10n.wf_pb_step8_title,
      8 => l10n.wf_pb_step9_title,
      9 => l10n.wf_pb_step10_title,
      _ => l10n.wf_pb_step11_title,
    };

    final content = Column(
      children: [
        WefaqWizardHeader(onBack: () => _goBack(context, state.stepIndex)),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: WefaqStyle.pagePadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${l10n.wf_pb_step_of('${state.stepNumber}', '$kProfileBuilderStepCount')} · ${stepTitle(state.stepIndex)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 10.5,
                        height: 1.5,
                        fontWeight: FontWeight.w500,
                        color: context.inkColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  InkWell(
                    onTap: state.isSaving ? null : () => _saveDraft(context),
                    borderRadius: BorderRadius.circular(6),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child:
                          state.isSaving
                              ? SizedBox(
                                width: 12,
                                height: 12,
                                child: CircularProgressIndicator.adaptive(
                                  strokeWidth: 1.6,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    context.mutedColor,
                                  ),
                                ),
                              )
                              : Text(
                                l10n.wf_pb_save_draft,
                                style: TextStyle(
                                  fontFamily: AppTypography.fontFamily,
                                  fontSize: 10.5,
                                  height: 1.5,
                                  fontWeight: FontWeight.w700,
                                  color: context.inkColor,
                                  decoration: TextDecoration.underline,
                                  decorationColor: context.inkColor,
                                ),
                              ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: LinearProgressIndicator(
                  value: stepProgress,
                  minHeight: 6,
                  backgroundColor: context.hairlineColor,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppColors.accent,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _CompletionRing(percent: stepPercent),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.wf_pb_completion,
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 11,
                            height: 1.4,
                            fontWeight: FontWeight.w700,
                            color: context.inkColor,
                          ),
                        ),
                        Text(
                          l10n.wf_pb_completion_hint,
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 9.5,
                            height: 1.5,
                            color: context.mutedColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Divider(height: 1, color: context.hairlineColor),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            controller: _scrollController,
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.fromLTRB(
              WefaqStyle.pagePadding,
              18,
              WefaqStyle.pagePadding,
              24,
            ),
            child: _buildStep(context, state),
          ),
        ),
      ],
    );

    return WefaqScaffold(
      bottomNavigationBar: _BuilderFooter(
        state: state,
        onPrevious: () => context.read<ProfileBuilderCubit>().previousStep(),
        onNext: () => _advance(context, state),
      ),
      child: content,
    );
  }

  Widget _buildStep(BuildContext context, ProfileBuilderReadyState state) {
    final cubit = context.read<ProfileBuilderCubit>();
    final draft = state.draft;

    void update(ProfileDraft next) => cubit.update((_) => next);

    return switch (state.stepIndex) {
      0 => StepAbout(draft: draft, onChanged: update),
      1 => StepEducation(draft: draft, onChanged: update),
      2 => StepOptionalDetails(draft: draft, onChanged: update),
      3 => StepLifestyle(draft: draft, onChanged: update),
      4 => StepWhatSetsApart(draft: draft, onChanged: update),
      5 => StepValues(draft: draft, onChanged: update),
      6 => StepPartner(draft: draft, onChanged: update),
      7 => StepGuardian(draft: draft, onChanged: update),
      8 => StepPhotos(draft: draft, onChanged: update),
      9 => StepIdentity(draft: draft, onChanged: update),
      _ => StepReview(draft: draft, onEdit: (index) => cubit.goToStep(index)),
    };
  }
}

class _CompletionRing extends StatelessWidget {
  const _CompletionRing({required this.percent});

  final int percent;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 36,
      height: 36,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: CircularProgressIndicator(
              value: (percent / 100).clamp(0.0, 1.0),
              strokeWidth: 2.4,
              backgroundColor: context.hairlineColor,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.accent),
            ),
          ),
          Text(
            '$percent%',
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 8,
              height: 1,
              fontWeight: FontWeight.w700,
              color: context.inkColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _BuilderFooter extends StatelessWidget {
  const _BuilderFooter({
    required this.state,
    required this.onPrevious,
    required this.onNext,
  });

  final ProfileBuilderReadyState state;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final forwardIcon =
        isRtl ? Icons.arrow_back_rounded : Icons.arrow_forward_rounded;

    return SafeArea(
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
        child: Row(
          children: [
            if (!state.isFirstStep) ...[
              Expanded(
                flex: 4,
                child: AppButton(
                  title: l10n.wf_back,
                  type: AppButtonType.outlined,
                  onPressed: state.isSubmitting ? null : onPrevious,
                ),
              ),
              const SizedBox(width: 10),
            ],
            Expanded(
              flex: 6,
              child: AppButton(
                title:
                    state.isLastStep
                        ? l10n.wf_pb_send_for_review
                        : l10n.wf_next,
                icon: forwardIcon,
                isLoading: state.isSubmitting,
                onPressed: state.isSubmitting ? null : onNext,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
