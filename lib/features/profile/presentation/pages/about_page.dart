import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/config/app_router.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/profile/domain/entities/legal_document_type.dart';

class AboutPage extends BasePage {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: AppColors.textPrimary,
          ),
          onPressed: () => context.pop(),
        ),
        title: TypographyText(
          L10n.of(context)!.about,
        ),
        centerTitle: true,
      ),
      body: const _AboutPageBody(),
    );
  }
}

class _AboutPageBody extends StatelessWidget {
  const _AboutPageBody();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Items Container
          Container(
            decoration: BoxDecoration(
              color: AppColors.profileSectionBackground,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: _buildAboutItems(context).asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                final isLast = index == _buildAboutItems(context).length - 1;

                return Column(
                  children: [
                    _buildProfileItem(
                      context: context,
                      title: item['title'] as String,
                      onTap: item['onTap'] as VoidCallback,
                    ),
                    if (!isLast)
                      const Divider(
                        height: 0.75,
                        thickness: 0,
                        color: AppColors.borderColor,
                        indent: 16,
                        endIndent: 16,
                      ),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _buildAboutItems(BuildContext context) {
    return [
      {
        'title': L10n.of(context)!.privacyPolicy,
        'onTap': () => _navigateToLegalDocument(
          context,
          LegalDocumentType.privacyPolicy,
        ),
      },
      {
        'title': L10n.of(context)!.termsOfUse,
        'onTap': () => _navigateToLegalDocument(
          context,
          LegalDocumentType.termsOfUse,
        ),
      },
      {
        'title': L10n.of(context)!.licenses,
        'onTap': () => _navigateToLegalDocument(
          context,
          LegalDocumentType.licenses,
        ),
      },
    ];
  }

  Widget _buildProfileItem({
    required BuildContext context,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: TypographyText.profileItemText(title),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.textGreyColor,
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToLegalDocument(
    BuildContext context,
    LegalDocumentType type,
  ) {
    context.push(
      '${AppRoutes.legalDocument}?type=${type.endpoint}',
    );
  }
}
