import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/theme/global_theme_ext.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/toasts/app_toast.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../domain/entities/password_reset_channel.dart';
import '../controllers/forgot_password_cubit.dart';
import '../controllers/forgot_password_state.dart';
import 'reset_password_page.dart';

/// First step of the reset flow, rebuilt from the Figma "App 78:9485" frame.
class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _identifierController = TextEditingController();

  PasswordResetChannel _channel = PasswordResetChannel.email;

  bool get _isPhone => _channel == PasswordResetChannel.phone;

  @override
  void dispose() {
    _identifierController.dispose();
    super.dispose();
  }

  void _toggleChannel() {
    if (context.read<ForgotPasswordCubit>().state
        is ForgotPasswordSubmittingState) {
      return;
    }

    setState(() {
      _channel =
          _isPhone ? PasswordResetChannel.email : PasswordResetChannel.phone;
      _identifierController.clear();
    });
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();

    await context.read<ForgotPasswordCubit>().sendCode(
      channel: _channel,
      emailOrPhone: _identifierController.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
      listenWhen:
          (previous, current) =>
              current is ForgotPasswordCodeSentState ||
              current is ForgotPasswordErrorState,
      listener: (context, state) {
        if (state is ForgotPasswordErrorState) {
          AppToast.showError(context, message: state.message);
          context.read<ForgotPasswordCubit>().clearError();
          return;
        }

        if (state is ForgotPasswordCodeSentState) {
          final message =
              state.message.trim().isEmpty
                  ? l10n.auth_code_sent
                  : state.message;
          AppToast.showSuccess(context, message: message);

          context.push(
            AppRoutes.resetPassword,
            extra: ResetPasswordArgs(
              channel: _channel,
              emailOrPhone: _identifierController.text.trim(),
            ),
          );
        }
      },
      builder: (context, state) {
        final isSubmitting = state is ForgotPasswordSubmittingState;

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
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        WefaqIconButton(
                          icon:
                              Directionality.of(context) == TextDirection.rtl
                                  ? Icons.arrow_forward_rounded
                                  : Icons.arrow_back_rounded,
                          tooltip: l10n.wf_back,
                          onPressed: () {
                            if (context.canPop()) {
                              context.pop();
                            } else {
                              context.go(AppRoutes.login);
                            }
                          },
                        ),
                        const Spacer(),
                        const WefaqLanguagePill(),
                      ],
                    ),
                    const SizedBox(height: 30),
                    Text(
                      l10n.wf_forgot_title,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 26,
                        height: 1.35,
                        fontWeight: FontWeight.w700,
                        color: context.inkColor,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.wf_forgot_subtitle,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 14,
                        height: 1.75,
                        color: context.mutedColor,
                      ),
                    ),
                    const SizedBox(height: 26),
                    WefaqTextField(
                      label: _isPhone ? l10n.auth_phone_label : l10n.wf_email,
                      controller: _identifierController,
                      hint:
                          _isPhone ? l10n.auth_phone_hint : l10n.wf_email_hint,
                      leadingText: _isPhone ? null : '@',
                      prefixIcon: _isPhone ? Icons.phone_outlined : null,
                      keyboardType:
                          _isPhone
                              ? TextInputType.phone
                              : TextInputType.emailAddress,
                      textInputAction: TextInputAction.done,
                      autofillHints:
                          _isPhone
                              ? const [AutofillHints.telephoneNumber]
                              : const [AutofillHints.email],
                      validator: (value) {
                        final text = value?.trim() ?? '';

                        if (_isPhone) {
                          if (text.isEmpty) return l10n.auth_phone_required;
                          final digits = text.replaceAll(RegExp(r'\D'), '');
                          if (digits.length < 8) return l10n.auth_phone_invalid;
                          return null;
                        }

                        if (text.isEmpty) return l10n.auth_email_required;
                        if (!RegExp(r'\S+@\S+\.\S+').hasMatch(text)) {
                          return l10n.auth_email_invalid;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: TextButton(
                        onPressed: isSubmitting ? null : _toggleChannel,
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.accent,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 6,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          _isPhone
                              ? l10n.common_screen_use_email
                              : l10n.common_screen_use_phone,
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    AppButton(
                      title: l10n.wf_send_reset_code,
                      isLoading: isSubmitting,
                      onPressed: _submit,
                    ),
                    const SizedBox(height: 24),
                    Center(
                      child: GestureDetector(
                        onTap:
                            isSubmitting
                                ? null
                                : () => context.go(AppRoutes.login),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 10,
                          ),
                          child: Text(
                            l10n.wf_back_to_login,
                            style: TextStyle(
                              fontFamily: AppTypography.fontFamily,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
