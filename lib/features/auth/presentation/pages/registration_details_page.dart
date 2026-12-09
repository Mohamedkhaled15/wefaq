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
import '../../domain/entities/registration_gender.dart';
import '../../domain/entities/registration_policy.dart';
import '../../domain/entities/registration_select_option.dart';
import '../controllers/auth_cubit.dart';
import '../controllers/registration_cubit.dart';
import '../controllers/registration_options_cubit.dart';
import '../controllers/registration_options_state.dart';
import '../controllers/registration_state.dart';
import '../widgets/auth_flow_widgets.dart';

/// Final Phase 1 step: the account details that go with the single-use
/// `verification_token` and the recorded consent in `POST /signup`.
///
/// The frozen contract requires first/last name, gender (`male|female`),
/// date of birth, password + confirmation and `on_behalf`; the phone/email and
/// the consent versions are owned by [RegistrationCubit].
class RegistrationDetailsPage extends StatefulWidget {
  const RegistrationDetailsPage({super.key});

  @override
  State<RegistrationDetailsPage> createState() =>
      _RegistrationDetailsPageState();
}

class _RegistrationDetailsPageState extends State<RegistrationDetailsPage> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  RegistrationGender? _gender;
  DateTime? _dateOfBirth;
  int? _onBehalf;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  RegistrationPolicy _policy() {
    final optionsState = context.read<RegistrationOptionsCubit>().state;
    if (optionsState is RegistrationOptionsLoadedState) {
      return optionsState.options.policy;
    }
    return RegistrationPolicy.defaults;
  }

  List<RegistrationSelectOption> _apiOnBehalfOptions() {
    final optionsState = context.read<RegistrationOptionsCubit>().state;
    if (optionsState is RegistrationOptionsLoadedState) {
      return optionsState.options.onBehalfOptions;
    }
    return const <RegistrationSelectOption>[];
  }

  /// Relation ids from the API, with the known fallback ids when the options
  /// have not loaded yet (or the backend is offline).
  List<_OnBehalfOption> _onBehalfOptions(
    List<RegistrationSelectOption> source,
  ) {
    final options = <_OnBehalfOption>[];
    final seen = <int>{};

    for (final option in source) {
      final id = int.tryParse(option.value.trim());
      if (id == null || id <= 0 || !seen.add(id)) continue;

      final localized = _onBehalfLabel(id);
      final label = localized.isNotEmpty ? localized : option.label.trim();
      if (label.isEmpty) continue;

      options.add(_OnBehalfOption(id: id, label: label));
    }

    if (options.isEmpty) {
      for (final id in _fallbackOnBehalfIds) {
        final label = _onBehalfLabel(id);
        if (label.isNotEmpty) {
          options.add(_OnBehalfOption(id: id, label: label));
        }
      }
    }

    return options;
  }

  /// User choice, otherwise "myself" (id 2), otherwise the policy default,
  /// otherwise the first available relation.
  int _resolvedOnBehalf(
    List<_OnBehalfOption> options,
    RegistrationPolicy policy,
  ) {
    if (options.isEmpty) return _onBehalf ?? 2;

    final current = _onBehalf;
    if (current != null && options.any((option) => option.id == current)) {
      return current;
    }
    for (final option in options) {
      if (option.id == 2) return option.id;
    }
    if (options.any((option) => option.id == policy.onBehalfDefault)) {
      return policy.onBehalfDefault;
    }
    return options.first.id;
  }

  String _onBehalfLabel(int id) {
    final l10n = AppStrings.of(context);
    return switch (id) {
      2 => l10n.wf_reg_on_behalf_myself,
      6 => l10n.wf_reg_on_behalf_son,
      4 => l10n.wf_reg_on_behalf_sister,
      5 => l10n.wf_reg_on_behalf_brother,
      1 => l10n.wf_reg_on_behalf_relative,
      8 => l10n.wf_reg_on_behalf_friend,
      _ => '',
    };
  }

  int _ageAt(DateTime birthDate, DateTime today) {
    var age = today.year - birthDate.year;
    if (today.month < birthDate.month ||
        (today.month == birthDate.month && today.day < birthDate.day)) {
      age -= 1;
    }
    return age;
  }

  Future<void> _pickDateOfBirth(FormFieldState<DateTime> field) async {
    FocusScope.of(context).unfocus();

    final policy = _policy();
    final today = DateUtils.dateOnly(DateTime.now());
    final firstDate = DateTime(today.year - 100, today.month, today.day);
    final lastDate = DateTime(
      today.year - policy.minAge,
      today.month,
      today.day,
    );

    var initialDate =
        _dateOfBirth ?? DateTime(today.year - 25, today.month, today.day);
    if (initialDate.isAfter(lastDate)) initialDate = lastDate;
    if (initialDate.isBefore(firstDate)) initialDate = firstDate;

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
      helpText: AppStrings.of(context).wf_reg_dob,
      cancelText: AppStrings.of(context).common_cancel,
      confirmText: AppStrings.of(context).core_ok,
    );
    if (!mounted || picked == null) return;

    setState(() => _dateOfBirth = picked);
    field.didChange(picked);
  }

  Future<void> _pickOnBehalf(
    List<_OnBehalfOption> options,
    int selectedId,
  ) async {
    FocusScope.of(context).unfocus();

    final l10n = AppStrings.of(context);
    final picked = await showModalBottomSheet<int>(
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
            maxHeight: MediaQuery.sizeOf(context).height * 0.6,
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
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 4),
                child: Text(
                  l10n.wf_reg_on_behalf,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: context.inkColor,
                  ),
                ),
              ),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  padding: const EdgeInsets.only(top: 4, bottom: 16),
                  itemCount: options.length,
                  itemBuilder: (context, index) {
                    final option = options[index];
                    final isSelected = option.id == selectedId;

                    return ListTile(
                      title: Text(
                        option.label,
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
                      trailing:
                          isSelected
                              ? Icon(
                                Icons.check_rounded,
                                size: 20,
                                color: context.colorScheme.primary,
                              )
                              : null,
                      onTap: () => Navigator.of(sheetContext).pop(option.id),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );

    if (!mounted || picked == null) return;
    setState(() => _onBehalf = picked);
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final gender = _gender;
    final dateOfBirth = _dateOfBirth;
    if (gender == null || dateOfBirth == null) return;

    final policy = _policy();
    final options = _onBehalfOptions(_apiOnBehalfOptions());

    await context.read<RegistrationCubit>().submitSignUp(
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      gender: gender,
      dateOfBirth: dateOfBirth,
      password: _passwordController.text,
      passwordConfirmation: _confirmPasswordController.text,
      onBehalf: _resolvedOnBehalf(options, policy),
    );
  }

  void _onState(BuildContext context, RegistrationState state) {
    final l10n = AppStrings.of(context);

    if (state is RegistrationCompletedState) {
      final session = state.session;
      if (session != null) {
        context.read<AuthCubit>().adoptSession(session);
        AppToast.showSuccess(context, message: l10n.wf_reg_success);
        context.go(AppRoutes.profileBuilder);
      } else {
        // No automatic session: send the new member to the sign-in screen.
        AppToast.showSuccess(context, message: l10n.wf_reg_success);
        context.go(AppRoutes.login);
      }
      return;
    }

    if (state is RegistrationDuplicateAccountState) {
      AppToast.showError(context, message: state.message);
      context.go(AppRoutes.login);
      return;
    }

    if (state is RegistrationErrorState) {
      AppToast.showError(context, message: state.message);
      context.read<RegistrationCubit>().clearError();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final optionsState = context.watch<RegistrationOptionsCubit>().state;
    final options =
        optionsState is RegistrationOptionsLoadedState
            ? optionsState.options
            : null;
    final policy = options?.policy ?? RegistrationPolicy.defaults;
    final onBehalfOptions = _onBehalfOptions(
      options?.onBehalfOptions ?? const <RegistrationSelectOption>[],
    );
    final selectedOnBehalfId = _resolvedOnBehalf(onBehalfOptions, policy);

    return BlocConsumer<RegistrationCubit, RegistrationState>(
      listenWhen:
          (previous, current) =>
              current is RegistrationCompletedState ||
              current is RegistrationDuplicateAccountState ||
              current is RegistrationErrorState,
      listener: _onState,
      builder: (context, state) {
        final isSubmitting = state is RegistrationSubmittingState;
        final today = DateUtils.dateOnly(DateTime.now());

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
                child: IgnorePointer(
                  ignoring: isSubmitting,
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
                        l10n.wf_reg_details_title,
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
                        l10n.wf_reg_details_sub,
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 13,
                          height: 1.7,
                          color: context.mutedColor,
                        ),
                      ),
                      const SizedBox(height: 22),
                      WefaqTextField(
                        label: l10n.wf_reg_first_name,
                        controller: _firstNameController,
                        hint: l10n.wf_first_name_hint,
                        prefixIcon: Icons.person_outline_rounded,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.givenName],
                        validator: (value) {
                          if ((value ?? '').trim().isEmpty) {
                            return l10n.wf_reg_required;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      WefaqTextField(
                        label: l10n.wf_reg_last_name,
                        controller: _lastNameController,
                        hint: l10n.wf_last_name_hint,
                        prefixIcon: Icons.person_outline_rounded,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.familyName],
                        validator: (value) {
                          if ((value ?? '').trim().isEmpty) {
                            return l10n.wf_reg_required;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 18),
                      _FieldLabel(text: l10n.wf_reg_gender),
                      const SizedBox(height: 6),
                      FormField<RegistrationGender>(
                        validator:
                            (value) =>
                                value == null ? l10n.wf_reg_required : null,
                        builder: (field) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: _ChoicePill(
                                      label: l10n.wf_male,
                                      icon: Icons.male_rounded,
                                      selected:
                                          field.value ==
                                          RegistrationGender.male,
                                      onTap:
                                          () => _selectGender(
                                            field,
                                            RegistrationGender.male,
                                          ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: _ChoicePill(
                                      label: l10n.wf_female,
                                      icon: Icons.female_rounded,
                                      selected:
                                          field.value ==
                                          RegistrationGender.female,
                                      onTap:
                                          () => _selectGender(
                                            field,
                                            RegistrationGender.female,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                              if (field.hasError)
                                _FieldError(text: field.errorText!),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 18),
                      _FieldLabel(text: l10n.wf_reg_dob),
                      const SizedBox(height: 6),
                      FormField<DateTime>(
                        validator: (value) {
                          if (value == null) return l10n.wf_reg_required;
                          final age = _ageAt(value, today);
                          if (age > 100) return l10n.wf_reg_invalid_dob;
                          if (age < policy.minAge) {
                            return l10n.wf_reg_age_min(policy.minAge);
                          }
                          return null;
                        },
                        builder: (field) {
                          final date = field.value;
                          final display =
                              date == null
                                  ? l10n.wf_reg_dob_placeholder
                                  : MaterialLocalizations.of(
                                    context,
                                  ).formatMediumDate(date);

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _PickerField(
                                text: display,
                                isPlaceholder: date == null,
                                icon: Icons.calendar_month_outlined,
                                hasError: field.hasError,
                                onTap: () => _pickDateOfBirth(field),
                              ),
                              if (field.hasError)
                                _FieldError(text: field.errorText!),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 18),
                      _FieldLabel(text: l10n.wf_reg_on_behalf),
                      const SizedBox(height: 6),
                      _PickerField(
                        text:
                            onBehalfOptions
                                .firstWhere(
                                  (option) => option.id == selectedOnBehalfId,
                                  orElse: () => onBehalfOptions.first,
                                )
                                .label,
                        icon: Icons.people_outline_rounded,
                        onTap:
                            () => _pickOnBehalf(
                              onBehalfOptions,
                              selectedOnBehalfId,
                            ),
                      ),
                      const SizedBox(height: 18),
                      WefaqTextField(
                        label: l10n.wf_reg_password,
                        controller: _passwordController,
                        hint: '••••••••',
                        prefixIcon: Icons.lock_outline_rounded,
                        obscure: true,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.newPassword],
                        validator: (value) {
                          final password = value ?? '';
                          if (password.isEmpty) return l10n.wf_reg_required;
                          if (password.length < 8) {
                            return l10n.wf_reg_password_short;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      WefaqTextField(
                        label: l10n.wf_reg_password_confirm,
                        controller: _confirmPasswordController,
                        hint: '••••••••',
                        prefixIcon: Icons.lock_outline_rounded,
                        obscure: true,
                        textInputAction: TextInputAction.done,
                        autofillHints: const [AutofillHints.newPassword],
                        validator: (value) {
                          if ((value ?? '').isEmpty) {
                            return l10n.wf_reg_required;
                          }
                          if (value != _passwordController.text) {
                            return l10n.wf_reg_password_mismatch;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 26),
                      AppButton(
                        title: l10n.wf_reg_create_account,
                        isLoading: isSubmitting,
                        onPressed: isSubmitting ? null : _submit,
                      ),
                      const SizedBox(height: 12),
                      AuthAssuranceNote(text: l10n.wf_consent_secure),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _selectGender(
    FormFieldState<RegistrationGender> field,
    RegistrationGender gender,
  ) {
    setState(() => _gender = gender);
    field.didChange(gender);
  }
}

class _OnBehalfOption {
  const _OnBehalfOption({required this.id, required this.label});

  final int id;
  final String label;
}

const List<int> _fallbackOnBehalfIds = [2, 6, 4, 5, 1, 8];

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 4),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: AppTypography.fontFamily,
          fontSize: 12,
          height: 1.4,
          fontWeight: FontWeight.w600,
          color: context.inkColor,
        ),
      ),
    );
  }
}

class _FieldError extends StatelessWidget {
  const _FieldError({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 4, top: 6),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: AppTypography.fontFamily,
          fontSize: 11,
          color: context.colorScheme.error,
        ),
      ),
    );
  }
}

class _ChoicePill extends StatelessWidget {
  const _ChoicePill({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final foreground = selected ? scheme.primary : context.mutedColor;

    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? context.brandTint : context.semanticColors.fieldFill,
        borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            height: 52,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
              border: Border.all(
                color: selected ? scheme.primary : context.hairlineColor,
                width: selected ? 1.4 : 1,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 20, color: foreground),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 13,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                      color: selected ? scheme.primary : context.inkColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PickerField extends StatelessWidget {
  const _PickerField({
    required this.text,
    required this.icon,
    required this.onTap,
    this.isPlaceholder = false,
    this.hasError = false,
  });

  final String text;
  final IconData icon;
  final VoidCallback onTap;
  final bool isPlaceholder;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.semanticColors.fieldFill,
      borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
            border: Border.all(
              color:
                  hasError ? context.colorScheme.error : context.hairlineColor,
            ),
          ),
          child: Row(
            children: [
              Icon(icon, size: 18, color: context.colorScheme.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 13.5,
                    fontWeight:
                        isPlaceholder ? FontWeight.w400 : FontWeight.w500,
                    color:
                        isPlaceholder ? context.mutedColor : context.inkColor,
                  ),
                ),
              ),
              Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 20,
                color: context.mutedColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
