import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/toasts/app_toast.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../domain/entities/member_gender.dart';
import '../../domain/entities/registration_start.dart';
import '../controllers/registration_cubit.dart';
import '../controllers/registration_state.dart';
import '../widgets/auth_flow_widgets.dart';

/// Six-digit verification screen from Figma (`77:959`).
class OtpPage extends StatefulWidget {
  const OtpPage({super.key, required this.start});

  final RegistrationStart start;

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  static const int _codeLength = 6;
  static const int _resendSeconds = 30;

  final _codeController = TextEditingController();

  Timer? _timer;
  int _secondsLeft = _resendSeconds;
  bool _isResending = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _codeController.dispose();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _secondsLeft = _resendSeconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsLeft <= 1) {
        timer.cancel();
        setState(() => _secondsLeft = 0);
      } else {
        setState(() => _secondsLeft -= 1);
      }
    });
  }

  String get _timerLabel => '00:${_secondsLeft.toString().padLeft(2, '0')}';

  Future<void> _verify([String? value]) async {
    final code = (value ?? _codeController.text).trim();
    if (code.length != _codeLength) {
      AppToast.showWarning(
        context,
        message:
            widget.start.gender == MemberGender.female
                ? AppStrings.of(context).wf_otp_invalid_female
                : AppStrings.of(context).wf_otp_invalid_male,
      );
      return;
    }
    FocusScope.of(context).unfocus();

    final verification = await context.read<RegistrationCubit>().confirmCode(
      contact: widget.start.contact,
      code: code,
    );
    if (!mounted || verification == null) return;

    context.push(
      AppRoutes.consent,
      extra: widget.start.copyWith(verification: verification),
    );
  }

  Future<void> _resend() async {
    if (_isResending) return;
    setState(() => _isResending = true);

    final result = await context.read<RegistrationCubit>().sendCode(
      widget.start.contact,
    );
    if (!mounted) return;

    setState(() => _isResending = false);
    if (result == RegistrationCodeSendResult.sent) {
      AppToast.showSuccess(
        context,
        message: AppStrings.of(context).wf_otp_resend_done,
      );
      _startTimer();
    } else if (result == RegistrationCodeSendResult.rateLimited) {
      AppToast.showInfo(
        context,
        message:
            widget.start.gender == MemberGender.female
                ? AppStrings.of(context).wf_reg_rate_limited_female
                : AppStrings.of(context).wf_reg_rate_limited_male,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return BlocConsumer<RegistrationCubit, RegistrationState>(
      listenWhen: (previous, current) => current is RegistrationErrorState,
      listener: (context, state) {
        if (state is RegistrationErrorState) {
          AppToast.showError(context, message: state.message);
          context.read<RegistrationCubit>().clearError();
        }
      },
      builder: (context, state) {
        final scheme = context.colorScheme;
        final isSubmitting = state is RegistrationSubmittingState;
        final isFemale = widget.start.gender == MemberGender.female;

        final baseTheme = PinTheme(
          width: 46,
          height: 56,
          textStyle: TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: context.inkColor,
          ),
          decoration: BoxDecoration(
            color: context.cardColor,
            borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
            border: Border.all(color: context.hairlineColor),
            boxShadow: WefaqStyle.cardShadowOf(context),
          ),
        );

        return WefaqScaffold(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => FocusScope.of(context).unfocus(),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                WefaqStyle.pagePadding,
                10,
                WefaqStyle.pagePadding,
                28,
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
                      icon: Icons.sms_outlined,
                      badgeIcon: Icons.check_rounded,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    isFemale
                        ? l10n.wf_otp_title_female
                        : l10n.wf_otp_title_male,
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
                    l10n.wf_otp_subtitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 12.5,
                      height: 1.7,
                      color: context.mutedColor,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        widget.start.contact.maskedIdentifier,
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: context.inkColor,
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap:
                            isSubmitting
                                ? null
                                : () => Navigator.of(context).maybePop(),
                        child: Text(
                          l10n.wf_otp_change,
                          style: const TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.accent,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 26),
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: Pinput(
                      length: _codeLength,
                      controller: _codeController,
                      autofocus: true,
                      enabled: !isSubmitting,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      defaultPinTheme: baseTheme,
                      focusedPinTheme: baseTheme.copyWith(
                        decoration: BoxDecoration(
                          color: context.cardColor,
                          borderRadius: BorderRadius.circular(
                            WefaqStyle.fieldRadius,
                          ),
                          border: Border.all(color: scheme.primary, width: 1.4),
                          boxShadow: WefaqStyle.cardShadowOf(context),
                        ),
                      ),
                      submittedPinTheme: baseTheme.copyWith(
                        decoration: BoxDecoration(
                          color: context.brandTint,
                          borderRadius: BorderRadius.circular(
                            WefaqStyle.fieldRadius,
                          ),
                          border: Border.all(color: scheme.primary),
                        ),
                      ),
                      separatorBuilder: (index) => const SizedBox(width: 8),
                      onCompleted: _verify,
                    ),
                  ),
                  const SizedBox(height: 24),
                  AppButton(
                    title:
                        isFemale
                            ? l10n.wf_otp_verify_female
                            : l10n.wf_otp_verify_male,
                    isLoading: isSubmitting,
                    onPressed: isSubmitting ? null : _verify,
                  ),
                  const SizedBox(height: 18),
                  Text(
                    l10n.wf_otp_no_code,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 11,
                      color: context.mutedColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Center(
                    child:
                        _secondsLeft > 0
                            ? Text(
                              l10n.wf_otp_resend_in(_timerLabel),
                              style: TextStyle(
                                fontFamily: AppTypography.fontFamily,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: context.mutedColor,
                              ),
                            )
                            : TextButton(
                              onPressed: _isResending ? null : _resend,
                              child: Text(
                                l10n.wf_otp_resend,
                                style: const TextStyle(
                                  fontFamily: AppTypography.fontFamily,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                  ),
                  const SizedBox(height: 30),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: context.brandTint,
                      borderRadius: BorderRadius.circular(
                        WefaqStyle.fieldRadius,
                      ),
                    ),
                    child: AuthAssuranceNote(
                      text: l10n.wf_otp_privacy_note,
                      icon: Icons.shield_outlined,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
