import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/toasts/app_toast.dart';
import '../../domain/entities/password_reset_channel.dart';
import '../controllers/reset_password_cubit.dart';
import '../controllers/reset_password_state.dart';
import '../theme/auth_theme.dart';
import '../widgets/auth_page_scaffold.dart';

/// Arguments required to finish the reset flow.
class ResetPasswordArgs {
  const ResetPasswordArgs({required this.channel, required this.emailOrPhone});

  final PasswordResetChannel channel;
  final String emailOrPhone;
}

/// Second step of the reset flow: verification code + new password.
class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key, required this.args});

  final ResetPasswordArgs args;

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  static const int _resendCooldownSeconds = 100;

  final _formKey = GlobalKey<FormState>();
  final _codeController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  Timer? _resendTimer;
  int _secondsRemaining = _resendCooldownSeconds;

  @override
  void initState() {
    super.initState();
    _startResendTimer();
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    _codeController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _startResendTimer() {
    _resendTimer?.cancel();
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      if (_secondsRemaining <= 1) {
        timer.cancel();
        setState(() => _secondsRemaining = 0);
      } else {
        setState(() => _secondsRemaining--);
      }
    });
  }

  void _restartResendCooldown() {
    setState(() => _secondsRemaining = _resendCooldownSeconds);
    _startResendTimer();
  }

  void _resendCode() {
    context.read<ResetPasswordCubit>().resendCode(
      channel: widget.args.channel,
      emailOrPhone: widget.args.emailOrPhone,
    );
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();

    await context.read<ResetPasswordCubit>().submit(
      channel: widget.args.channel,
      emailOrPhone: widget.args.emailOrPhone,
      code: _codeController.text.trim(),
      password: _passwordController.text,
      passwordConfirmation: _confirmPasswordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final authTheme = context.authTheme;

    return BlocConsumer<ResetPasswordCubit, ResetPasswordState>(
      listenWhen:
          (previous, current) =>
              current is ResetPasswordSuccessState ||
              current is ResetPasswordCodeSentState ||
              current is ResetPasswordErrorState,
      listener: (context, state) {
        if (state is ResetPasswordErrorState) {
          AppToast.showError(context, message: state.message);
          context.read<ResetPasswordCubit>().clearError();
          return;
        }

        if (state is ResetPasswordCodeSentState) {
          final message =
              state.message.trim().isEmpty
                  ? l10n.auth_code_sent
                  : state.message;
          AppToast.showSuccess(context, message: message);
          _restartResendCooldown();
          return;
        }

        if (state is ResetPasswordSuccessState) {
          final message =
              state.message.trim().isEmpty
                  ? l10n.auth_reset_success
                  : state.message;
          AppToast.showSuccess(context, message: message);
          context.go(AppRoutes.login);
        }
      },
      builder: (context, state) {
        final isSubmitting = state is ResetPasswordSubmittingState;
        final isResending = state is ResetPasswordCodeSendingState;

        return AuthPageScaffold(
          title: l10n.new_password_screen_title,
          subtitle: l10n.new_password_screen_subtitle,
          onBack: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRoutes.forgotPassword);
            }
          },
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _codeController,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  textDirection: TextDirection.ltr,
                  textAlign: TextAlign.center,
                  autofocus: true,
                  maxLength: 6,
                  autofillHints: const [AutofillHints.oneTimeCode],
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  style: const TextStyle(
                    fontSize: 22,
                    letterSpacing: 10,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.otp,
                    counterText: '',
                    prefixIcon: const Icon(Icons.password_rounded),
                  ),
                  validator: (value) {
                    final text = value?.trim() ?? '';
                    if (text.isEmpty) return l10n.auth_otp_required;
                    if (text.length != 6) return l10n.auth_otp_invalid;
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                _buildPasswordField(
                  controller: _passwordController,
                  label: l10n.common_password_text,
                  helperText: l10n.common_screen_8_or_more_char,
                  obscure: _obscurePassword,
                  onToggle:
                      () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                  validator: (value) {
                    final text = value ?? '';
                    if (text.isEmpty) return l10n.auth_password_required;
                    if (text.length < 8) {
                      return l10n.common_screen_8_or_more_char;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                _buildPasswordField(
                  controller: _confirmPasswordController,
                  label: l10n.common_screen_confim_password,
                  obscure: _obscureConfirmPassword,
                  onToggle:
                      () => setState(
                        () =>
                            _obscureConfirmPassword = !_obscureConfirmPassword,
                      ),
                  textInputAction: TextInputAction.done,
                  onSubmitted: _submit,
                  validator: (value) {
                    final text = value ?? '';
                    if (text.isEmpty) {
                      return l10n.auth_confirm_password_required;
                    }
                    if (text != _passwordController.text) {
                      return l10n.auth_passwords_do_not_match;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                AppButton(
                  title: l10n.common_confirm,
                  isLoading: isSubmitting,
                  onPressed: _submit,
                ),
                const SizedBox(height: 16),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      l10n.auth_didnt_receive_code,
                      style: authTheme.subtitleStyle,
                    ),
                    TextButton(
                      onPressed:
                          _secondsRemaining == 0 && !isResending
                              ? _resendCode
                              : null,
                      child: Text(
                        _secondsRemaining > 0
                            ? l10n.auth_resend_in(_secondsRemaining)
                            : l10n.re_send_otp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String label,
    required bool obscure,
    required VoidCallback onToggle,
    required String? Function(String?) validator,
    String? helperText,
    TextInputAction textInputAction = TextInputAction.next,
    VoidCallback? onSubmitted,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      textInputAction: textInputAction,
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.left,
      autofillHints: const [AutofillHints.newPassword],
      onFieldSubmitted: onSubmitted == null ? null : (_) => onSubmitted(),
      decoration: InputDecoration(
        labelText: label,
        helperText: helperText,
        prefixIcon: const Icon(Icons.lock_outline_rounded),
        suffixIcon: IconButton(
          onPressed: onToggle,
          icon: Icon(
            obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
          ),
        ),
      ),
      validator: validator,
    );
  }
}
