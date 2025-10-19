import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sona_mobile/core/constants/colors.dart';

/// Global Typography System for Sona App
///
/// This class defines all text styles used throughout the application
/// to ensure design consistency and ease of implementation.
class AppTypography {
  AppTypography._();

  // Google Fonts instance for Inter
  static TextStyle _getInterFont({
    double? fontSize,
    FontWeight? fontWeight,
    double? height,
    Color? color,
    double? letterSpacing,
    TextDecoration? decoration,
  }) {
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height,
      color: color,
      letterSpacing: letterSpacing,
      decoration: decoration,
    );
  }

  // Font Weights
  static const FontWeight _regular = FontWeight.w400;
  static const FontWeight _medium = FontWeight.w500;
  static const FontWeight _semiBold = FontWeight.w600;

  // Letter Spacing
  static const double _letterSpacing = 0; // Normal/default letter spacing

  /// Heading 1 - Main title on introductory screens
  /// Example: "Talk with Sona."
  static TextStyle get heading1 => _getInterFont(
    fontSize: 32.0.sp,
    fontWeight: _regular,
    height: 1.18,
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  /// Heading 2 - Primary questions or prompts on onboarding screens
  /// Example: "What's your name?", "Are you an introvert or an extrovert?"
  static TextStyle get heading2 => _getInterFont(
    fontSize: 18.0.sp,
    fontWeight: _medium,
    height: 1.18,
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  /// Heading 3 - Screen titles, secondary questions
  /// Example: "Sona" in top header, "Which is Confident?", "Would you say this"
  static TextStyle get heading3 => _getInterFont(
    fontSize: 16.0.sp,
    fontWeight: _regular,
    height: 1.18,
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  /// Subtitle / Subheading - Key introductory phrases or section titles
  /// Example: "Our commitment to you"
  static TextStyle get subtitle => _getInterFont(
    fontSize: 18.0.sp,
    fontWeight: _medium,
    height: 1.18, // 21.24 / 18.0 = 1.18
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  /// Subtitle Small
  /// Example: "Instagram DMs/Salesforce Inbox"
  static TextStyle get subtitleSmall => _getInterFont(
    fontSize: 11.0.sp,
    fontWeight: _regular,
    height: 1.32,
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  static TextStyle get bodyLargeX => _getInterFont(
    fontSize: 25.0.sp,
    fontWeight: _regular,
    height: 1.18, // Generous line height for readability
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  /// Body Large - Longer paragraphs of content
  /// Example: Lorem Ipsum text blocks in "Which is Confident?" and "Would you say this" screens
  static TextStyle get bodyLarge => _getInterFont(
    fontSize: 20.0.sp,
    fontWeight: _regular,
    height: 1.4, // Generous line height for readability
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  /// Body Medium - General descriptive text, list items, interactive button labels
  /// Example: "Sona helps your voice adapt...", checklist items, button texts
  static TextStyle get bodyMedium => _getInterFont(
    fontSize: 15.0.sp,
    fontWeight: _regular,
    height: 1.5,
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  /// Body Small - Secondary descriptive text, sub-descriptions
  /// Example: "Your messages are personal and private"
  static TextStyle get bodySmall => _getInterFont(
    fontSize: 13.0.sp,
    fontWeight: _regular,
    height: 1.5,
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  /// Body Small - Secondary descriptive text, sub-descriptions
  /// Example: "Matter of Fact"
  static TextStyle get bodySmallMedium => _getInterFont(
    fontSize: 13.0.sp,
    fontWeight: _medium,
    height: 1.18,
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  /// Caption / Label - Input field hints, legal disclaimers, small explanatory notes
  /// Example: "First Name" placeholder, "By using this app, you agree to our Privacy Policy"
  static TextStyle get caption => _getInterFont(
    fontSize: 10.0.sp,
    fontWeight: _regular,
    height: 1.6,
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  /// Example: "Tap and hold" in Sona Keyboard setup screen
  static TextStyle get section => _getInterFont(
    fontSize: 14.0.sp,
    fontWeight: _regular,
    height: 1.7,
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  /// Button Text - Interactive button labels
  /// Example: "Continue", "Yes", "No", "Introvert"
  static TextStyle get buttonText => _getInterFont(
    fontSize: 15.0.sp,
    fontWeight: _medium,
    height: 1,
    letterSpacing: _letterSpacing,
    color: AppColors.textInverse, // White text on buttons
  );

  /// Link Text - Clickable links
  /// Example: "Privacy Policy", "What is an Introvert or extrovert"
  static TextStyle get linkText => _getInterFont(
    fontSize: 10.0.sp,
    fontWeight: _semiBold,
    height: 1.6,
    letterSpacing: _letterSpacing,
    color: AppColors.textLink,
    decoration: TextDecoration.underline,
  );

  /// Link Text - Clickable links
  /// Example: "Skip"
  static TextStyle get linkTextMedium => _getInterFont(
    fontSize: 15.0.sp,
    fontWeight: _medium,
    height: 1,
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
    decoration: TextDecoration.underline,
  );

  /// Link Text - Clickable links
  /// Example: "confident?", "clear?" ...
  static TextStyle get linkTextRegular => _getInterFont(
    fontSize: 16.0.sp,
    fontWeight: _regular,
    height: 1.32,
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
    decoration: TextDecoration.underline,
  );

  /// Placeholder Text - Input field placeholders
  /// Example: "First Name" placeholder
  static TextStyle get placeholderText => _getInterFont(
    fontSize: 16.0.sp,
    fontWeight: _regular,
    height: 1.5,
    letterSpacing: _letterSpacing,
    color: AppColors.textPlaceholder,
  );

  // Convenience methods for different text colors
  static TextStyle get heading1Inverse => _getInterFont(
    fontSize: 32.0.sp,
    fontWeight: _regular,
    height: 1.18,
    letterSpacing: _letterSpacing,
    color: AppColors.textInverse,
  );

  static TextStyle get heading2Inverse => _getInterFont(
    fontSize: 28.0.sp,
    fontWeight: _semiBold,
    height: 1.25,
    letterSpacing: _letterSpacing,
    color: AppColors.textInverse,
  );

  static TextStyle get heading3Inverse => _getInterFont(
    fontSize: 16.0.sp,
    fontWeight: _regular,
    height: 1.18,
    letterSpacing: _letterSpacing,
    color: AppColors.textInverse,
  );

  static TextStyle get bodyMediumInverse => _getInterFont(
    fontSize: 15.0.sp,
    fontWeight: _regular,
    height: 1.5,
    letterSpacing: _letterSpacing,
    color: AppColors.textInverse,
  );

  static TextStyle get buttonTextPrimary => _getInterFont(
    fontSize: 16.0.sp,
    fontWeight: _semiBold,
    height: 1.25,
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  // Profile-specific styles

  /// Profile Page Title - "Settings" title
  /// Example: "Settings" at top of profile page
  static TextStyle get profileTitle => _getInterFont(
    fontSize: 16.0.sp,
    fontWeight: _medium,
    height: 1.25,
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  /// Profile Section Title - Section headers like "ACCOUNT & SUBSCRIPTION"
  /// Example: "PERSONAS", "SONA VOICE", "KEYBOARD"
  static TextStyle get profileSectionTitle => _getInterFont(
    fontSize: 10.0.sp,
    fontWeight: _semiBold,
    height: 1.2,
    letterSpacing: 0.5,
    color: AppColors.profileSectionTitle,
  );

  /// Profile Item Text - Individual item titles in sections
  /// Example: "Personality Traits", "Voice Avatar", "Keyboard Settings"
  static TextStyle get profileItemText => _getInterFont(
    fontSize: 14.0.sp,
    fontWeight: _regular,
    height: 1.25,
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  /// Profile User Name - User's display name
  /// Example: "Truong Thanh" in account section
  static TextStyle get profileUserName => _getInterFont(
    fontSize: 16.0.sp,
    fontWeight: _medium,
    height: 1.25,
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  /// Profile User Email - User's email address
  /// Example: "truongthanh.it95@gmail.com" in account section
  static TextStyle get profileUserEmail => _getInterFont(
    fontSize: 14.0.sp,
    fontWeight: _regular,
    height: 1.25,
    letterSpacing: _letterSpacing,
    color: AppColors.textPlaceholder,
  );

  /// Profile Subscription Label - "Subscription" label
  /// Example: "Subscription" in account section
  static TextStyle get profileSubscriptionLabel => _getInterFont(
    fontSize: 16.0.sp,
    fontWeight: _medium,
    height: 1.25,
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  /// Profile Subscription Value - Subscription status value
  /// Example: "Trialing", "Active", "Premium"
  static TextStyle get profileSubscriptionValue => _getInterFont(
    fontSize: 14.0.sp,
    fontWeight: _semiBold,
    height: 1.25,
    letterSpacing: _letterSpacing,
    color: AppColors.greenColor,
  );

  /// Profile Role

  static TextStyle get profileRole => _getInterFont(
    fontSize: 12.5.sp,
    fontWeight: _semiBold,
    height: 1.25,
    letterSpacing: _letterSpacing,
    color: AppColors.greenColor,
  );

  static TextStyle get traitTitle => _getInterFont(
    fontSize: 18.sp,
    fontWeight: _semiBold,
    height: 1.32,
    letterSpacing: _letterSpacing,
    color: AppColors.greenColor,
  );

  static TextStyle get traitHeading => _getInterFont(
    fontSize: 18.sp,
    fontWeight: _regular,
    height: 1.32,
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  static TextStyle get traitHighlight => _getInterFont(
    fontSize: 17.sp,
    fontWeight: _regular,
    height: 1,
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  static TextStyle get header => _getInterFont(
    fontSize: 14.sp,
    fontWeight: _medium,
    height: 1,
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  static TextStyle get contactTitle => _getInterFont(
    fontSize: 18.sp,
    fontWeight: _regular,
    height: 1.32,
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  static TextStyle get contactUserName => _getInterFont(
    fontSize: 12.sp,
    fontWeight: _semiBold,
    height: 1.4,
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  static TextStyle get contactName => _getInterFont(
    fontSize: 13.sp,
    fontWeight: _medium,
    height: 1.18,
    letterSpacing: _letterSpacing,
    color: AppColors.textPrimary,
  );

  static TextStyle get contactDescription => _getInterFont(
    fontSize: 12.sp,
    fontWeight: _regular,
    height: 1.4,
    letterSpacing: _letterSpacing,
    color: AppColors.greyColor,
  );
}