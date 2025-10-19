import 'package:flutter/material.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/profile/core/constants/profile_constants.dart';
import 'package:sona_mobile/features/profile/domain/entities/overview_section_entity.dart';

class OverviewItemWidget extends StatelessWidget {
  final OverviewItemEntity item;

  const OverviewItemWidget({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: item.isEnabled ? item.onTap : null,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          height: ProfileConstants.itemHeight,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              // Icon
              if (item.icon != null || item.iconAsset != null)
                Container(
                  width: ProfileConstants.iconSize,
                  height: ProfileConstants.iconSize,
                  margin: const EdgeInsets.only(right: 12),
                  child: item.icon != null
                      ? Icon(
                          item.icon,
                          size: ProfileConstants.iconSize,
                          color: item.iconColor ?? AppColors.greyColor,
                        )
                      : item.iconAsset != null
                      ? Image.asset(
                          item.iconAsset!,
                          width: ProfileConstants.iconSize,
                          height: ProfileConstants.iconSize,
                          color: item.iconColor,
                        )
                      : null,
                ),

              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TypographyText.bodyMedium(
                      item.title,
                      color: item.isEnabled
                          ? AppColors.textPrimary
                          : AppColors.greyColor,
                      fontWeight: FontWeight.w500,
                    ),
                    if (item.subtitle != null) ...[
                      const SizedBox(height: 2),
                      TypographyText.bodySmall(
                        item.subtitle!,
                        color: AppColors.greyColor,
                      ),
                    ],
                  ],
                ),
              ),

              // Badge
              if (item.badgeCount != null && item.badgeCount! > 0)
                Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.greenColor,
                    borderRadius: BorderRadius.circular(
                      ProfileConstants.badgeSize / 2,
                    ),
                  ),
                  child: TypographyText.bodySmall(
                    item.badgeCount.toString(),
                    color: AppColors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),

              // Trailing
              if (item.trailing != null)
                item.trailing!
              else if (item.isEnabled && item.onTap != null)
                Icon(
                  Icons.chevron_right,
                  color: AppColors.greyColor,
                  size: 20,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
