import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/**
 * CustomBottomBar - A reusable bottom navigation bar component
 * 
 * Features:
 * - Supports multiple navigation items with icons and labels
 * - Active/inactive state management with color changes
 * - Shadow effect and white background styling
 * - Responsive design with SizeUtils
 * - Customizable tap handling for navigation
 * 
 * @param bottomBarItemList - List of navigation items to display
 * @param selectedIndex - Currently selected tab index (default: 0)
 * @param onChanged - Callback function when tab is tapped, returns selected index
 */
class CustomBottomBar extends StatelessWidget {
  CustomBottomBar({
    Key? key,
    required this.bottomBarItemList,
    required this.onChanged,
    this.selectedIndex = 0,
  }) : super(key: key);

  /// List of bottom bar items with their properties
  final List<CustomBottomBarItem> bottomBarItemList;

  /// Current selected index of the bottom bar
  final int selectedIndex;

  /// Callback function triggered when a bottom bar item is tapped
  final Function(int) onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 38.h,
        vertical: 8.h,
      ),
      decoration: BoxDecoration(
        color: appTheme.white_A700,
        boxShadow: [
          BoxShadow(
            color: appTheme.black_900_21,
            offset: Offset(0, -3),
            blurRadius: 4.h,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(bottomBarItemList.length, (index) {
          final isSelected = selectedIndex == index;
          final item = bottomBarItemList[index];

          return Expanded(
            child: InkWell(
              onTap: () => onChanged(index),
              child: _buildBottomBarItem(item, isSelected),
            ),
          );
        }),
      ),
    );
  }

  /// Builds individual bottom bar item widget
  Widget _buildBottomBarItem(CustomBottomBarItem item, bool isSelected) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomImageView(
          imagePath: item.icon ?? '',
          height: 36.h,
          width: 36.h,
        ),
        SizedBox(height: 4.h),
        Text(
          item.title ?? '',
          style: TextStyleHelper.instance.body12MediumPoppins.copyWith(
              color: isSelected ? Color(0xFFF9B9D3) : appTheme.color99221F),
        ),
      ],
    );
  }
}

/// Data model for custom bottom bar items
class CustomBottomBarItem {
  CustomBottomBarItem({
    this.icon,
    this.title,
    this.routeName,
  });

  /// Path to the icon asset
  final String? icon;

  /// Title text displayed below the icon
  final String? title;

  /// Route name for navigation purposes
  final String? routeName;
}
