import 'package:flutter/material.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/features/dashboard/core/constants/dashboard_constants.dart';

/// Extension for category validation and filtering
extension CategoryExtension on String {
  /// Check if category should be included in persona builder
  bool get isValidForPersonaBuilder {
    return isNotEmpty && toLowerCase() != DashboardCategory.other.value;
  }
}

/// Constants for PersonaBuilder feature
class PersonaBuilderConstants {
  PersonaBuilderConstants._();

  // Hive Box Names
  static const String personaDraftsBoxName = 'persona_drafts_box';

  // UI Constants - Use dashboard constants where possible
  static Duration get animationDuration => DashboardConstants.animationDuration;
  static double get borderRadius => 6.0;

  static const double buttonHeight = 56.0;
  static const double categoryItemHeight = 56.0;
  static const double horizontalPadding = 20.0;
  static const double verticalSpacing = 10.0;
  static const double titleSpacing = 8.0;

  // Text Field
  static const int maxTitleLength = 50;
  static const int minTitleLength = 1;

  // Categories - Use dashboard constants
  static List<String> get defaultCategories => [
    DashboardCategory.personal.value,
    DashboardCategory.work.value,
    DashboardCategory.social.value,
  ];

  // Validation - requires BuildContext for l10n
  static String? validateTitle(String? value, BuildContext context) {
    final l10n = L10n.of(context)!;

    if (value == null || value.trim().isEmpty) {
      return null;
    }
    if (value.trim().length < minTitleLength) {
      return l10n.personaNameTooShort(minTitleLength);
    }
    if (value.length > maxTitleLength) {
      return l10n.personaNameTooLong(maxTitleLength);
    }
    return null;
  }
}

/// PersonaBuilder step enum
enum PersonaBuilderStep {
  nameInput,
  nameEntered,
  categorySelection,
  categorySelected,
}

extension PersonaBuilderStepExtension on PersonaBuilderStep {
  bool get isNameStep =>
      this == PersonaBuilderStep.nameInput ||
      this == PersonaBuilderStep.nameEntered;
  bool get isCategoryStep =>
      this == PersonaBuilderStep.categorySelection ||
      this == PersonaBuilderStep.categorySelected;
  bool get canContinue =>
      this == PersonaBuilderStep.nameEntered ||
      this == PersonaBuilderStep.categorySelected;

  String title(BuildContext context) {
    final l10n = L10n.of(context)!;
    switch (this) {
      case PersonaBuilderStep.nameInput:
      case PersonaBuilderStep.nameEntered:
        return l10n.namePersonaTitle;
      case PersonaBuilderStep.categorySelection:
      case PersonaBuilderStep.categorySelected:
        return l10n.selectCategoryTitle;
    }
  }

  String subtitle(BuildContext context) {
    final l10n = L10n.of(context)!;
    switch (this) {
      case PersonaBuilderStep.nameInput:
      case PersonaBuilderStep.nameEntered:
        return l10n.namePersonaSubtitle;
      case PersonaBuilderStep.categorySelection:
      case PersonaBuilderStep.categorySelected:
        return l10n.selectCategorySubtitle;
    }
  }
}
