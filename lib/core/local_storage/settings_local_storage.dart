import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Abstract class for app settings local storage.
/// Defines methods for saving and retrieving dark mode, language, and keyboard settings.
abstract class SettingsLocalStorage {
  /// Saves dark mode preference.
  Future<bool> saveDarkMode(bool isDarkMode);

  /// Retrieves dark mode preference.
  Future<bool?> isDarkMode();

  /// Saves language code.
  Future<bool> saveLanguage(String languageCode);

  /// Retrieves language code.
  Future<String?> getLanguage();

  /// Retrieves keyboard settings as a map.
  Future<Map<String, dynamic>?> getKeyboardSettings();

  /// Saves keyboard settings as a map.
  Future<bool> saveKeyboardSettings(Map<String, dynamic> settings);
}

/// Implementation of [SettingsLocalStorage] using [SharedPreferences].
class SettingsLocalStorageImpl implements SettingsLocalStorage {
  /// Constructor accepting a [SharedPreferences] instance.
  SettingsLocalStorageImpl(this._prefs);

  /// The shared preferences instance.
  final SharedPreferences _prefs;

  /// Key for storing dark mode preference.
  static const _darkModeKey = 'is_dark_mode';

  /// Key for storing language code.
  static const _languageKey = 'language_code';

  /// Key for storing keyboard settings.
  static const _keyboardSettingsKey = 'keyboard_settings';

  /// Retrieves dark mode preference from shared preferences.
  @override
  Future<bool?> isDarkMode() async {
    return _prefs.getBool(_darkModeKey);
  }

  /// Saves dark mode preference to shared preferences.
  @override
  Future<bool> saveDarkMode(bool isDarkMode) {
    return _prefs.setBool(_darkModeKey, isDarkMode);
  }

  /// Retrieves language code from shared preferences.
  @override
  Future<String?> getLanguage() async {
    return _prefs.getString(_languageKey);
  }

  /// Saves language code to shared preferences.
  @override
  Future<bool> saveLanguage(String languageCode) {
    return _prefs.setString(_languageKey, languageCode);
  }

  /// Retrieves keyboard settings from shared preferences as a map.
  @override
  Future<Map<String, dynamic>?> getKeyboardSettings() async {
    try {
      final settingsJson = _prefs.getString(_keyboardSettingsKey);
      if (settingsJson != null) {
        final decoded = jsonDecode(settingsJson);
        if (decoded is Map) {
          return Map<String, dynamic>.from(decoded);
        }
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Saves keyboard settings to shared preferences as a JSON string.
  @override
  Future<bool> saveKeyboardSettings(Map<String, dynamic> settings) async {
    try {
      final settingsJson = jsonEncode(settings);
      return await _prefs.setString(_keyboardSettingsKey, settingsJson);
    } catch (e) {
      return false;
    }
  }
}