import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/presentation/widgets/toggle_switch_widget.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/dashboard/core/constants/dashboard_constants.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/dashboard_item_entity.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/tone_entity.dart';
import 'package:sona_mobile/features/dashboard/presentation/bloc/dashboard_bloc.dart';

class DashboardItemWidget extends StatelessWidget {
  const DashboardItemWidget({
    required this.item,
    super.key,
    this.isLoading = false,
  });
  final DashboardItemEntity item;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            children: [
              Expanded(
                child: Stack(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TypographyText.bodyMedium(
                          item.title,
                          color: AppColors.textPrimary,
                        ),
                        const SizedBox(height: 4),
                        TypographyText.bodySmall(
                          item.subtitle,
                          color: AppColors.greyColor,
                        ),
                      ],
                    ),
                    // Overlay for disabled items
                    if (!item.isEnabled)
                      Positioned.fill(
                        child: Container(
                          color: AppColors.white.withValues(
                            alpha: DashboardConstants.disabledOverlayOpacity,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 12),

              _buildToggleSwitch(context),
            ],
          ),
        ),
        // Divider
        const Divider(
          height: 0.75,
          thickness: 0.75,
          indent: 20,
          endIndent: 20,
          color: AppColors.borderColor,
        ),
      ],
    );
  }

  Widget _buildToggleSwitch(BuildContext context) {
    return ToggleSwitchWidget(
      isEnabled: item.isEnabled,
      isLoading: isLoading,
      onToggle: () => _toggleItemStatus(item, context),
    );
  }

  void _toggleItemStatus(DashboardItemEntity item, BuildContext context) {
    final newState = !item.isEnabled;
    final isTone = item is ToneEntity;

    // Dispatch toggle event - debouncing is handled in the bloc
    context.read<DashboardBloc>().add(
      ToggleItemEvent(
        itemId: item.id,
        isEnabled: newState,
        isTone: isTone,
      ),
    );
  }
}
