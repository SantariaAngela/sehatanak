import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomFloatingTextField - A customizable floating label text field component
 * 
 * This component provides a text input field with floating label animation,
 * customizable styling, optional suffix icons, and form validation support.
 * Perfect for forms requiring elegant text input with consistent design.
 * 
 * @param controller - TextEditingController for managing text input
 * @param labelText - Floating label text displayed above the field
 * @param hintText - Placeholder text shown when field is empty
 * @param suffixIconPath - Optional path to suffix icon (SVG/PNG)
 * @param validator - Form validation function
 * @param onTap - Callback for tap events (useful for date pickers)
 * @param keyboardType - Type of keyboard to display
 * @param readOnly - Whether the field is read-only
 * @param textStyle - Custom text style for input text
 * @param labelStyle - Custom style for floating label
 * @param hintStyle - Custom style for hint text
 * @param borderColor - Border color for the input field
 * @param focusedBorderColor - Border color when field is focused
 * @param borderRadius - Border radius for rounded corners
 * @param contentPadding - Internal padding for the text field
 * @param suffixIconSize - Size of the suffix icon
 * @param backgroundColor - Background color of the text field
 */
class CustomFloatingTextField extends StatelessWidget {
  const CustomFloatingTextField({
    Key? key,
    this.controller,
    this.labelText,
    this.hintText,
    this.suffixIconPath,
    this.validator,
    this.onTap,
    this.keyboardType,
    this.readOnly,
    this.textStyle,
    this.labelStyle,
    this.hintStyle,
    this.borderColor,
    this.focusedBorderColor,
    this.borderRadius,
    this.contentPadding,
    this.suffixIconSize,
    this.backgroundColor,
  }) : super(key: key);

  /// Controller for managing the text input
  final TextEditingController? controller;

  /// Text displayed as floating label
  final String? labelText;

  /// Placeholder text when field is empty
  final String? hintText;

  /// Path to suffix icon image
  final String? suffixIconPath;

  /// Validation function for form validation
  final String? Function(String?)? validator;

  /// Callback when the field is tapped
  final VoidCallback? onTap;

  /// Keyboard type for input
  final TextInputType? keyboardType;

  /// Whether the field is read-only
  final bool? readOnly;

  /// Text style for input content
  final TextStyle? textStyle;

  /// Text style for floating label
  final TextStyle? labelStyle;

  /// Text style for hint text
  final TextStyle? hintStyle;

  /// Border color of the input field
  final Color? borderColor;

  /// Border color when focused
  final Color? focusedBorderColor;

  /// Border radius for rounded corners
  final double? borderRadius;

  /// Internal padding of the text field
  final EdgeInsetsGeometry? contentPadding;

  /// Size of the suffix icon
  final double? suffixIconSize;

  /// Background color of the text field
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      onTap: onTap,
      keyboardType: keyboardType ?? TextInputType.text,
      readOnly: readOnly ?? false,
      style: textStyle ?? _getDefaultTextStyle(),
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        labelStyle: labelStyle ?? _getDefaultLabelStyle(),
        hintStyle: hintStyle ?? _getDefaultHintStyle(),
        filled: backgroundColor != null,
        fillColor: backgroundColor,
        contentPadding: contentPadding ?? _getDefaultContentPadding(),
        suffixIcon: suffixIconPath != null ? _buildSuffixIcon() : null,
        border: _buildBorder(),
        enabledBorder: _buildBorder(),
        focusedBorder: _buildFocusedBorder(),
        errorBorder: _buildErrorBorder(),
        focusedErrorBorder: _buildErrorBorder(),
        floatingLabelBehavior: FloatingLabelBehavior.auto,
      ),
    );
  }

  /// Builds the suffix icon widget
  Widget _buildSuffixIcon() {
    return Padding(
      padding: EdgeInsets.all(12.h),
      child: CustomImageView(
        imagePath: suffixIconPath!,
        height: suffixIconSize ?? 14.h,
        width: suffixIconSize ?? 14.h,
        fit: BoxFit.contain,
      ),
    );
  }

  /// Builds the default border
  OutlineInputBorder _buildBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(borderRadius ?? 10.h),
      borderSide: BorderSide(
        color: borderColor ?? Color(0x7f1d438a),
        width: 1.h,
      ),
    );
  }

  /// Builds the focused border
  OutlineInputBorder _buildFocusedBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(borderRadius ?? 10.h),
      borderSide: BorderSide(
        color: focusedBorderColor ?? Color(0xFF1d438a),
        width: 1.5.h,
      ),
    );
  }

  /// Builds the error border
  OutlineInputBorder _buildErrorBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(borderRadius ?? 10.h),
      borderSide: BorderSide(
        color: appTheme.redCustom,
        width: 1.h,
      ),
    );
  }

  /// Gets default text style
  TextStyle _getDefaultTextStyle() {
    return TextStyleHelper.instance.body14MediumPoppins.copyWith(height: 1.5);
  }

  /// Gets default label style
  TextStyle _getDefaultLabelStyle() {
    return TextStyleHelper.instance.body14RegularPoppins;
  }

  /// Gets default hint style
  TextStyle _getDefaultHintStyle() {
    return TextStyleHelper.instance.body14RegularPoppins;
  }

  /// Gets default content padding
  EdgeInsetsGeometry _getDefaultContentPadding() {
    return EdgeInsets.symmetric(
      horizontal: 20.h,
      vertical: 16.h,
    );
  }
}
