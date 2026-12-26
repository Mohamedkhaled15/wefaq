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
import '../controllers/auth_cubit.dart';
import '../controllers/auth_state.dart';

/// Sign-in screen, rebuilt from the Figma "App 78:9300" frame.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();

    final success = await context.read<AuthCubit>().signIn(
      emailOrPhone: _identifierController.text,
      password: _passwordController.text,
    );

    if (success && mounted) {
      context.go(AppRoutes.discover);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return BlocConsumer<AuthCubit, AuthState>(
      listenWhen:
          (previous, current) =>
              current is AuthErrorState || current is AuthAuthenticatedState,
      listener: (context, state) {
        if (state is AuthErrorState) {
          AppToast.showError(context, message: state.message);
          context.read<AuthCubit>().clearError();
        }
        if (state is AuthAuthenticatedState) {
          context.go(AppRoutes.discover);
        }
      },
      builder: (context, state) {
        final isSubmitting = state is AuthSubmittingState;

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
                        const _BackButton(),
                        const Spacer(),
                        const WefaqLanguagePill(),
                      ],
                    ),
                    const SizedBox(height: 18),
                    const _AuthBrandLockup(),
                    const SizedBox(height: 26),
                    Text(
                      l10n.wf_login_title,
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
                      l10n.wf_login_subtitle,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 14,
                        height: 1.7,
                        color: context.mutedColor,
                      ),
                    ),
                    const SizedBox(height: 22),
                    WefaqTextField(
                      label: l10n.wf_email_or_phone,
                      controller: _identifierController,
                      hint: l10n.wf_email_hint,
                      leadingText: '@',
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.username],
                      validator: (value) {
                        final text = value?.trim() ?? '';
                        if (text.isEmpty) return l10n.wf_email_or_phone;
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    WefaqTextField(
                      label: l10n.wf_password,
                      controller: _passwordController,
                      obscure: true,
                      prefixIcon: Icons.lock_outline_rounded,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.password],
                      labelTrailing: GestureDetector(
                        onTap: () => context.push(AppRoutes.forgotPassword),
                        child: Text(
                          l10n.wf_forgot_password,
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: AppColors.accent,
                          ),
                        ),
                      ),
                      validator: (value) {
                        final text = value ?? '';
                        if (text.isEmpty) return l10n.wf_password;
                        if (text.length < 8) {
                          return l10n.common_screen_8_or_more_char;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 22),
                    AppButton(
                      title: l10n.wf_sign_in,
                      isLoading: isSubmitting,
                      onPressed: _submit,
                    ),
                    const SizedBox(height: 20),
                    _OrDivider(label: l10n.wf_or_continue_with),
                    const SizedBox(height: 16),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _SocialButton(assetPath: 'assets/icon/icon_google.png'),
                        SizedBox(width: 14),
                        _SocialButton(icon: Icons.apple),
                      ],
                    ),
                    const SizedBox(height: 26),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          l10n.wf_no_account,
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 11,
                            color: context.mutedColor,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => context.push(AppRoutes.register),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 8,
                            ),
                            child: Text(
                              l10n.wf_sign_up,
                              style: TextStyle(
                                fontFamily: AppTypography.fontFamily,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ),
                      ],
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

class _BackButton extends StatelessWidget {
  const _BackButton();

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final hasHistory = Navigator.of(context).canPop();
    if (!hasHistory) return const SizedBox(height: 44);

    return WefaqIconButton(
      icon:
          Directionality.of(context) == TextDirection.rtl
              ? Icons.arrow_forward_rounded
              : Icons.arrow_back_rounded,
      tooltip: l10n.wf_back,
      onPressed: () => Navigator.of(context).maybePop(),
    );
  }
}

/// Brand lockup with the small "WEFAQ" latin caption used on auth screens.
class _AuthBrandLockup extends StatelessWidget {
  const _AuthBrandLockup();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const WefaqLogo(height: 34),
        const SizedBox(height: 2),
        Text(
          'W E F A Q',
          style: TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 8,
            height: 1.4,
            letterSpacing: 2.4,
            fontWeight: FontWeight.w600,
            color: AppColors.primary.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Divider(color: context.hairlineColor, height: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            label,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 10,
              color: context.mutedColor,
            ),
          ),
        ),
        Expanded(child: Divider(color: context.hairlineColor, height: 1)),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({this.icon, this.assetPath});

  final IconData? icon;
  final String? assetPath;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 54,
      height: 54,
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: BorderRadius.circular(14),
        border: WefaqStyle.hairlineOf(context),
        boxShadow: WefaqStyle.cardShadow,
      ),
      alignment: Alignment.center,
      child:
          assetPath != null
              ? Image.asset(assetPath!, width: 22, height: 22)
              : Icon(icon, size: 24, color: context.inkColor),
    );
  }
}
