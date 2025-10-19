import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sona_mobile/core/constants/typography.dart';
import 'package:sona_mobile/core/constants/colors.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  
  group('Typography System Tests', () {
    test('should have correct font sizes', () {
      // Test that all styles have the correct font sizes
      expect(AppTypography.heading1.fontSize, 36.0);
      expect(AppTypography.heading2.fontSize, 28.0);
      expect(AppTypography.heading3.fontSize, 22.0);
      expect(AppTypography.subtitle.fontSize, 18.0);
      expect(AppTypography.bodyLarge.fontSize, 20.0);
      expect(AppTypography.bodyMedium.fontSize, 16.0);
      expect(AppTypography.bodySmall.fontSize, 14.0);
      expect(AppTypography.caption.fontSize, 12.0);
      expect(AppTypography.buttonText.fontSize, 16.0);
      expect(AppTypography.linkText.fontSize, 14.0);
      expect(AppTypography.placeholderText.fontSize, 16.0);
    });

    test('should have correct font weights', () {
      expect(AppTypography.heading1.fontWeight, FontWeight.w700); // Bold
      expect(AppTypography.heading2.fontWeight, FontWeight.w600); // Semi-Bold
      expect(AppTypography.heading3.fontWeight, FontWeight.w500); // Medium
      expect(AppTypography.subtitle.fontWeight, FontWeight.w500); // Medium
      expect(AppTypography.bodyLarge.fontWeight, FontWeight.w400); // Regular
      expect(AppTypography.bodyMedium.fontWeight, FontWeight.w400); // Regular
      expect(AppTypography.bodySmall.fontWeight, FontWeight.w400); // Regular
      expect(AppTypography.caption.fontWeight, FontWeight.w400); // Regular
      expect(AppTypography.buttonText.fontWeight, FontWeight.w600); // Semi-Bold
      expect(AppTypography.linkText.fontWeight, FontWeight.w400); // Regular
      expect(AppTypography.placeholderText.fontWeight, FontWeight.w400); // Regular
    });

    test('should have correct default colors', () {
      expect(AppTypography.heading1.color, AppColors.textPrimary);
      expect(AppTypography.heading2.color, AppColors.textPrimary);
      expect(AppTypography.heading3.color, AppColors.textPrimary);
      expect(AppTypography.subtitle.color, AppColors.textPrimary);
      expect(AppTypography.bodyLarge.color, AppColors.textPrimary);
      expect(AppTypography.bodyMedium.color, AppColors.textPrimary);
      expect(AppTypography.bodySmall.color, AppColors.textPrimary);
      expect(AppTypography.caption.color, AppColors.textPrimary);
      expect(AppTypography.buttonText.color, AppColors.textInverse);
      expect(AppTypography.linkText.color, AppColors.textLink);
      expect(AppTypography.placeholderText.color, AppColors.textPlaceholder);
    });

    test('should have correct line heights', () {
      expect(AppTypography.heading1.height, 1.2);
      expect(AppTypography.heading2.height, 1.25);
      expect(AppTypography.heading3.height, 1.27);
      expect(AppTypography.subtitle.height, 1.18);
      expect(AppTypography.bodyLarge.height, 1.4);
      expect(AppTypography.bodyMedium.height, 1.5);
      expect(AppTypography.bodySmall.height, 1.43);
      expect(AppTypography.caption.height, 1.33);
      expect(AppTypography.buttonText.height, 1.25);
      expect(AppTypography.linkText.height, 1.43);
      expect(AppTypography.placeholderText.height, 1.5);
    });

    test('should have correct letter spacing', () {
      expect(AppTypography.heading1.letterSpacing, 0.0);
      expect(AppTypography.heading2.letterSpacing, 0.0);
      expect(AppTypography.heading3.letterSpacing, 0.0);
      expect(AppTypography.subtitle.letterSpacing, 0.0);
      expect(AppTypography.bodyLarge.letterSpacing, 0.0);
      expect(AppTypography.bodyMedium.letterSpacing, 0.0);
      expect(AppTypography.bodySmall.letterSpacing, 0.0);
      expect(AppTypography.caption.letterSpacing, 0.0);
      expect(AppTypography.buttonText.letterSpacing, 0.0);
      expect(AppTypography.linkText.letterSpacing, 0.0);
      expect(AppTypography.placeholderText.letterSpacing, 0.0);
    });

    test('should have correct text decoration for link text', () {
      expect(AppTypography.linkText.decoration, TextDecoration.underline);
    });

    test('should have correct inverse text colors', () {
      expect(AppTypography.heading1Inverse.color, AppColors.textInverse);
      expect(AppTypography.heading2Inverse.color, AppColors.textInverse);
      expect(AppTypography.bodyMediumInverse.color, AppColors.textInverse);
      expect(AppTypography.buttonTextPrimary.color, AppColors.textPrimary);
    });

    test('should have consistent typography structure', () {
      // Test that all typography styles are properly defined
      expect(AppTypography.heading1, isA<TextStyle>());
      expect(AppTypography.heading2, isA<TextStyle>());
      expect(AppTypography.heading3, isA<TextStyle>());
      expect(AppTypography.subtitle, isA<TextStyle>());
      expect(AppTypography.bodyLarge, isA<TextStyle>());
      expect(AppTypography.bodyMedium, isA<TextStyle>());
      expect(AppTypography.bodySmall, isA<TextStyle>());
      expect(AppTypography.caption, isA<TextStyle>());
      expect(AppTypography.buttonText, isA<TextStyle>());
      expect(AppTypography.linkText, isA<TextStyle>());
      expect(AppTypography.placeholderText, isA<TextStyle>());
    });
  });
}
