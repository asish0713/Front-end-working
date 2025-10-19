import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sona_mobile/core/constants/constants.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/dashboard/core/constants/dashboard_constants.dart';

/// Widget for displaying category tabs in the dashboard
/// Allows users to switch between different categories (All, Work, Personal, etc.)
/// Handles tab selection and visual feedback
class CategoryTabWidget extends StatelessWidget {
  final String category;
  final bool isSelected;
  final VoidCallback onTap;
  final double? width;

  const CategoryTabWidget({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onTap,
    this.width,
  });

  /// Builds the category tab widget with selection state
  /// Returns a styled container with tap handling
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: AnimatedContainer(
        duration: DashboardConstants.animationDuration,
        curve: Curves.easeInOut,
        width: width,
        height: DashboardConstants.categoryTabHeight,

        clipBehavior: Clip.antiAlias,
        decoration: ShapeDecoration(
          color: isSelected
              ? Colors.black
              : AppColors.dashboardToggleBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(
                isSelected ? 17 : DashboardConstants.categoryTabBorderRadius,
              ),
            ),
            side: isSelected
                ? BorderSide.none
                : const BorderSide(width: 2, color: AppColors.white),
          ),
        ),
        child: Center(
          child: isSelected
              ? Text(
                  category,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                )
              : category == DashboardCategory.all.value
              ? TypographyText.bodyMedium(
                  DashboardCategory.all.value,
                  color: AppColors.textColor.withValues(alpha: 0.35),
                )
              : SvgPicture.asset(
                  _getCategoryIcon(category),
                  width: DashboardConstants.categoryIconSize,
                  height: DashboardConstants.categoryIconSize,
                ),
        ),
      ),
    );
  }

  String _getCategoryIcon(String category) {
    final dashboardCategory = DashboardCategory.values.firstWhere(
      (e) => e.name == category.toLowerCase(),
      orElse: () => DashboardCategory.other,
    );

    return dashboardCategory.icon;
  }
}
