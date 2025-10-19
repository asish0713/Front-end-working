import 'package:flutter/material.dart';
import 'package:sona_mobile/features/dashboard/core/constants/dashboard_constants.dart';
import 'package:sona_mobile/features/dashboard/presentation/widgets/category_tab_widget.dart';

class AnimatedCategoryTabsWidget extends StatelessWidget {
  const AnimatedCategoryTabsWidget({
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
    return Container(
      height: DashboardConstants.categoryTabHeight,
      margin: const EdgeInsets.only(left: 15, right: 15, top: 20),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final totalWidth = constraints.maxWidth;
          const selectedMargin = 5.0;
          const overlapOffset = 6.0;
          const unselectedTabWidth = 50.0;

          // Calculate remaining width for selected tab
          final unselectedCount = categories.length - 1;
          final totalUnselectedWidth = unselectedCount * unselectedTabWidth;
          const totalMarginsWidth = selectedMargin * 2;
          final overlapSavings =
              overlapOffset * (unselectedCount > 0 ? unselectedCount - 1 : 0);

          final selectedTabWidth = categories.length == 1
              ? totalWidth
              : totalWidth -
                    totalUnselectedWidth -
                    totalMarginsWidth +
                    overlapSavings;

          return Stack(
            children: [
              // First render unselected tabs (behind)
              ...categories
                  .asMap()
                  .entries
                  .where((entry) => entry.value != selectedCategory)
                  .map((entry) {
                    final index = entry.key;
                    final category = entry.value;
                    final selectedIndex = categories.indexOf(selectedCategory);

                    // Calculate position for unselected tabs
                    double leftPosition;
                    if (index < selectedIndex) {
                      leftPosition =
                          index * (unselectedTabWidth - overlapOffset);
                    } else {
                      leftPosition =
                          (selectedIndex *
                              (unselectedTabWidth - overlapOffset)) +
                          selectedTabWidth +
                          ((index - selectedIndex - 1) *
                              (unselectedTabWidth - overlapOffset));
                    }

                    return AnimatedPositioned(
                      duration: const Duration(milliseconds: 300),
                      left: leftPosition,
                      child: CategoryTabWidget(
                        category: category,
                        isSelected: false,
                        width: unselectedTabWidth,
                        onTap: () => onCategorySelected(category),
                      ),
                    );
                  }),

              // Then render selected tab (on top)
              Builder(
                builder: (context) {
                  final selectedIndex = categories.indexOf(selectedCategory);
                  final isFirst = selectedIndex == 0;
                  final isLast = selectedIndex == categories.length - 1;
                  const overlapPadding = 4;

                  // Add margin on both sides of selected tab
                  double leftPosition;
                  if (isFirst) {
                    // First tab - no left margin but still need right margin space
                    leftPosition = 0;
                  } else {
                    // Other tabs - add left margin to separate from previous tab
                    leftPosition =
                        (selectedIndex * (unselectedTabWidth - overlapOffset)) +
                        selectedMargin +
                        overlapPadding;
                  }

                  return AnimatedPositioned(
                    duration: const Duration(milliseconds: 300),
                    left: leftPosition,
                    child: CategoryTabWidget(
                      category: selectedCategory,
                      isSelected: true,
                      width: categories.length == 1
                          ? selectedTabWidth
                          : isFirst
                          ? selectedTabWidth - overlapPadding
                          : isLast
                          ? selectedTabWidth
                          : selectedTabWidth - overlapPadding * 2.5,
                      onTap: () {
                        // Already selected, no action needed
                      },
                    ),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
