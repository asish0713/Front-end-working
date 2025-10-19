import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileConstants {
  ProfileConstants._();

  // Hive Box Names
  static const String profileBoxName = 'profile_box';
  static const String userPreferencesBoxName = 'user_preferences_box';

  // UI Constants
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const double profileImageSize = 60;
  static const double sectionSpacing = 24;
  static const double itemHeight = 56;
  static const double borderRadius = 12;
  static const double iconSize = 24;
  static const double badgeSize = 28;
  static final double avatarSize = 56.w;
}
