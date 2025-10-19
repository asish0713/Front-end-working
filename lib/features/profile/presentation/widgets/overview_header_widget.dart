import 'package:flutter/material.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/profile/core/constants/profile_constants.dart';
import 'package:sona_mobile/features/auth/domain/entities/user_entity.dart';

class OverviewHeaderWidget extends StatelessWidget {
  final UserEntity profile;
  final VoidCallback? onQRCodeTap;

  const OverviewHeaderWidget({
    super.key,
    required this.profile,
    this.onQRCodeTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Profile Image
          Container(
            width: ProfileConstants.profileImageSize,
            height: ProfileConstants.profileImageSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.greyColor.withValues(alpha: 0.2),
              image: profile.picture != null
                  ? DecorationImage(
                      image: NetworkImage(profile.picture!),
                      fit: BoxFit.cover,
                    )
                  : null,
            ),
            child: profile.picture == null
                ? Icon(
                    Icons.person,
                    size: ProfileConstants.profileImageSize * 0.6,
                    color: AppColors.greyColor,
                  )
                : null,
          ),

          const SizedBox(width: 16),

          // Profile Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TypographyText.heading3(
                  profile.name,
                  color: AppColors.textPrimary,
                ),
                const SizedBox(height: 4),
                if (profile.preference?.roles.firstOrNull != null)
                  TypographyText.bodyMedium(
                    profile.preference!.roles.firstOrNull!,
                    color: AppColors.greenColor,
                  ),
              ],
            ),
          ),

          // QR Code
          if (onQRCodeTap != null)
            GestureDetector(
              onTap: onQRCodeTap,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.greyColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.qr_code,
                  size: 24,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
