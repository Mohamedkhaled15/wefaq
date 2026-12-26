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
import '../../domain/entities/country_dial_code.dart';
import '../../domain/entities/member_gender.dart';
import '../../domain/entities/registration_channel.dart';
import '../../domain/entities/registration_contact.dart';
import '../../domain/entities/registration_start.dart';
import '../controllers/country_dial_codes_cubit.dart';
import '../controllers/country_dial_codes_state.dart';
import '../controllers/registration_cubit.dart';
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
  CountryDialCode? _selectedDialCode;
  MemberGender? _gender;
  bool _showGenderError = false;

  bool get _isPhone => _channelIndex == 0;

  @override
  void initState() {
    super.initState();
    context.read<CountryDialCodesCubit>().load();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  RegistrationContact _buildContact() {
    final dialCode = _selectedDialCode?.dialCode ?? '';
    final national = _phoneController.text.replaceAll(RegExp(r'[^0-9]'), '');
    return RegistrationContact(
      channel: _isPhone ? RegistrationChannel.phone : RegistrationChannel.email,
      email: _emailController.text.trim(),
      countryCode: _isPhone ? dialCode.replaceAll('+', '') : '',
      phoneNational: _isPhone ? national : '',
      phoneFull: _isPhone ? '$dialCode$national' : '',
    );
  }

  CountryDialCode _defaultCountry(List<CountryDialCode> items) {
    final deviceCountry =
        (WidgetsBinding.instance.platformDispatcher.locale.countryCode ?? '')
            .toUpperCase();
    if (deviceCountry.isNotEmpty) {
      for (final item in items) {
        if (item.isoCode.toUpperCase() == deviceCountry) return item;
      }
    }
    // Wefaq's primary market is Saudi Arabia.
    for (final item in items) {
      if (item.isoCode.toUpperCase() == 'SA') return item;
    }
    return items.first;
  }

  Future<void> _submit() async {
    if (_isPhone && _selectedDialCode == null) return;
    final isValid = _formKey.currentState?.validate() ?? false;
    final gender = _gender;
    if (gender == null) {
      setState(() => _showGenderError = true);
    }
    if (!isValid || gender == null) return;

    FocusScope.of(context).unfocus();

    final start = RegistrationStart(contact: _buildContact(), gender: gender);
    final result = await context.read<RegistrationCubit>().sendCode(
      start.contact,
    );
    if (!mounted || result == RegistrationCodeSendResult.failed) return;

    if (result == RegistrationCodeSendResult.rateLimited) {
      AppToast.showInfo(
        context,
        message:
            gender == MemberGender.female
                ? AppStrings.of(context).wf_reg_rate_limited_female
                : AppStrings.of(context).wf_reg_rate_limited_male,
      );
    }

    context.push(AppRoutes.verifyCode, extra: start);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

    return BlocListener<CountryDialCodesCubit, CountryDialCodesState>(
      listener: (context, state) {
        if (state is CountryDialCodesLoadedState &&
            state.items.isNotEmpty &&
            _selectedDialCode == null) {
          setState(() => _selectedDialCode = _defaultCountry(state.items));
        }
      },
      child: BlocConsumer<RegistrationCubit, RegistrationState>(
        listenWhen: (previous, current) => current is RegistrationErrorState,
        listener: (context, state) {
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
                        BlocBuilder<
                          CountryDialCodesCubit,
                          CountryDialCodesState
                        >(
                          builder: (context, codesState) {
                            if (codesState is CountryDialCodesLoadedState) {
                              final items = codesState.items;
                              if (items.isEmpty) {
                                return _PhoneFieldUnavailable(
                                  label: l10n.wf_reg_phone_label,
                                  message: l10n.common_no_data,
                                );
                              }
                              final selected = _selectedDialCode ?? items.first;
                              final selectedIndex = items.indexOf(selected);
                              return _PhoneField(
                                label: l10n.wf_reg_phone_label,
                                hint: l10n.wf_reg_phone_hint,
                                controller: _phoneController,
                                dialCodes: items,
                                dialIndex:
                                    selectedIndex < 0 ? 0 : selectedIndex,
                                onDialChanged:
                                    isSubmitting
                                        ? null
                                        : (index) => setState(
                                          () =>
                                              _selectedDialCode = items[index],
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
                              );
                            }
                            if (codesState is CountryDialCodesErrorState) {
                              return _PhoneFieldUnavailable(
                                label: l10n.wf_reg_phone_label,
                                message: codesState.message,
                              );
                            }
                            return _PhoneFieldLoading(
                              label: l10n.wf_reg_phone_label,
                            );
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
                      const SizedBox(height: 20),
                      _GenderPicker(
                        value: _gender,
                        enabled: !isSubmitting,
                        showError: _showGenderError,
                        onChanged: (value) {
                          setState(() {
                            _gender = value;
                            _showGenderError = false;
                          });
                        },
                      ),
                      const SizedBox(height: 22),
                      AppButton(
                        title: l10n.wf_reg_continue,
                        icon: Icons.arrow_forward_rounded,
                        isLoading: isSubmitting,
                        onPressed:
                            isSubmitting ||
                                    (_isPhone && _selectedDialCode == null)
                                ? null
                                : _submit,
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
      ),
    );
  }
}

class _PhoneField extends StatelessWidget {
  const _PhoneField({
    required this.label,
    required this.hint,
    required this.controller,
    required this.dialCodes,
    required this.dialIndex,
    required this.onDialChanged,
    required this.validator,
  });

  final String label;
  final String hint;
  final TextEditingController controller;
  final List<CountryDialCode> dialCodes;
  final int dialIndex;
  final ValueChanged<int>? onDialChanged;
  final String? Function(String?) validator;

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
              PopupMenuButton<int>(
                enabled: onDialChanged != null,
                initialValue: dialIndex,
                onSelected: onDialChanged,
                position: PopupMenuPosition.under,
                itemBuilder:
                    (context) => [
                      for (var i = 0; i < dialCodes.length; i++)
                        PopupMenuItem<int>(
                          value: i,
                          child: Text(
                            dialCodes[i].menuLabel,
                            style: const TextStyle(
                              fontFamily: AppTypography.fontFamily,
                              fontSize: 13,
                            ),
                          ),
                        ),
                    ],
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 15,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        dialCodes[dialIndex].dialCode,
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

class _PhoneFieldLoading extends StatelessWidget {
  const _PhoneFieldLoading({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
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
          width: double.infinity,
          decoration: BoxDecoration(
            color: context.semanticColors.fieldFill,
            borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
            border: Border.all(color: context.hairlineColor),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 17),
          alignment: AlignmentDirectional.centerStart,
          child: const SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      ],
    );
  }
}

class _PhoneFieldUnavailable extends StatelessWidget {
  const _PhoneFieldUnavailable({required this.label, required this.message});

  final String label;
  final String message;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);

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
          width: double.infinity,
          decoration: BoxDecoration(
            color: context.semanticColors.fieldFill,
            borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
            border: Border.all(color: context.hairlineColor),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (message.trim().isNotEmpty)
                Text(
                  message,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 11,
                    height: 1.5,
                    color: context.mutedColor,
                  ),
                ),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton(
                  onPressed: () => context.read<CountryDialCodesCubit>().load(),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    l10n.core_retry,
                    style: const TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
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

class _GenderPicker extends StatelessWidget {
  const _GenderPicker({
    required this.value,
    required this.enabled,
    required this.showError,
    required this.onChanged,
  });

  final MemberGender? value;
  final bool enabled;
  final bool showError;
  final ValueChanged<MemberGender> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final noteColor =
        showError ? context.colorScheme.error : context.mutedColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 4, bottom: 6),
          child: Text(
            l10n.wf_reg_gender_label,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 12,
              height: 1.4,
              fontWeight: FontWeight.w600,
              color: context.inkColor,
            ),
          ),
        ),
        WefaqSegment(
          items: [
            WefaqSegmentItem(label: l10n.wf_male, icon: Icons.male_rounded),
            WefaqSegmentItem(label: l10n.wf_female, icon: Icons.female_rounded),
          ],
          index: value?.index ?? -1,
          onChanged:
              enabled
                  ? (index) => onChanged(MemberGender.values[index])
                  : (_) {},
        ),
        const SizedBox(height: 6),
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 4),
          child: Text(
            showError ? l10n.wf_reg_gender_required : l10n.wf_reg_gender_hint,
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 10.5,
              height: 1.5,
              color: noteColor,
            ),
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
