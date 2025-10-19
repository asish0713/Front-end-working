import 'package:hive/hive.dart';
import 'package:sona_mobile/core/constants/boxes.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/local_storage/auth_local_storage.dart';
import 'package:sona_mobile/core/local_storage/shared_preferences_helper.dart';
import 'package:sona_mobile/features/auth/data/models/user_model.dart';
import 'package:sona_mobile/features/chat/data/models/chat_message/chat_message_model.dart';
import 'package:sona_mobile/features/chat/data/models/persona/persona_model.dart';
import 'package:sona_mobile/features/chat/data/models/tone/tone_model.dart';
import 'package:sona_mobile/features/dashboard/core/constants/dashboard_constants.dart';
import 'package:sona_mobile/features/dashboard/data/models/persona_model.dart';
import 'package:sona_mobile/features/dashboard/data/models/tone_model.dart';
import 'package:sona_mobile/features/persona_builder/core/constants/persona_builder_constants.dart';
import 'package:sona_mobile/features/persona_builder/data/models/persona_draft_model.dart';
import 'package:sona_mobile/features/profile/core/constants/profile_constants.dart';

/// Service to clear all local storage data when user logs out
class HiveClearService {
  static const String _tag = 'HiveClearService';

  /// Clear all Hive boxes and other local storage
  static Future<bool> clearAllLocalData() async {
    try {
      print('$_tag: Starting to clear all local data...');

      // 1. Clear all Hive boxes
      await _clearAllHiveBoxes();

      // 2. Clear SharedPreferences (except settings like theme, language)
      await _clearUserSpecificSharedPreferences();

      // 3. Clear FlutterSecureStorage (auth tokens)
      await _clearSecureStorage();

      print('$_tag: Successfully cleared all local data');
      return true;
    } catch (e) {
      print('$_tag: Error clearing local data: $e');
      return false;
    }
  }

  /// Clear all opened Hive boxes
  static Future<void> _clearAllHiveBoxes() async {
    try {
      print('$_tag: Clearing all Hive boxes...');

      // Clear specific known boxes by their types
      await _clearTypedHiveBoxes();

      print('$_tag: Finished clearing Hive boxes');
    } catch (e) {
      print('$_tag: Error in _clearAllHiveBoxes: $e');
    }
  }

  /// Clear typed Hive boxes that might not be in the general box list
  static Future<void> _clearTypedHiveBoxes() async {
    try {
      // Clear Dashboard boxes
      await _clearDashboardBoxes();

      // Clear Chat boxes
      await _clearChatBoxes();

      // Clear Profile boxes
      await _clearProfileBoxes();

      // Clear Persona builder boxes
      await _clearPersonaBuilderBoxes();
    } catch (e) {
      print('$_tag: Error in _clearTypedHiveBoxes: $e');
    }
  }

  /// Clear Dashboard typed boxes
  static Future<void> _clearDashboardBoxes() async {
    try {
      // Dashboard Tone Box
      if (Hive.isBoxOpen(DashboardConstants.dashboardToneBoxName)) {
        final box = Hive.box<DashboardToneModel>(
          DashboardConstants.dashboardToneBoxName,
        );
        await box.clear();
        print('$_tag: Cleared dashboard tone box');
      }

      // Dashboard Persona Box
      if (Hive.isBoxOpen(DashboardConstants.dashboardPersonaBoxName)) {
        final box = Hive.box<DashboardPersonaModel>(
          DashboardConstants.dashboardPersonaBoxName,
        );
        await box.clear();
        print('$_tag: Cleared dashboard persona box');
      }

      // Dashboard Categories Box
      if (Hive.isBoxOpen(DashboardConstants.dashboardCategoriesBoxName)) {
        final box = Hive.box<List<String>>(
          DashboardConstants.dashboardCategoriesBoxName,
        );
        await box.clear();
        print('$_tag: Cleared dashboard categories box');
      }
    } catch (e) {
      print('$_tag: Error clearing dashboard boxes: $e');
    }
  }

