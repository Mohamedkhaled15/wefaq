import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../../core/widgets/wefaq/wefaq.dart';
import 'profile_options.dart';

/// Big step heading with a one-line description.
class WizardStepHeader extends StatelessWidget {
  const WizardStepHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 22,
            height: 1.35,
            fontWeight: FontWeight.w700,
            color: context.inkColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 12,
            height: 1.7,
            color: context.mutedColor,
          ),
        ),
      ],
    );
  }
}

/// Small field caption with the required / optional suffix.
class WizardFieldLabel extends StatelessWidget {
  const WizardFieldLabel({
    super.key,
    required this.label,
    this.isRequired = false,
    this.isOptional = false,
    this.padding = const EdgeInsets.only(bottom: 6),
  });

  final String label;
  final bool isRequired;
  final bool isOptional;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        children: [
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 12,
                height: 1.5,
                fontWeight: FontWeight.w700,
                color: context.inkColor,
              ),
            ),
          ),
          if (isRequired)
            const Text(
              ' *',
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.accent,
              ),
            ),
          if (isOptional)
            Text(
              '  (${AppStrings.of(context).wf_pb_optional})',
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 10.5,
                color: context.mutedColor,
              ),
            ),
        ],
      ),
    );
  }
}

/// Tappable field that opens the shared option sheet.
class WizardSelectField extends StatelessWidget {
  const WizardSelectField({
    super.key,
    required this.label,
    required this.options,
    required this.value,
    required this.onChanged,
    this.isRequired = false,
    this.isOptional = false,
    this.placeholder,
  });

  final String label;
  final List<WizardOption> options;
  final String value;
  final ValueChanged<String> onChanged;
  final bool isRequired;
  final bool isOptional;
  final String? placeholder;

  Future<void> _open(BuildContext context) async {
    final selected = await showModalBottomSheet<String>(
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
            maxHeight: MediaQuery.sizeOf(context).height * 0.7,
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
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Text(
                  label,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: context.inkColor,
                  ),
                ),
              ),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  padding: const EdgeInsets.only(bottom: 16),
                  itemCount: options.length,
                  itemBuilder: (context, index) {
                    final option = options[index];
                    final isSelected = option.value == value;
                    return ListTile(
                      title: Text(
                        option.label,
                        style: TextStyle(
                          fontFamily: AppTypography.fontFamily,
                          fontSize: 13.5,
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
                                Icons.check_circle_rounded,
                                size: 20,
                                color: context.colorScheme.primary,
                              )
                              : null,
                      onTap: () => Navigator.of(sheetContext).pop(option.value),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );

    if (selected != null) onChanged(selected);
  }

  @override
  Widget build(BuildContext context) {
    final selectedLabel = optionLabel(options, value);
    final hasValue = selectedLabel.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WizardFieldLabel(
          label: label,
          isRequired: isRequired,
          isOptional: isOptional,
        ),
        Material(
          color: context.semanticColors.fieldFill,
          borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => _open(context),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
                border: Border.all(color: context.hairlineColor),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      hasValue
                          ? selectedLabel
                          : (placeholder ??
                              AppStrings.of(context).wf_pb_select),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 13.5,
                        fontWeight:
                            hasValue ? FontWeight.w600 : FontWeight.w400,
                        color: hasValue ? context.inkColor : context.mutedColor,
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
        ),
      ],
    );
  }
}

/// Tappable date field that stores the value as an ISO `yyyy-MM-dd` string.
class WizardDateField extends StatelessWidget {
  const WizardDateField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.isRequired = false,
    this.isOptional = false,
    this.placeholder,
    this.firstDate,
    this.lastDate,
  });

  final String label;

  /// ISO `yyyy-MM-dd`, or an empty string when not set.
  final String value;
  final ValueChanged<String> onChanged;
  final bool isRequired;
  final bool isOptional;
  final String? placeholder;
  final DateTime? firstDate;
  final DateTime? lastDate;

  Future<void> _open(BuildContext context) async {
    final now = DateTime.now();
    final minDate = firstDate ?? DateTime(now.year - 100);
    final maxDate = lastDate ?? now;
    final parsed = DateTime.tryParse(value);
    final initialDate =
        parsed != null && !parsed.isBefore(minDate) && !parsed.isAfter(maxDate)
            ? parsed
            : maxDate;

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: minDate,
      lastDate: maxDate,
      helpText: label,
    );

    if (picked == null) return;
    final month = picked.month.toString().padLeft(2, '0');
    final day = picked.day.toString().padLeft(2, '0');
    onChanged('${picked.year}-$month-$day');
  }

  @override
  Widget build(BuildContext context) {
    final parsed = DateTime.tryParse(value);
    final hasValue = parsed != null;
    final display =
        hasValue
            ? MaterialLocalizations.of(context).formatMediumDate(parsed)
            : (placeholder ?? AppStrings.of(context).wf_reg_dob_placeholder);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WizardFieldLabel(
          label: label,
          isRequired: isRequired,
          isOptional: isOptional,
        ),
        Material(
          color: context.semanticColors.fieldFill,
          borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => _open(context),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
                border: Border.all(color: context.hairlineColor),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 17,
                    color: context.mutedColor,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      display,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 13.5,
                        fontWeight:
                            hasValue ? FontWeight.w600 : FontWeight.w400,
                        color: hasValue ? context.inkColor : context.mutedColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Wrapping selectable pills for one or many values (chips like the Figma kit).
class WizardChoiceGroup extends StatelessWidget {
  const WizardChoiceGroup({
    super.key,
    required this.label,
    required this.options,
    required this.selected,
    required this.onChanged,
    this.isRequired = false,
    this.isOptional = false,
    this.hint,
    this.multi = false,
  });

  final String label;
  final List<WizardOption> options;
  final List<String> selected;
  final ValueChanged<String> onChanged;
  final bool isRequired;
  final bool isOptional;
  final String? hint;
  final bool multi;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WizardFieldLabel(
          label: label,
          isRequired: isRequired,
          isOptional: isOptional,
        ),
        if (hint != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              hint!,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 10.5,
                height: 1.5,
                color: context.mutedColor,
              ),
            ),
          ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final option in options)
              _WizardChoiceChip(
                label: option.label,
                selected: selected.contains(option.value),
                onTap: () => onChanged(option.value),
              ),
          ],
        ),
      ],
    );
  }
}

