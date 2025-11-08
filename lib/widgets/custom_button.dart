import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomButton - A flexible button component that supports various configurations
 * 
 * Features:
 * - Supports left and right images
 * - Customizable background colors and gradients
 * - Flexible text styling
 * - Configurable border radius and padding
 * - Responsive design using SizeUtils
 * - Validator support for form integration
 * 
 * @param text - Button text content
 * @param onPressed - Callback function when button is pressed
 * @param width - Button width (required for proper layout)
 * @param height - Button height
 * @param leftImage - Path to left side image
 * @param rightImage - Path to right side image
 * @param backgroundColor - Button background color
 * @param textColor - Button text color
 * @param fontSize - Text font size
 * @param fontWeight - Text font weight
 * @param borderRadius - Button border radius
 * @param padding - Internal padding
 * @param margin - External margin
 * @param isEnabled - Whether button is enabled
 * @param validator - Validation function for form integration
 */
class CustomButton extends StatelessWidget {
  const CustomButton({
    Key? key,
    this.text,
    this.onPressed,
    required this.width,
    this.height,
    this.leftImage,
    this.rightImage,
    this.backgroundColor,
    this.textColor,
    this.fontSize,
    this.fontWeight,
    this.borderRadius,
    this.padding,
    this.margin,
    this.isEnabled,
    this.validator,
  }) : super(key: key);

  /// Button text content
  final String? text;

  /// Callback function when button is pressed
  final VoidCallback? onPressed;

  /// Button width (required parameter)
  final double width;

  /// Button height
  final double? height;

  /// Path to left side image
  final String? leftImage;

  /// Path to right side image
  final String? rightImage;

  /// Button background color
  final Color? backgroundColor;

  /// Button text color
  final Color? textColor;

  /// Text font size
  final double? fontSize;

  /// Text font weight
  final FontWeight? fontWeight;

  /// Button border radius
  final double? borderRadius;

  /// Internal padding
  final EdgeInsetsGeometry? padding;

  /// External margin
  final EdgeInsetsGeometry? margin;

  /// Whether button is enabled
  final bool? isEnabled;

  /// Validation function for form integration
  final String? Function()? validator;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height ?? 52.h,
      margin: margin ?? EdgeInsets.zero,
      child: ElevatedButton(
        onPressed: (isEnabled ?? true) ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? appTheme.pink_A400,
          padding: padding ??
              EdgeInsets.symmetric(
                horizontal: 30.h,
                vertical: 12.h,
              ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 28.h),
          ),
          elevation: 0,
        ),
        child: _buildButtonContent(),
      ),
    );
  }

  /// Builds the button content with optional images and text
  Widget _buildButtonContent() {
    List<Widget> children = [];

    // Add left image if provided
    if (leftImage != null) {
      children.add(
        CustomImageView(
          imagePath: leftImage!,
          height: 38.h,
          width: 38.h,
        ),
      );
      if (text != null) {
        children.add(SizedBox(width: 8.h));
      }
    }

    // Add text if provided
    if (text != null) {
      children.add(
        Expanded(
          child: Text(
            text!,
            style: TextStyleHelper.instance.textStyle10
                .copyWith(color: textColor ?? appTheme.whiteCustom),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    // Add right image if provided
    if (rightImage != null) {
      if (text != null || leftImage != null) {
        children.add(SizedBox(width: 8.h));
      }
      children.add(
        CustomImageView(
          imagePath: rightImage!,
          height: 30.h,
          width: 30.h,
        ),
      );
    }

    // Return appropriate layout based on content
    if (children.length == 1) {
      return children.first;
    } else {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: children,
      );
    }
  }
}
