import 'package:flutter/material.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/auth/domain/entities/user_entity.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';

class OverviewSubscriptionWidget extends StatelessWidget {
  const OverviewSubscriptionWidget({
    super.key,
    required this.profile,
    this.onTap,
  });
  final UserEntity profile;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.greyColor.withValues(alpha: 0.2),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TypographyText.bodyMedium(
                        L10n.of(context)!.subscription,
                        color: AppColors.greyColor,
                      ),
                      const SizedBox(height: 4),
                      TypographyText.bodyLarge(
                        profile.subscription?.status == 'trialing'
                            ? L10n.of(context)!.proTrial
                            : profile.subscription?.plan ?? 'Free',
                        color: profile.subscription?.status == 'trialing'
                            ? AppColors.greenColor
                            : AppColors.textPrimary,
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: AppColors.greyColor,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