  /// Clear Chat typed boxes
  static Future<void> _clearChatBoxes() async {
    try {
      // Tone Box
      if (Hive.isBoxOpen(Boxes.toneBox)) {
        final box = Hive.box<ToneModel>(Boxes.toneBox);
        await box.clear();
        print('$_tag: Cleared tone box');
      }

      // Persona Box
      if (Hive.isBoxOpen(Boxes.personaBox)) {
        final box = Hive.box<PersonaModel>(Boxes.personaBox);
        await box.clear();
        print('$_tag: Cleared persona box');
      }

      // Message Box
      if (Hive.isBoxOpen(Boxes.messageBox)) {
        final box = Hive.box<ChatMessageModel>(Boxes.messageBox);
        await box.clear();
        print('$_tag: Cleared message box');
      }
    } catch (e) {
      print('$_tag: Error clearing chat boxes: $e');
    }
  }

  /// Clear Profile typed boxes
  static Future<void> _clearProfileBoxes() async {
    try {
      // Profile Box
      if (Hive.isBoxOpen(ProfileConstants.profileBoxName)) {
        final box = Hive.box<UserModel>(ProfileConstants.profileBoxName);
        await box.clear();
        print('$_tag: Cleared profile box');
      }
    } catch (e) {
      print('$_tag: Error clearing profile boxes: $e');
    }
  }

  /// Clear Persona builder typed boxes
  static Future<void> _clearPersonaBuilderBoxes() async {
    try {
      // Persona Drafts Box
      if (Hive.isBoxOpen(PersonaBuilderConstants.personaDraftsBoxName)) {
        final box = Hive.box<PersonaDraftModel>(
          PersonaBuilderConstants.personaDraftsBoxName,
        );
        await box.clear();
        print('$_tag: Cleared persona drafts box');
      }
    } catch (e) {
      print('$_tag: Error clearing persona builder boxes: $e');
    }
  }

  /// Clear FlutterSecureStorage
  static Future<void> _clearSecureStorage() async {
    try {
      print('$_tag: Clearing FlutterSecureStorage...');
      final authLocalStorage = BaseInjection.get<AuthLocalStorage>();
      await authLocalStorage.clearTokens();

      print('$_tag: FlutterSecureStorage cleared');
    } catch (e) {
      print('$_tag: Error clearing FlutterSecureStorage: $e');
    }
  }

  /// Clear only user-specific data (alternative to clearing everything)
  static Future<bool> clearUserSpecificData() async {
    try {
      print('$_tag: Starting to clear user-specific data...');

      // Clear user data from Hive boxes
      await _clearUserDataFromHiveBoxes();

      // Clear auth tokens
      await _clearSecureStorage();

      // Clear user-specific SharedPreferences
      await _clearUserSpecificSharedPreferences();

      print('$_tag: Successfully cleared user-specific data');
      return true;
    } catch (e) {
      print('$_tag: Error clearing user-specific data: $e');
      return false;
    }
  }

  /// Clear user data from Hive boxes without clearing the boxes entirely
  static Future<void> _clearUserDataFromHiveBoxes() async {
    try {
      // For now, we'll clear entire boxes since data is user-specific
      await _clearAllHiveBoxes();
    } catch (e) {
      print('$_tag: Error clearing user data from Hive boxes: $e');
    }
  }

  /// Clear user-specific SharedPreferences
  static Future<void> _clearUserSpecificSharedPreferences() async {
    try {
      // Get service from DI
      final sharedPreferencesHelper =
          BaseInjection.get<SharedPreferencesHelper>();

      // Clear user-specific data
      await sharedPreferencesHelper.clearUserData();

      print('$_tag: User-specific SharedPreferences cleared');
    } catch (e) {
      print('$_tag: Error clearing user-specific SharedPreferences: $e');
    }
  }
}
