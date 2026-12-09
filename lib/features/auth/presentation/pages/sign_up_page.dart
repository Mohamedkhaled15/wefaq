import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/buttons/app_button.dart';
import '../../../../core/widgets/toasts/app_toast.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import '../../domain/entities/registration_channel.dart';
import '../../domain/entities/registration_contact.dart';
import '../../domain/entities/registration_country.dart';
import '../controllers/registration_cubit.dart';
import '../controllers/registration_options_cubit.dart';
import '../controllers/registration_options_state.dart';
import '../controllers/registration_state.dart';
import '../widgets/auth_flow_widgets.dart';

/// "Create your account" screen from the Figma auth flow (`77:711`).
class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();

  int _channelIndex = 0;
  String _selectedIso = 'SA';

  bool get _isPhone => _channelIndex == 0;

  /// Countries with a usable dial code, from the API list with the bundled
  /// list as a fallback while options load (or when the backend is offline).
  List<RegistrationCountry> _availableCountries() {
    final optionsState = context.watch<RegistrationOptionsCubit>().state;
    final source =
        optionsState is RegistrationOptionsLoadedState &&
                optionsState.options.hasCountries
            ? optionsState.options.countries
            : RegistrationCountry.demoList;

    final countries =
        source.where((country) => country.hasDialCode).toList();
    return countries.isEmpty ? RegistrationCountry.demoList : countries;
  }

  RegistrationCountry _selectedCountry(List<RegistrationCountry> countries) {
    for (final country in countries) {
      if (country.isoCode.toUpperCase() == _selectedIso.toUpperCase()) {
        return country;
      }
    }
    for (final country in countries) {
      if (country.isoCode.toUpperCase() == 'SA') return country;
    }
    return countries.first;
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  RegistrationContact _buildContact(RegistrationCountry country) {
    final national = _phoneController.text.replaceAll(RegExp(r'[^0-9]'), '');
    return RegistrationContact(
      channel: _isPhone ? RegistrationChannel.phone : RegistrationChannel.email,
      email: _emailController.text.trim(),
      countryCode: _isPhone ? country.countryCode : '',
      phoneNational: _isPhone ? national : '',
      phoneFull: _isPhone ? '${country.phoneCode}$national' : '',
    );
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();

    final optionsState = context.read<RegistrationOptionsCubit>().state;
    final countries =
        optionsState is RegistrationOptionsLoadedState &&
                optionsState.options.hasCountries
            ? optionsState.options.countries
                    .where((country) => country.hasDialCode)
                    .toList()
            : RegistrationCountry.demoList;
    final country = _selectedCountry(
      countries.isEmpty ? RegistrationCountry.demoList : countries,
    );

    final contact = _buildContact(country);
    final sent = await context.read<RegistrationCubit>().sendCode(contact);
    if (!mounted || !sent) return;

    context.push(AppRoutes.verifyCode, extra: contact);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final countries = _availableCountries();
    final country = _selectedCountry(countries);

    return BlocConsumer<RegistrationCubit, RegistrationState>(
      listenWhen:
          (previous, current) =>
              current is RegistrationErrorState ||
              current is RegistrationDuplicateAccountState,
      listener: (context, state) {
        if (state is RegistrationDuplicateAccountState) {
          AppToast.showError(context, message: state.message);
          context.go(AppRoutes.login);
          return;
        }
        if (state is RegistrationErrorState) {
          AppToast.showError(context, message: state.message);
          context.read<RegistrationCubit>().clearError();
        }
      },
      builder: (context, state) {
        final isSubmitting = state is RegistrationSubmittingState;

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
                    AuthFlowHeader(
                      onBack:
                          Navigator.of(context).canPop()
                              ? () => Navigator.of(context).maybePop()
                              : null,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      l10n.wf_reg_title,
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
                      l10n.wf_reg_subtitle,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 13,
                        height: 1.7,
                        color: context.mutedColor,
                      ),
                    ),
                    const SizedBox(height: 22),
                    WefaqSegment(
                      items: [
                        WefaqSegmentItem(
                          label: l10n.wf_reg_phone_tab,
                          icon: Icons.phone_iphone_rounded,
                        ),
                        WefaqSegmentItem(
                          label: l10n.wf_reg_email_tab,
                          icon: Icons.alternate_email_rounded,
                        ),
                      ],
                      index: _channelIndex,
                      onChanged:
                          isSubmitting
                              ? (_) {}
                              : (index) {
                                setState(() => _channelIndex = index);
                                _formKey.currentState?.reset();
                              },
                    ),
                    const SizedBox(height: 20),
                    if (_isPhone)
                      _PhoneField(
                        label: l10n.wf_reg_phone_label,
                        hint: l10n.wf_reg_phone_hint,
                        controller: _phoneController,
                        countries: countries,
                        selected: country,
                        onCountryChanged:
                            isSubmitting
                                ? null
                                : (next) => setState(
                                  () => _selectedIso = next.isoCode,
                                ),
                        validator: (value) {
                          final digits = (value ?? '').replaceAll(
                            RegExp(r'[^0-9]'),
                            '',
                          );
                          if (digits.length < 7) {
                            return l10n.wf_reg_invalid_phone;
                          }
                          return null;
                        },
                      )
                    else
                      WefaqTextField(
                        label: l10n.wf_reg_email_label,
                        controller: _emailController,
                        hint: l10n.wf_email_hint,
                        prefixIcon: Icons.alternate_email_rounded,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.done,
                        autofillHints: const [AutofillHints.email],
                        validator: (value) {
                          final text = value?.trim() ?? '';
                          final valid = RegExp(
                            r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                          ).hasMatch(text);
                          if (!valid) return l10n.wf_reg_invalid_email;
                          return null;
                        },
                      ),
                    const SizedBox(height: 22),
                    AppButton(
                      title: l10n.wf_reg_continue,
                      icon: Icons.arrow_forward_rounded,
                      isLoading: isSubmitting,
                      onPressed: isSubmitting ? null : _submit,
                    ),
                    const SizedBox(height: 20),
                    _OrDivider(label: l10n.wf_or_continue_with),
                    const SizedBox(height: 16),
                    _SocialButton(
                      label: l10n.wf_reg_google,
                      assetPath: 'assets/icon/icon_google.png',
                      onPressed:
                          () => AppToast.showInfo(
                            context,
                            message: l10n.wf_coming_soon,
                          ),
                    ),
                    const SizedBox(height: 10),
                    _SocialButton(
                      label: l10n.wf_reg_apple,
                      icon: Icons.apple,
                      dark: true,
                      onPressed:
                          () => AppToast.showInfo(
                            context,
                            message: l10n.wf_coming_soon,
                          ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          l10n.wf_reg_have_account,
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 11.5,
                            color: context.mutedColor,
                          ),
                        ),
                        GestureDetector(
                          onTap:
                              isSubmitting
                                  ? null
                                  : () => context.go(AppRoutes.login),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 8,
                            ),
                            child: Text(
                              l10n.wf_reg_sign_in_link,
                              style: const TextStyle(
                                fontFamily: AppTypography.fontFamily,
                                fontSize: 11.5,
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

class _PhoneField extends StatelessWidget {
  const _PhoneField({
    required this.label,
    required this.hint,
    required this.controller,
    required this.countries,
    required this.selected,
    required this.onCountryChanged,
    required this.validator,
  });

  final String label;
  final String hint;
  final TextEditingController controller;
  final List<RegistrationCountry> countries;
  final RegistrationCountry selected;
  final ValueChanged<RegistrationCountry>? onCountryChanged;
  final String? Function(String?) validator;

  Future<void> _openCountryPicker(BuildContext context) async {
    final picked = await showModalBottomSheet<RegistrationCountry>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: context.cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.72,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: context.hairlineColor,
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
              ),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  padding: const EdgeInsets.only(top: 8, bottom: 16),
                  itemCount: countries.length,
                  itemBuilder: (context, index) {
                    final country = countries[index];
                    final isSelected = country.isoCode == selected.isoCode;

                    return ListTile(
                      title: Text(
                        country.label,
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 13,
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w500,
                          color:
                              isSelected
                                  ? context.colorScheme.primary
                                  : context.inkColor,
                        ),
                      ),
                      trailing: Text(
                        country.phoneCode,
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: context.mutedColor,
                        ),
                      ),
                      onTap:
                          () => Navigator.of(sheetContext).pop(country),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );

    if (picked != null) onCountryChanged?.call(picked);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 4, bottom: 6),
          child: Text(
            label,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 12,
              height: 1.4,
              fontWeight: FontWeight.w600,
              color: context.inkColor,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: context.semanticColors.fieldFill,
            borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
            border: Border.all(color: context.hairlineColor),
          ),
          padding: const EdgeInsetsDirectional.only(start: 4, end: 14),
          child: Row(
            children: [
              InkWell(
                onTap:
                    onCountryChanged == null
                        ? null
                        : () => _openCountryPicker(context),
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 15,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        selected.phoneCode.isNotEmpty
                            ? selected.phoneCode
                            : selected.isoCode,
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: context.inkColor,
                        ),
                      ),
                      const SizedBox(width: 2),
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 18,
                        color: context.mutedColor,
                      ),
                    ],
                  ),
                ),
              ),
              Container(width: 1, height: 24, color: context.hairlineColor),
              const SizedBox(width: 12),
              Expanded(
                child: TextFormField(
                  controller: controller,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.telephoneNumber],
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9 ]')),
                  ],
                  validator: validator,
                  cursorColor: scheme.primary,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 14,
                    height: 1.5,
                    fontWeight: FontWeight.w500,
                    color: context.inkColor,
                  ),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 13,
                      color: context.mutedColor,
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 15),
                    errorStyle: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 11,
                      color: scheme.error,
                    ),
                  ),
                ),
              ),
            ],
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
  const _SocialButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.assetPath,
    this.dark = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final String? assetPath;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final background = dark ? context.inkColor : context.cardColor;
    final foreground = dark ? context.canvasColor : context.inkColor;

    return Material(
      color: background,
      borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: Container(
          height: 52,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
            border: dark ? null : Border.all(color: context.hairlineColor),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (assetPath != null)
                Image.asset(assetPath!, width: 20, height: 20)
              else if (icon != null)
                Icon(icon, size: 22, color: foreground),
              const SizedBox(width: 10),
              Text(
                label,
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: foreground,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
