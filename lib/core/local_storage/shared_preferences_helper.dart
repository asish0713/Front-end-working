import 'package:shared_preferences/shared_preferences.dart';
import 'package:sona_mobile/core/constants/preferences.dart';

/// Helper class for managing app-specific data in [SharedPreferences].
/// Provides methods to save, retrieve, and clear onboarding and user data.
class SharedPreferencesHelper {
  /// Creates an instance with the provided [SharedPreferences].
  SharedPreferencesHelper({required this.sharedPreferences});

  /// The shared preferences instance.
  final SharedPreferences sharedPreferences;

  /// Retrieves the stored message ID.
  Future<String?> get messageId async {
    return sharedPreferences.getString(Preferences.messageId);
  }

  /// Checks if the app is running for the first time.
  Future<bool> get firstRun async {
    return sharedPreferences.getBool(Preferences.firstRun) ?? true;
  }

  /// Retrieves onboarding data.
  Future<String?> get onboardingData async {
    return sharedPreferences.getString(Preferences.onboardingData);
  }

  /// Saves the message ID.
  Future<bool> saveMessageId(String messageId) async {
    return sharedPreferences.setString(Preferences.messageId, messageId);
  }

  /// Marks the app as not first run.
  Future<bool> saveFirstRun() async {
    return sharedPreferences.setBool(Preferences.firstRun, false);
  }

  /// Saves onboarding data.
  Future<bool> saveOnboardingData(String data) async {
    return sharedPreferences.setString(Preferences.onboardingData, data);
  }

  /// Clears onboarding data.
  Future<bool> clearOnboardingData() async {
    return sharedPreferences.remove(Preferences.onboardingData);
  }

  /// Clears user-specific data except for first run flag.
  Future<void> clearUserData() async {
    await sharedPreferences.remove(Preferences.messageId);
    await clearOnboardingData();
    // Don't remove firstRun - it's app data, not user data
  }

  /// Clears all data in shared preferences (used when user deletes account).
  Future<void> clearAll() async {
    await sharedPreferences.clear();
  }
}