import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/** CustomImageRow - A flexible row component that displays three images with customizable sizing and styling. Features a small-large-small pattern with configurable spacing and border radius. */
class CustomImageRow extends StatelessWidget {
  const CustomImageRow({
    Key? key,
    this.leftImagePath,
    this.centerImagePath,
    this.rightImagePath,
    this.imageHeight,
    this.borderRadius,
    this.gap,
    this.leftImageWidth,
    this.centerImageWidth,
    this.rightImageWidth,
    this.imageFit,
    this.onLeftImageTap,
    this.onCenterImageTap,
    this.onRightImageTap,
  }) : super(key: key);

  /// Path for the left image
  final String? leftImagePath;

  /// Path for the center image
  final String? centerImagePath;

  /// Path for the right image
  final String? rightImagePath;

  /// Height for all images
  final double? imageHeight;

  /// Border radius for all images
  final double? borderRadius;

  /// Gap between images
  final double? gap;

  /// Width for left image
  final double? leftImageWidth;

  /// Width for center image
  final double? centerImageWidth;

  /// Width for right image
  final double? rightImageWidth;

  /// Image fit property
  final BoxFit? imageFit;

  /// Callback for left image tap
  final VoidCallback? onLeftImageTap;

  /// Callback for center image tap
  final VoidCallback? onCenterImageTap;

  /// Callback for right image tap
  final VoidCallback? onRightImageTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildImageItem(
          imagePath: leftImagePath ?? ImageConstant.imgItem1,
          width: leftImageWidth ?? 56.h,
          onTap: onLeftImageTap,
        ),
        SizedBox(width: gap ?? 8.h),
        _buildImageItem(
          imagePath: centerImagePath ?? ImageConstant.imgItem1,
          width: centerImageWidth ?? 254.h,
          onTap: onCenterImageTap,
        ),
        SizedBox(width: gap ?? 8.h),
        _buildImageItem(
          imagePath: rightImagePath ?? ImageConstant.imgItem1,
          width: rightImageWidth ?? 56.h,
          onTap: onRightImageTap,
        ),
      ],
    );
  }

  Widget _buildImageItem({
    required String imagePath,
    required double width,
    VoidCallback? onTap,
  }) {
    return CustomImageView(
      imagePath: imagePath,
      height: imageHeight ?? 122.h,
      width: width,
      radius: BorderRadius.circular(borderRadius ?? 28.h),
      fit: imageFit ?? BoxFit.cover,
      onTap: onTap,
    );
  }
}
