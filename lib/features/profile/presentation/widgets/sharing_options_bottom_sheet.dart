import 'package:flutter/material.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/features/profile/domain/entities/contact_entity.dart';

class SharingOptionsBottomSheet extends StatelessWidget {
  final ContactEntity contact;
  final Function(String) onOptionSelected;

  const SharingOptionsBottomSheet({
    super.key,
    required this.contact,
    required this.onOptionSelected,
  });

  @override
  Widget build(BuildContext context) {
    final availableOptions = _getAvailableOptions();

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(top: 12),
            decoration: BoxDecoration(
              color: AppColors.textGreyColor.withOpacity(0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          const SizedBox(height: 20),

          // Title
          Text(
            'Share invite with ${contact.name}',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 8),

          // Subtitle
          Text(
            'Choose how you want to send the invite',
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textGreyColor,
            ),
          ),

          const SizedBox(height: 24),

          // Options
          ...availableOptions.map(
            (option) => _buildOption(
              context,
              option,
            ),
          ),

          const SizedBox(height: 16),

          // Cancel button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => Navigator.of(context).pop(),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: const BorderSide(color: AppColors.borderColor),
                  ),
                ),
                child: Text(
                  L10n.of(context)!.cancel,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textGreyColor,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }

  List<SharingOption> _getAvailableOptions() {
    final options = <SharingOption>[];

    if (contact.phoneNumber?.isNotEmpty == true) {
      options.addAll([
        SharingOption(
          id: 'sms',
          title: 'SMS',
          subtitle: contact.phoneNumber!,
          icon: Icons.sms,
          color: AppColors.greenColor,
        ),
        SharingOption(
          id: 'whatsapp',
          title: 'WhatsApp',
          subtitle: contact.phoneNumber!,
          icon: Icons.chat,
          color: const Color(0xFF25D366),
        ),
      ]);
    }

    if (contact.email?.isNotEmpty == true) {
      options.add(
        SharingOption(
          id: 'email',
          title: 'Email',
          subtitle: contact.email!,
          icon: Icons.email,
          color: const Color(0xFF4285F4),
        ),
      );
    }

    return options;
  }

  Widget _buildOption(BuildContext context, SharingOption option) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: InkWell(
        onTap: () {
          Navigator.of(context).pop();
          onOptionSelected(option.id);
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.borderColor),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              // Icon
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: option.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  option.icon,
                  color: option.color,
                  size: 24,
                ),
              ),

              const SizedBox(width: 16),

              // Text content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      option.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      option.subtitle,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.textGreyColor,
                      ),
                    ),
                  ],
                ),
              ),

              // Arrow
              const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: AppColors.textGreyColor,
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Future<void> show({
    required BuildContext context,
    required ContactEntity contact,
    required Function(String) onOptionSelected,
  }) async {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return SharingOptionsBottomSheet(
          contact: contact,
          onOptionSelected: onOptionSelected,
        );
      },
    );
  }
}

class SharingOption {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  const SharingOption({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });
}
