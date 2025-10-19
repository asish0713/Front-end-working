import 'package:sona_mobile/core/constants/assets.dart';
import 'package:sona_mobile/core/constants/colors.dart';

enum DashboardCategory {
  all,
  work,
  personal,
  social,
  trending,
  contacts,
  other;

  String get value {
    switch (this) {
      case DashboardCategory.all:
        return 'All';
      case DashboardCategory.work:
        return 'work';
      case DashboardCategory.personal:
        return 'personal';
      case DashboardCategory.social:
        return 'social';
      case DashboardCategory.trending:
        return 'trending';
      case DashboardCategory.contacts:
        return 'contacts';
      case DashboardCategory.other:
        return 'other';
    }
  }

  String get icon {
    switch (this) {
      case DashboardCategory.all:
        return Assets.menu; // Use menu icon for All category
      case DashboardCategory.work:
        return Assets.work;
      case DashboardCategory.personal:
        return Assets.personal;
      case DashboardCategory.social:
        return Assets.social;
      case DashboardCategory.trending:
        return Assets.trending;
      case DashboardCategory.contacts:
        return Assets.contacts;
      case DashboardCategory.other:
        return Assets.personal;
    }
  }
}

class DashboardConstants {
  DashboardConstants._();

  // Hive Box Names
  static const String dashboardToneBoxName = 'dashboard_tone_box';
  static const String dashboardPersonaBoxName = 'dashboard_persona_box';
  static const String dashboardCategoriesBoxName = 'dashboard_categories_box';

  // Default Values
  static String get defaultSelectedCategory => DashboardCategory.all.value;
  static List<String> get defaultCategories => [DashboardCategory.all.value];

  // UI Constants
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const double categoryTabHeight = 43;
  static const double categoryTabBorderRadius = 20.0;
  static const double categoryIconSize = 20.0;

  // Colors
  static const shadowColor = AppColors.dashboardShadow;
  static const double shadowBlurRadius = 8.0;
  static const double shadowSpreadRadius = 0.0;
  static const double shadowOffsetY = 1.0;

  // Opacity
  static const double disabledOverlayOpacity = 0.5;
}
