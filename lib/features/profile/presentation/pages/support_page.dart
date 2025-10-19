import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/typography.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/support_bloc.dart';
import 'package:sona_mobile/features/profile/presentation/pages/faq_page.dart';
import 'package:sona_mobile/features/profile/presentation/pages/getting_started_page.dart';

class SupportPage extends BasePage {
  const SupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BaseInjection.get<SupportBloc>(),
      child: const _SupportPageContent(),
    );
  }
}

class _SupportPageContent extends StatelessWidget {
  const _SupportPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = L10n.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: TypographyText(
          l10n.support,
        ),
        centerTitle: true,
      ),
      body: const _SupportPageBody(),
    );
  }
}

class _SupportPageBody extends StatelessWidget {
  const _SupportPageBody();

  @override
  Widget build(BuildContext context) {
    final l10n = L10n.of(context)!;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Top FAQ Section
          _SupportSectionCard(
            title: l10n.topFaq,
            description: l10n.topFaqDescription,
            onTap: () => _navigateToFaqs(context),
          ),

          const SizedBox(height: 16),

          // Getting Started Section
          _SupportSectionCard(
            title: l10n.gettingStarted,
            description: l10n.gettingStartedDescription,
            onTap: () => _navigateToGettingStarted(context),
          ),
        ],
      ),
    );
  }

  void _navigateToFaqs(BuildContext context) {
    // Navigate to FAQ page with SupportBloc provider
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => BlocProvider(
          create: (context) => BaseInjection.get<SupportBloc>(),
          child: const FaqPage(),
        ),
      ),
    );
  }

  void _navigateToGettingStarted(BuildContext context) {
    // Navigate to Getting Started
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const GettingStartedPage(),
      ),
    );
  }
}

class _SupportSectionCard extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback onTap;

  const _SupportSectionCard({
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: AppTypography.buttonTextPrimary, //
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TypographyText.bodySmall(
              description,
              color: AppColors.textGreyColor,
            ),
          ],
        ),
      ),
    );
  }
}
