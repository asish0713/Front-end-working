import 'package:flutter/material.dart';
import '../../constants/typography.dart';
import '../../constants/colors.dart';
import 'typography_text.dart';

/// Example widget demonstrating how to use the typography system
/// This shows various ways to implement typography in your app
class TypographyExample extends StatelessWidget {
  const TypographyExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Typography System', style: AppTypography.heading3),
        backgroundColor: AppColors.textPrimary,
        foregroundColor: AppColors.textInverse,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Method 1: Using TypographyText widget (Recommended)
            _buildSectionTitle('Method 1: Using TypographyText Widget'),
            const SizedBox(height: 16),
            
            TypographyText.heading1('Talk with Sona.'),
            const SizedBox(height: 8),
            
            TypographyText.heading2('What\'s your name?'),
            const SizedBox(height: 8),
            
            TypographyText.heading3('Which is Confident?'),
            const SizedBox(height: 8),
            
            TypographyText.subtitle('Our commitment to you'),
            const SizedBox(height: 8),
            
            TypographyText.bodyLarge(
              'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
            ),
            const SizedBox(height: 8),
            
            TypographyText.bodyMedium('Sona helps your voice adapt to different situations.'),
            const SizedBox(height: 8),
            
            TypographyText.bodySmall('Your messages are personal and private'),
            const SizedBox(height: 8),
            
            TypographyText.caption('By using this app, you agree to our Privacy Policy'),
            const SizedBox(height: 16),
            
            // Method 2: Using TextStyle directly
            _buildSectionTitle('Method 2: Using TextStyle Directly'),
            const SizedBox(height: 16),
            
            Text('Talk with Sona.', style: AppTypography.heading1),
            const SizedBox(height: 8),
            
            Text('What\'s your name?', style: AppTypography.heading2),
            const SizedBox(height: 8),
            
            Text('Which is Confident?', style: AppTypography.heading3),
            const SizedBox(height: 8),
            
            Text('Our commitment to you', style: AppTypography.subtitle),
            const SizedBox(height: 16),
            
            // Button examples
            _buildSectionTitle('Button Text Examples'),
            const SizedBox(height: 16),
            
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.buttonColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: TypographyText.buttonText(
                'Continue',
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 8),
            
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.textPrimary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: TypographyText.buttonText(
                'Yes',
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 16),
            
            // Link examples
            _buildSectionTitle('Link Text Examples'),
            const SizedBox(height: 16),
            
            TypographyText.linkText(
              'Privacy Policy',
              onTap: () {
                // Handle link tap
                print('Privacy Policy tapped');
              },
            ),
            const SizedBox(height: 8),
            
            TypographyText.linkText(
              'What is an Introvert or extrovert',
              onTap: () {
                // Handle link tap
                print('Introvert/Extrovert link tapped');
              },
            ),
            const SizedBox(height: 16),
            
            // Placeholder examples
            _buildSectionTitle('Placeholder Text Examples'),
            const SizedBox(height: 16),
            
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.textPlaceholder),
                borderRadius: BorderRadius.circular(8),
              ),
              child: TypographyText.placeholderText('First Name'),
            ),
            const SizedBox(height: 16),
            
            // Inverse text examples
            _buildSectionTitle('Inverse Text Examples (White on Dark)'),
            const SizedBox(height: 16),
            
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.textPrimary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TypographyText.heading1('Talk with Sona.', color: AppColors.textInverse),
                  const SizedBox(height: 8),
                  TypographyText.bodyMedium('White text on dark background', color: AppColors.textInverse),
                ],
              ),
            ),
            const SizedBox(height: 16),
            
            // Custom color examples
            _buildSectionTitle('Custom Color Examples'),
            const SizedBox(height: 16),
            
            TypographyText.heading2(
              'Custom Blue Heading',
              color: AppColors.textLink,
            ),
            const SizedBox(height: 8),
            
            TypographyText.bodyMedium(
              'Custom gray text',
              color: AppColors.textPlaceholder,
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.textLink.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: TypographyText.subtitle(
        title,
        color: AppColors.textLink,
      ),
    );
  }
}
