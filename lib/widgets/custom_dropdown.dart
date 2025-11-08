import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomDropdown - A flexible dropdown component that supports various styling options
 * 
 * Features:
 * - Configurable border styles (bordered/borderless variants)
 * - Custom placeholder text and hint styling
 * - Dropdown icon customization
 * - Form validation support
 * - Responsive design with SizeUtils
 * - Consistent padding and typography
 * 
 * @param items - List of dropdown items to display
 * @param value - Currently selected value
 * @param hintText - Placeholder text when no value is selected
 * @param onChanged - Callback function when selection changes
 * @param validator - Form validation function
 * @param hasBorder - Whether to show border (default: true)
 * @param borderColor - Color of the border
 * @param borderRadius - Border radius value
 * @param textColor - Color of the text
 * @param fontSize - Size of the text
 * @param fontWeight - Weight of the text
 * @param iconPath - Path to the dropdown icon
 * @param iconSize - Size of the dropdown icon
 * @param contentPadding - Padding inside the dropdown
 * @param width - Width of the dropdown
 */
class CustomDropdown extends StatelessWidget {
  const CustomDropdown({
    Key? key,
    required this.items,
    this.value,
    this.hintText,
    this.onChanged,
    this.validator,
    this.hasBorder,
    this.borderColor,
    this.borderRadius,
    this.textColor,
    this.fontSize,
    this.fontWeight,
    this.iconPath,
    this.iconSize,
    this.contentPadding,
    this.width,
  }) : super(key: key);

  /// List of dropdown items to display
  final List<String> items;

  /// Currently selected value
  final String? value;

  /// Placeholder text when no value is selected
  final String? hintText;

  /// Callback function when selection changes
  final ValueChanged<String?>? onChanged;

  /// Form validation function
  final FormFieldValidator<String>? validator;

  /// Whether to show border
  final bool? hasBorder;

  /// Color of the border
  final Color? borderColor;

  /// Border radius value
  final double? borderRadius;

  /// Color of the text
  final Color? textColor;

  /// Size of the text
  final double? fontSize;

  /// Weight of the text
  final FontWeight? fontWeight;

  /// Path to the dropdown icon
  final String? iconPath;

  /// Size of the dropdown icon
  final double? iconSize;

  /// Padding inside the dropdown
  final EdgeInsetsGeometry? contentPadding;

  /// Width of the dropdown
  final double? width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: DropdownButtonFormField<String>(
        value: value,
        items: items.map((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(
              item,
              style: TextStyleHelper.instance.bodyTextPoppins.copyWith(
                  color: textColor ?? Color(0xCC221F1F), height: 1.53),
            ),
          );
        }).toList(),
        onChanged: onChanged,
        validator: validator,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyleHelper.instance.bodyTextPoppins
              .copyWith(color: textColor ?? Color(0xCC221F1F), height: 1.53),
          suffixIcon: Padding(
            padding: EdgeInsets.only(right: 20.h),
            child: CustomImageView(
              imagePath: iconPath ?? ImageConstant.imgIconInside,
              height: iconSize ?? 14.h,
              width: iconSize ?? 14.h,
            ),
          ),
          suffixIconConstraints: BoxConstraints(
            minWidth: (iconSize ?? 14.h) + 20.h,
            minHeight: iconSize ?? 14.h,
          ),
          contentPadding:
              contentPadding ?? EdgeInsets.fromLTRB(20.h, 20.h, 34.h, 20.h),
          border: _buildBorder(),
          enabledBorder: _buildBorder(),
          focusedBorder: _buildBorder(),
          errorBorder: _buildBorder(isError: true),
          focusedErrorBorder: _buildBorder(isError: true),
          filled: true,
          fillColor: appTheme.transparentCustom,
        ),
        dropdownColor: appTheme.whiteCustom,
        icon: SizedBox.shrink(), // Hide default dropdown icon
        isExpanded: true,
        style: TextStyleHelper.instance.bodyTextPoppins
            .copyWith(color: textColor ?? Color(0xCC221F1F), height: 1.53),
      ),
    );
  }

  /// Builds the border based on hasBorder flag
  InputBorder _buildBorder({bool isError = false}) {
    final bool showBorder = hasBorder ?? true;
    final Color effectiveBorderColor =
        isError ? appTheme.redCustom : (borderColor ?? Color(0x7F1D438A));

    if (!showBorder && !isError) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius ?? 10.h),
        borderSide: BorderSide.none,
      );
    }

    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(borderRadius ?? 10.h),
      borderSide: BorderSide(
        color: effectiveBorderColor,
        width: 1.h,
      ),
    );
  }
}
