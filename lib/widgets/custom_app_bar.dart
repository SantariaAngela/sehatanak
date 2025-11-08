import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomAppBar - A reusable AppBar component that supports various configurations
 * including leading widgets, titles, and actions with consistent styling.
 * 
 * @param title - The main title text displayed in the AppBar
 * @param leadingImage - Optional image path for the leading widget (logo or back button)
 * @param onLeadingPressed - Callback function when leading widget is tapped
 * @param height - Custom height for the AppBar (defaults to standard height)
 * @param backgroundColor - Background color of the AppBar
 * @param padding - Custom padding around AppBar content
 * @param actions - Optional list of action widgets for the right side
 * @param centerTitle - Whether to center the title text
 * @param leadingWidth - Custom width for the leading widget
 */
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  CustomAppBar({
    Key? key,
    this.title,
    this.leadingImage,
    this.onLeadingPressed,
    this.height,
    this.backgroundColor,
    this.padding,
    this.actions,
    this.centerTitle,
    this.leadingWidth,
  }) : super(key: key);

  /// The main title text displayed in the AppBar
  final String? title;

  /// Optional image path for the leading widget (logo or back button)
  final String? leadingImage;

  /// Callback function when leading widget is tapped
  final VoidCallback? onLeadingPressed;

  /// Custom height for the AppBar
  final double? height;

  /// Background color of the AppBar
  final Color? backgroundColor;

  /// Custom padding around AppBar content
  final EdgeInsets? padding;

  /// Optional list of action widgets for the right side
  final List<Widget>? actions;

  /// Whether to center the title text
  final bool? centerTitle;

  /// Custom width for the leading widget
  final double? leadingWidth;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? EdgeInsets.symmetric(horizontal: 12.h),
      child: AppBar(
        backgroundColor: backgroundColor ?? appTheme.transparentCustom,
        elevation: 0,
        centerTitle: centerTitle ?? false,
        leadingWidth: leadingWidth ?? (leadingImage != null ? 84.h : null),
        leading: leadingImage != null
            ? GestureDetector(
                onTap: onLeadingPressed,
                child: Container(
                  padding: EdgeInsets.all(12.h),
                  child: CustomImageView(
                    imagePath: leadingImage!,
                    height: 24.h,
                    width: 24.h,
                    fit: BoxFit.contain,
                  ),
                ),
              )
            : null,
        title: title != null
            ? Text(
                title!,
                style: TextStyleHelper.instance.headline25SemiBoldPoppins
                    .copyWith(height: 1.52),
              )
            : null,
        actions: actions,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height ?? 54.h);
}
