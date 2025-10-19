import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sona_mobile/core/local_storage/settings_local_storage.dart';

/// Cubit to manage the application's current language.
///
/// Uses [SettingsLocalStorage] to persist the selected language locally.
/// Emits [Locale] objects representing the current language.
class LanguageCubit extends Cubit<Locale> {
  final SettingsLocalStorage _localStorage;

  /// Creates a [LanguageCubit] with a [SettingsLocalStorage] dependency.
  ///
  /// Initializes the cubit with default locale 'en' and loads the saved language.
  LanguageCubit({required SettingsLocalStorage settingsLocalStorage})
      : _localStorage = settingsLocalStorage,
        super(const Locale('en')) {
    _loadLanguage();
  }

  /// Loads the saved language code from local storage and emits the corresponding [Locale].
  void _loadLanguage() async {
    final langCode = await _localStorage.getLanguage();
    if (langCode != null) {
      emit(Locale(langCode));
    }
  }

  /// Changes the current language to [locale] and persists it in local storage.
  ///
  /// Emits the new [Locale] so that UI can reactively update.
  void changeLanguage(Locale locale) async {
    await _localStorage.saveLanguage(locale.languageCode);
    emit(locale);
  }
}
