import 'package:flutter/material.dart';

import '../core/app_export.dart';

/**
 * CustomEditText - A reusable text input field component with customizable styling
 * 
 * @param placeholder - The placeholder text to display when the field is empty
 * @param controller - TextEditingController to manage the text input
 * @param validator - Function to validate the input text
 * @param keyboardType - The type of keyboard to display for text input
 * @param onTap - Callback function when the text field is tapped
 * @param readOnly - Whether the text field should be read-only
 * @param maxLines - Maximum number of lines for the text field
 * @param textStyle - Custom text style for the input text
 * @param borderColor - Color of the text field border
 * @param borderRadius - Border radius for the text field
 * @param contentPadding - Padding inside the text field
 */
class CustomEditText extends StatelessWidget {
  const CustomEditText({
    Key? key,
    this.placeholder,
    this.controller,
    this.validator,
    this.keyboardType,
    this.onTap,
    this.readOnly,
    this.maxLines,
    this.textStyle,
    this.borderColor,
    this.borderRadius,
    this.contentPadding,
  }) : super(key: key);

  /// Placeholder text displayed when the field is empty
  final String? placeholder;

  /// Controller to manage the text input
  final TextEditingController? controller;

  /// Function to validate the input text
  final String? Function(String?)? validator;

  /// Type of keyboard to display
  final TextInputType? keyboardType;

  /// Callback function when the text field is tapped
  final VoidCallback? onTap;

  /// Whether the text field should be read-only
  final bool? readOnly;

  /// Maximum number of lines for the text field
  final int? maxLines;

  /// Custom text style for the input text
  final TextStyle? textStyle;

  /// Color of the text field border
  final Color? borderColor;

  /// Border radius for the text field
  final double? borderRadius;

  /// Padding inside the text field
  final EdgeInsets? contentPadding;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType ?? TextInputType.text,
      onTap: onTap,
      readOnly: readOnly ?? false,
      maxLines: maxLines ?? 1,
      style: textStyle ??
          TextStyleHelper.instance.title17MediumPoppins.copyWith(
              color: Color(0xFF221F1F).withAlpha(204), height: 26.h / 17.fSize),
      decoration: InputDecoration(
        hintText: placeholder ?? "Santaria",
        hintStyle: TextStyleHelper.instance.title17MediumPoppins.copyWith(
            color: Color(0xFF221F1F).withAlpha(204), height: 26.h / 17.fSize),
        contentPadding: contentPadding ??
            EdgeInsets.symmetric(
              horizontal: 18.h,
              vertical: 14.h,
            ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 10.h),
          borderSide: BorderSide(
            color: borderColor ?? Color(0xFF1D438A).withAlpha(128),
            width: 1.h,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 10.h),
          borderSide: BorderSide(
            color: borderColor ?? Color(0xFF1D438A).withAlpha(128),
            width: 1.h,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 10.h),
          borderSide: BorderSide(
            color: borderColor ?? Color(0xFF1D438A).withAlpha(128),
            width: 1.h,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 10.h),
          borderSide: BorderSide(
            color: appTheme.redCustom,
            width: 1.h,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 10.h),
          borderSide: BorderSide(
            color: appTheme.redCustom,
            width: 1.h,
          ),
        ),
      ),
    );
  }
}
