/// This file contains the Hive type IDs for the models used in the app.
/// The IDs are used to identify the models when they are stored in Hive boxes.
/// A class that holds the Hive type IDs.
class HiveTypeIds {
  // Chat & Dashboard
  /// The type ID for the tone model.
  static const int tone = 0;
  /// The type ID for the persona model.
  static const int persona = 1;
  /// The type ID for the message model.
  static const int message = 2;
  /// The type ID for the dashboard tone model.
  static const int dashboardTone = 3;
  /// The type ID for the dashboard persona model.
  static const int dashboardPersona = 4;
  /// The type ID for the persona draft model.
  static const int personaDraft = 5;
  /// The type ID for the trait draft model.
  static const int traitDraft = 6;

  // Profile (using range 20-29 to avoid conflicts)
  /// The type ID for the profile model.
  static const int profile = 20;
  /// The type ID for the user preference model.
  static const int userPreference = 21;
  /// The type ID for the personality traits setting model.
  static const int personalityTraitsSetting = 22;
  /// The type ID for the subscription model.
  static const int subscription = 23;
}
