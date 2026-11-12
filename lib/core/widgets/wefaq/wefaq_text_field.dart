import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_typography.dart';
import 'wefaq_style.dart';

/// Label-above-field input from the Wefaq auth screens.
class WefaqTextField extends StatefulWidget {
  const WefaqTextField({
    super.key,
    required this.label,
    this.controller,
    this.hint,
    this.prefixIcon,
    this.leadingText,
    this.keyboardType,
    this.obscure = false,
    this.validator,
    this.onChanged,
    this.textInputAction,
    this.inputFormatters,
    this.autofillHints,
    this.suffix,
    this.labelTrailing,
  });

  final String label;
  final TextEditingController? controller;
  final String? hint;
  final IconData? prefixIcon;
  final String? leadingText;
  final TextInputType? keyboardType;
  final bool obscure;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final Iterable<String>? autofillHints;
  final Widget? suffix;
  final Widget? labelTrailing;

  @override
  State<WefaqTextField> createState() => _WefaqTextFieldState();
}

class _WefaqTextFieldState extends State<WefaqTextField> {
  late bool _obscured = widget.obscure;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 4, bottom: 6),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  widget.label,
                  style: const TextStyle(
                    fontFamily: AppTypography.fontFamily,
                    fontSize: 12,
                    height: 1.4,
                    fontWeight: FontWeight.w600,
                    color: AppColors.brandInk,
                  ),
                ),
              ),
              if (widget.labelTrailing != null) widget.labelTrailing!,
            ],
          ),
        ),
        TextFormField(
          controller: widget.controller,
          keyboardType: widget.keyboardType,
          obscureText: _obscured,
          validator: widget.validator,
          onChanged: widget.onChanged,
          textInputAction: widget.textInputAction,
          inputFormatters: widget.inputFormatters,
          autofillHints: widget.autofillHints,
          cursorColor: AppColors.primary,
          style: const TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 14,
            height: 1.5,
            fontWeight: FontWeight.w500,
            color: AppColors.brandInk,
          ),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: const TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: AppColors.gullGrey,
            ),
            prefixIcon:
                widget.prefixIcon == null && widget.leadingText == null
                    ? null
                    : Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: 14,
                        end: 10,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (widget.leadingText != null)
                            Text(
                              widget.leadingText!,
                              style: const TextStyle(
                                fontFamily: AppTypography.fontFamily,
                                fontSize: 17,
                                fontWeight: FontWeight.w400,
                                color: AppColors.primary,
                              ),
                            ),
                          if (widget.prefixIcon != null)
                            Icon(
                              widget.prefixIcon,
                              size: 18,
                              color: AppColors.primary,
                            ),
                        ],
                      ),
                    ),
            prefixIconConstraints: const BoxConstraints(minWidth: 0),
            suffixIcon:
                widget.obscure
                    ? IconButton(
                      onPressed: () => setState(() => _obscured = !_obscured),
                      icon: Icon(
                        _obscured
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        size: 19,
                        color: AppColors.gullGrey,
                      ),
                    )
                    : widget.suffix,
            filled: true,
            fillColor: AppColors.white,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 17,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
              borderSide: const BorderSide(color: AppColors.hairline),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
              borderSide: const BorderSide(color: AppColors.hairline),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
              borderSide: const BorderSide(
                color: AppColors.primary,
                width: 1.3,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
              borderSide: const BorderSide(color: AppColors.error),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(WefaqStyle.fieldRadius),
              borderSide: const BorderSide(color: AppColors.error, width: 1.3),
            ),
            errorStyle: const TextStyle(
              fontFamily: AppTypography.fontFamily,
              fontSize: 11,
              color: AppColors.error,
            ),
          ),
        ),
      ],
    );
  }
}
