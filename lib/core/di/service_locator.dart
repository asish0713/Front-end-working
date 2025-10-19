import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sona_mobile/core/api/base_api_client.dart';
import 'package:sona_mobile/core/api/dio_client.dart';
import 'package:sona_mobile/core/api/enhanced_dio_client.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/local_storage/auth_local_storage.dart';
import 'package:sona_mobile/core/local_storage/settings_local_storage.dart';
import 'package:sona_mobile/core/local_storage/shared_preferences_helper.dart';
import 'package:sona_mobile/core/platform/network_info.dart';
import 'package:sona_mobile/core/platform/social_auth_service.dart';
import 'package:sona_mobile/core/presentation/cubits/language/language_cubit.dart';
import 'package:sona_mobile/core/presentation/cubits/theme/theme_cubit.dart';
import 'package:sona_mobile/features/auth/auth_injection.dart';
import 'package:sona_mobile/features/chat/chat_injection.dart';
import 'package:sona_mobile/features/dashboard/dashboard_injection.dart';

import 'package:sona_mobile/features/persona_builder/persona_builder_injection.dart';
import 'package:sona_mobile/features/profile/profile_injection.dart';
import 'package:sona_mobile/features/qr_scanner/qr_scanner_injection.dart';

/// Initializes and registers all dependencies required for the app.
/// This includes core services, local storage, network info, API clients,
/// and feature-specific injections.
/// 
/// Uses [BaseInjection] as the service locator for dependency management.
Future<void> init() async {
  // --- CORE --- //

  // Initialize and register SharedPreferences instance.
  final sharedPreferences = await SharedPreferences.getInstance();
  BaseInjection.register(() => sharedPreferences);

  // Register SharedPreferencesHelper for easier access to shared preferences.
  BaseInjection.register(
    () => SharedPreferencesHelper(sharedPreferences: sharedPreferences),
  );

  // Register AuthLocalStorage implementation using FlutterSecureStorage.
  BaseInjection.register<AuthLocalStorage>(
    () => AuthLocalStorageImpl(const FlutterSecureStorage()),
  );

  // Register SettingsLocalStorage implementation.
  final settingsLocalStorage = SettingsLocalStorageImpl(sharedPreferences);
  BaseInjection.register<SettingsLocalStorage>(
    () => SettingsLocalStorageImpl(sharedPreferences),
  );

  // Register ThemeCubit and LanguageCubit for app settings management.
  BaseInjection.register(
    () => ThemeCubit(settingsLocalStorage: settingsLocalStorage),
  );
  BaseInjection.register(
    () => LanguageCubit(settingsLocalStorage: settingsLocalStorage),
  );

  // Register InternetConnection for network status checking.
  final internetConnectionChecker = InternetConnection();
  BaseInjection.register(() => internetConnectionChecker);

  // Register NetworkInfo implementation for network-related utilities.
  BaseInjection.register<NetworkInfo>(
    () => NetworkInfoImpl(internetConnectionChecker),
  );

  // Register GoogleSignIn singleton for Google authentication.
  BaseInjection.registerSingleton<GoogleSignIn>(() => GoogleSignIn.instance);

  // Register SocialAuthService implementation for social login.
  BaseInjection.registerSingleton<SocialAuthService>(
    () => SocialAuthServiceImpl(BaseInjection.get<GoogleSignIn>()),
  );

  // Register DioClient for HTTP requests.
  final dioClient = DioClient();
  BaseInjection.register(() => dioClient);

  // Register EnhancedDioClient for advanced HTTP requests.
  final enhancedDioClient = EnhancedDioClient();
  BaseInjection.register(() => enhancedDioClient);

  // Register BaseApiClient for base API operations.
  final baseApiClient = BaseApiClient();
  BaseInjection.register(() => baseApiClient);

  // --- FEATURES --- //
  // Initialize and register dependencies for each feature module.
  await initAuthInjection();
  await initChatInjection();
  await initDashboardInjection();
  await initPersonaBuilderInjection();

  initProfileInjection();
  QRScannerInjection.init();
}