class _WizardChoiceChip extends StatelessWidget {
  const _WizardChoiceChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;

    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? context.brandTint : context.cardColor,
        borderRadius: BorderRadius.circular(WefaqStyle.pillRadius),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(WefaqStyle.pillRadius),
              border: Border.all(
                color: selected ? scheme.primary : context.hairlineColor,
                width: selected ? 1.3 : 1,
              ),
            ),
            child: Text(
              label,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 11.5,
                height: 1.4,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? scheme.primary : context.inkColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Card with − / value / + for height, age and similar ranges.
class WizardStepper extends StatelessWidget {
  const WizardStepper({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.min = 0,
    this.max = 100,
    this.suffix = '',
    this.placeholder = '—',
    this.isRequired = false,
    this.isOptional = false,
  });

  final String label;
  final int value;
  final ValueChanged<int> onChanged;
  final int min;
  final int max;
  final String suffix;
  final String placeholder;
  final bool isRequired;
  final bool isOptional;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WizardFieldLabel(
          label: label,
          isRequired: isRequired,
          isOptional: isOptional,
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
          decoration: BoxDecoration(
            color: context.semanticColors.fieldFill,
            borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
            border: Border.all(color: context.hairlineColor),
          ),
          child: Row(
            children: [
              _StepButton(
                icon: Icons.remove_rounded,
                enabled: value > min,
                onPressed: () => onChanged((value - 1).clamp(min, max)),
              ),
              Expanded(
                child: Text(
                  value > 0 ? '$value $suffix'.trim() : placeholder,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: value > 0 ? scheme.primary : context.mutedColor,
                  ),
                ),
              ),
              _StepButton(
                icon: Icons.add_rounded,
                enabled: value < max,
                onPressed: () => onChanged((value + 1).clamp(min, max)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.icon,
    required this.enabled,
    required this.onPressed,
  });

  final IconData icon;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 36,
      height: 36,
      child: Material(
        color: enabled ? context.brandTint : context.tileColor,
        borderRadius: BorderRadius.circular(10),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: enabled ? onPressed : null,
          child: Icon(
            icon,
            size: 18,
            color:
                enabled
                    ? context.colorScheme.primary
                    : context.mutedColor.withValues(alpha: 0.5),
          ),
        ),
      ),
    );
  }
}

/// Settings-style switch row used for privacy and visibility toggles.
class WizardToggleRow extends StatelessWidget {
  const WizardToggleRow({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
    this.subtitle,
    this.icon,
  });

  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: WefaqStyle.cardOf(context),
      child: Row(
        children: [
          if (icon != null) ...[
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: context.brandTint,
                borderRadius: BorderRadius.circular(WefaqStyle.tileRadius),
              ),
              child: Icon(icon, size: 19, color: context.colorScheme.primary),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 12.5,
                    height: 1.5,
                    fontWeight: FontWeight.w600,
                    color: context.inkColor,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 10.5,
                      height: 1.6,
                      color: context.mutedColor,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          Switch.adaptive(
            value: value,
            activeTrackColor: context.colorScheme.primary,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

/// Text input that keeps its controller stable across wizard rebuilds.
class WizardTextField extends StatefulWidget {
  const WizardTextField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.hint,
    this.isRequired = false,
    this.isOptional = false,
    this.keyboardType,
    this.maxLines = 1,
    this.minLines,
  });

  final String label;
  final String value;
  final ValueChanged<String> onChanged;
  final String? hint;
  final bool isRequired;
  final bool isOptional;
  final TextInputType? keyboardType;
  final int maxLines;
  final int? minLines;

  @override
  State<WizardTextField> createState() => _WizardTextFieldState();
}

class _WizardTextFieldState extends State<WizardTextField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(covariant WizardTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != _controller.text) {
      _controller.value = TextEditingValue(
        text: widget.value,
        selection: TextSelection.collapsed(offset: widget.value.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final optional = AppStrings.of(context).wf_pb_optional;

    return WefaqTextField(
      label:
          widget.isOptional
              ? '${widget.label} ($optional)'
              : widget.isRequired
              ? '${widget.label} *'
              : widget.label,
      controller: _controller,
      hint: widget.hint,
      keyboardType: widget.keyboardType,
      maxLines: widget.maxLines,
      minLines: widget.minLines,
      onChanged: widget.onChanged,
    );
  }
}

/// Compact read-only info row used by the review / status screens.
class WizardInfoRow extends StatelessWidget {
  const WizardInfoRow({
    super.key,
    required this.label,
    required this.value,
    this.icon,
  });

  final String label;
  final String value;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 15, color: context.mutedColor),
            const SizedBox(width: 8),
          ],
          SizedBox(
            width: 108,
            child: Text(
              label,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 11,
                height: 1.6,
                color: context.mutedColor,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontFamily: AppTypography.fontFamily,
                fontSize: 11.5,
                height: 1.6,
                fontWeight: FontWeight.w600,
                color: context.inkColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
