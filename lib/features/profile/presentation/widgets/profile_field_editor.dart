import 'package:intl/intl.dart';
import 'package:wesall_app/core/ui/flutter_material.dart';

import '../../../../core/localization/app_strings.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/global_theme_ext.dart';
import '../../../profile_builder/presentation/widgets/wizard_controls.dart';
import '../profile_edit_specs.dart';

/// Renders one profile field for whichever kind the spec declares.
///
/// The controls are the wizard's own ([WizardTextField], [WizardChoiceGroup],
/// [WizardStepper], [WizardToggleRow]), so editing a section looks and behaves
/// exactly like filling it in during signup. Only the range slider is local,
/// because the wizard has no control for it.
class ProfileFieldEditor extends StatelessWidget {
  const ProfileFieldEditor({
    super.key,
    required this.field,
    required this.value,
    required this.onChanged,
    this.enabled = true,
  });

  final ProfileFieldSpec field;
  final Object? value;
  final ValueChanged<Object?> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    if (field.kind == ProfileFieldKind.toggle) {
      return _Dimmed(
        enabled: enabled,
        child: WizardToggleRow(
          title: field.label,
          value: value == true,
          onChanged: (next) => onChanged(next),
        ),
      );
    }

    return _Dimmed(
      enabled: enabled,
      child: switch (field.kind) {
        ProfileFieldKind.text => _text(multiline: false),
        ProfileFieldKind.multiline => _text(multiline: true),
        ProfileFieldKind.choice => _choice(),
        ProfileFieldKind.multiChoice => _multiChoice(context),
        ProfileFieldKind.range => _RangeEditor(
          field: field,
          value: value,
          onChanged: onChanged,
        ),
        ProfileFieldKind.stepper => WizardStepper(
          label: field.label,
          value: value is int ? value as int : 0,
          min: field.min,
          max: field.max,
          suffix: field.unit,
          isRequired: field.required,
          onChanged: (next) => onChanged(next),
        ),
        ProfileFieldKind.toggle => const SizedBox.shrink(),
      },
    );
  }

  Widget _text({required bool multiline}) {
    return WizardTextField(
      label: field.label,
      value: value is String ? value as String : '',
      hint: field.hint,
      isRequired: field.required,
      maxLines: multiline ? 4 : 1,
      minLines: multiline ? 4 : null,
      keyboardType: multiline ? TextInputType.multiline : null,
      onChanged: (next) => onChanged(next),
    );
  }

  Widget _choice() {
    return WizardChoiceGroup(
      label: field.label,
      options: field.options,
      selected: value is String ? <String>[value as String] : const <String>[],
      isRequired: field.required,
      hint: field.hint,
      onChanged: (next) => onChanged(next),
    );
  }

  Widget _multiChoice(BuildContext context) {
    final raw = value;
    final selected =
        raw is List
            ? raw.whereType<String>().toList(growable: false)
            : const <String>[];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WizardChoiceGroup(
          label: field.label,
          options: field.options,
          selected: selected,
          multi: true,
          isRequired: field.required,
          hint: field.hint,
          onChanged: (code) {
            final next = <String>[...selected];
            if (!next.remove(code)) {
              final cap = field.maxSelections;
              if (cap != null && next.length >= cap) return;
              next.add(code);
            }
            onChanged(next);
          },
        ),
        if (field.maxSelections != null) ...[
          const SizedBox(height: 6),
          Text(
            '${_decimal(selected.length, context)}/'
            '${_decimal(field.maxSelections!, context)}',
            style: TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 9,
              fontWeight: FontWeight.w600,
              color: context.mutedColor,
            ),
          ),
        ],
      ],
    );
  }

  String _decimal(int value, BuildContext context) {
    final locale = AppStrings.of(context).localeName;
    return NumberFormat.decimalPattern(locale).format(value);
  }
}

/// Dims and blocks interaction for a field whose precondition is off.
class _Dimmed extends StatelessWidget {
  const _Dimmed({required this.enabled, required this.child});

  final bool enabled;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: enabled ? 1 : 0.45,
      child: IgnorePointer(ignoring: !enabled, child: child),
    );
  }
}

/// Inclusive range slider used for weight and preferred age/height.
///
/// An unset range shows the full span; the first drag writes a real value.
class _RangeEditor extends StatelessWidget {
  const _RangeEditor({
    required this.field,
    required this.value,
    required this.onChanged,
  });

  final ProfileFieldSpec field;
  final Object? value;
  final ValueChanged<Object?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppStrings.of(context);
    final format = NumberFormat.decimalPattern(l10n.localeName);
    final range = profileRangeOf(value);
    final start = (range?.start ?? field.min).clamp(field.min, field.max);
    final end = (range?.end ?? field.max).clamp(start, field.max);

    String label(int number) =>
        field.unit.isEmpty
            ? format.format(number)
            : '${format.format(number)} ${field.unit}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WizardFieldLabel(label: field.label),
        Container(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 10, 12, 2),
          decoration: BoxDecoration(
            color: context.semanticColors.fieldFill,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: context.hairlineColor),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    label(start),
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: context.colorScheme.primary,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    label(end),
                    style: TextStyle(
                      fontFamily: AppTypography.fontFamily,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: context.colorScheme.primary,
                    ),
                  ),
                ],
              ),
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  trackHeight: 3,
                  activeTrackColor: context.colorScheme.primary,
                  inactiveTrackColor: context.hairlineColor,
                  thumbColor: context.colorScheme.primary,
                  overlayColor: context.brandTint,
                  rangeThumbShape: const RoundRangeSliderThumbShape(
                    enabledThumbRadius: 8,
                  ),
                  rangeTrackShape: const RoundedRectRangeSliderTrackShape(),
                ),
                child: RangeSlider(
                  values: RangeValues(start.toDouble(), end.toDouble()),
                  min: field.min.toDouble(),
                  max: field.max.toDouble(),
                  divisions: field.max - field.min,
                  onChanged:
                      (values) => onChanged(<int>[
                        values.start.round(),
                        values.end.round(),
                      ]),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
