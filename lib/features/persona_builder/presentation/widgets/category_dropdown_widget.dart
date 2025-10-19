import 'package:flutter/material.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';

class CategoryDropdownWidget extends BasePage {
  const CategoryDropdownWidget({
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
    super.key,
  });

  final List<String> categories;
  final String selectedCategory;
  final Function(String) onCategorySelected;

  @override
  Widget build(BuildContext context) {
    return _CategoryDropdownWidget(
      categories: categories,
      selectedCategory: selectedCategory,
      onCategorySelected: onCategorySelected,
    );
  }
}

class _CategoryDropdownWidget extends StatefulWidget {
  const _CategoryDropdownWidget({
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  final List<String> categories;
  final String selectedCategory;
  final Function(String) onCategorySelected;

  @override
  State<_CategoryDropdownWidget> createState() =>
      _CategoryDropdownWidgetState();
}

class _CategoryDropdownWidgetState extends State<_CategoryDropdownWidget>
    with SingleTickerProviderStateMixin {
  bool _isExpanded = false;
  late AnimationController _animationController;
  late Animation<double> _expandAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _expandAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleDropdown() {
    setState(() {
      _isExpanded = !_isExpanded;
    });

    if (_isExpanded) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }
  }

  void _selectCategory(String category) {
    widget.onCategorySelected(category);
    _toggleDropdown();
  }

  String _getCategoryDisplayName(String category) {
    // Capitalize first letter for display
    if (category.isEmpty) return category;
    return category[0].toUpperCase() + category.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          // Dropdown header
          GestureDetector(
            onTap: _toggleDropdown,
            child: Container(
              width: double.infinity,
              height: 50,
              decoration: BoxDecoration(
                color: AppColors.textPrimary,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Stack(
                  children: [
                    // Centered text
                    Center(
                      child: TypographyText.bodyMedium(
                        _getCategoryDisplayName(widget.selectedCategory),
                        color: AppColors.white,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    // Right-aligned icon
                    Positioned(
                      right: 0,
                      top: 0,
                      bottom: 0,
                      child: AnimatedBuilder(
                        animation: _animationController,
                        builder: (context, child) {
                          return Icon(
                            _isExpanded
                                ? Icons.keyboard_arrow_up
                                : Icons.keyboard_arrow_down,
                            color: AppColors.white,
                            size: 24,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Dropdown items
          SizeTransition(
            sizeFactor: _expandAnimation,
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: 14),
              child: Column(
                children: widget.categories
                    .where((category) => category != widget.selectedCategory)
                    .map(_buildDropdownItem)
                    .toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownItem(String category) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: GestureDetector(
        onTap: () => _selectCategory(category),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: AppColors.dropdownColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: TypographyText.bodyMedium(
              _getCategoryDisplayName(category),
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
