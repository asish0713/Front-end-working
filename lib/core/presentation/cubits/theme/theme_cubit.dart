import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sona_mobile/core/local_storage/settings_local_storage.dart';

/// Cubit to manage the application's theme (light/dark/system).
///
/// Uses [SettingsLocalStorage] to persist the user's theme preference locally.
/// Emits [ThemeMode] values to update the UI reactively.
class ThemeCubit extends Cubit<ThemeMode> {
  final SettingsLocalStorage _settingsLocalStorage;

  /// Creates a [ThemeCubit] with a [SettingsLocalStorage] dependency.
  ///
  /// Initializes with [ThemeMode.system] and loads the saved theme preference.
  ThemeCubit({required SettingsLocalStorage settingsLocalStorage})
      : _settingsLocalStorage = settingsLocalStorage,
        super(ThemeMode.system) {
    _loadTheme();
  }

  /// Loads the saved theme preference from local storage and emits the corresponding [ThemeMode].
  ///
  /// If no preference is saved, defaults to [ThemeMode.system].
  void _loadTheme() async {
    final isDarkMode = await _settingsLocalStorage.isDarkMode();
    if (isDarkMode == null) {
      emit(ThemeMode.system);
    } else {
      emit(isDarkMode ? ThemeMode.dark : ThemeMode.light);
    }
  }

  /// Toggles between light and dark themes and saves the preference locally.
  ///
  /// Emits the new [ThemeMode] so the UI can update reactively.
  void toggleTheme() async {
    final newTheme = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    await _settingsLocalStorage.saveDarkMode(newTheme == ThemeMode.dark);
    emit(newTheme);
  }
}
