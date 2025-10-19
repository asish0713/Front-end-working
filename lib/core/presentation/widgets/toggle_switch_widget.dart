import 'package:flutter/material.dart';
import 'package:sona_mobile/core/constants/colors.dart';

class ToggleSwitchWidget extends StatelessWidget {
  final bool isEnabled;
  final bool isLoading;
  final VoidCallback? onToggle;
  final double? width;
  final double? height;

  const ToggleSwitchWidget({
    super.key,
    required this.isEnabled,
    this.isLoading = false,
    this.onToggle,
    this.width = 53,
    this.height = 32,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onToggle,
      child: AnimatedScale(
        scale: isLoading ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeInOut,
        child: Container(
          width: width,
          height: height,
          decoration: const BoxDecoration(
            color: AppColors.dashboardToggleBackground,
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
          child: Stack(
            children: [
              // Background track
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.dashboardToggleBackground,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              // Toggle thumb
              AnimatedPositioned(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                left: isEnabled ? (width! - 28) : 4,
                top: 4,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: isEnabled ? AppColors.greenColor : AppColors.white,
                    shape: BoxShape.circle,
                  ),
                  child: isLoading
                      ? Center(
                          child: SizedBox(
                            width: 12,
                            height: 12,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                isEnabled
                                    ? AppColors.white
                                    : AppColors.greenColor,
                              ),
                            ),
                          ),
                        )
                      : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
