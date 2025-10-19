import 'package:flutter/material.dart';
import 'package:sona_mobile/core/constants/colors.dart';

import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/persona_builder/core/constants/persona_builder_constants.dart';

/// Widget for selecting categories in persona builder
/// Displays available categories as selectable chips
/// Handles category selection and updates persona builder state
class CategorySelectionWidget extends StatelessWidget {
  final List<String> categories;
  final String? selectedCategory;
  final ValueChanged<String> onCategorySelected;
  final bool isLoading;

  const CategorySelectionWidget({
    super.key,
    required this.categories,
    this.selectedCategory,
    required this.onCategorySelected,
    this.isLoading = false,
  });

  /// Builds the category selection widget
  /// Returns a grid of selectable category chips
  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: categories.map((category) {
                final isSelected = selectedCategory == category;

                return Padding(
                  padding: const EdgeInsets.only(
                    bottom: PersonaBuilderConstants.verticalSpacing,
                  ),
                  child: _CategoryItem(
                    category: category,
                    isSelected: isSelected,
                    onTap: () => onCategorySelected(category),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}

class _CategoryItem extends StatelessWidget {
  final String category;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryItem({
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  /// Builds individual category item widget
  /// Returns a styled chip with selection state
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: PersonaBuilderConstants.animationDuration,
      curve: Curves.easeInOut,
      height: PersonaBuilderConstants.categoryItemHeight,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.greenColor : AppColors.white,
        borderRadius: const BorderRadius.all(Radius.circular(20)),
        border: Border.all(
          color: isSelected ? AppColors.greenColor : AppColors.borderColor,
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.all(
            Radius.circular(PersonaBuilderConstants.borderRadius),
          ),
          child: Center(
            child: TypographyText.bodyMedium(
              category,
              color: isSelected ? AppColors.white : AppColors.textPrimary,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}
