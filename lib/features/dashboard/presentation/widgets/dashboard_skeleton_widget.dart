import 'package:flutter/material.dart';
import 'package:sona_mobile/core/constants/colors.dart';

class DashboardSkeletonWidget extends StatefulWidget {
  const DashboardSkeletonWidget({super.key});

  @override
  State<DashboardSkeletonWidget> createState() =>
      _DashboardSkeletonWidgetState();
}

class _DashboardSkeletonWidgetState extends State<DashboardSkeletonWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;
  late final screenWidth = MediaQuery.of(context).size.width;
  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(8, (index) => _buildSkeletonItem(index)),
    );
  }

  Widget _buildSkeletonItem(int index) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        // Staggered delay for each skeleton item
        final delay = index * 100; // 100ms delay between items
        final progress =
            (_animation.value * 1000 - delay).clamp(0.0, 1000.0) / 1000.0;
        final opacity = progress.clamp(0.0, 1.0);

        return Transform.translate(
          offset: Offset(20 * (1 - progress), 0),
          child: Opacity(
            opacity: opacity,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Title skeleton
                            Container(
                              height: 20,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: AppColors.borderColor.withValues(
                                  alpha: _animation.value,
                                ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            const SizedBox(height: 8),
                            // Subtitle skeleton
                            Container(
                              height: 16,
                              width: screenWidth * 0.6,
                              decoration: BoxDecoration(
                                color: AppColors.borderColor.withValues(
                                  alpha: _animation.value * 0.7,
                                ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Toggle skeleton
                      Container(
                        width: 44,
                        height: 24,
                        decoration: BoxDecoration(
                          color: AppColors.borderColor.withValues(
                            alpha: _animation.value * 0.5,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ],
                  ),
                ),
                // Divider
                Divider(
                  height: 0.75,
                  thickness: 0.75,
                  indent: 20,
                  endIndent: 20,
                  color: AppColors.borderColor,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
