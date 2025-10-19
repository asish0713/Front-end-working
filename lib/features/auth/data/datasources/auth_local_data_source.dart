import 'package:hive/hive.dart';
import 'package:sona_mobile/features/auth/data/models/user_model.dart';

/// Abstract data source for local authentication-related storage.
/// Defines methods for caching, retrieving, and clearing user profile data.
abstract class AuthLocalDataSource {
  /// Get cached user profile.
  Future<UserModel?> getCachedProfile();

  /// Cache user profile locally.
  Future<void> cacheProfile(UserModel profile);

  /// Clear cached profile.
  Future<void> clearProfile();

  /// Clear all cached data (profile and personas count).
  Future<void> clearAllCache();
}

/// Implementation of [AuthLocalDataSource] using Hive for local storage.
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  AuthLocalDataSourceImpl({
    required this.profileBox,
    required this.personasCountBox,
  });

  /// Hive box for storing user profiles.
  final Box<UserModel> profileBox;

  /// Hive box for storing personas count.
  final Box<int> personasCountBox;

  /// Returns the first cached user profile, or null if none exists.
  @override
  Future<UserModel?> getCachedProfile() async {
    if (profileBox.isEmpty) return null;
    return profileBox.values.first;
  }

  /// Caches the given user profile, replacing any existing profile.
  @override
  Future<void> cacheProfile(UserModel profile) async {
    await profileBox.clear();
    await profileBox.add(profile);
  }

  /// Clears the cached user profile.
  @override
  Future<void> clearProfile() async {
    await profileBox.clear();
  }

  /// Clears all cached data: user profile and personas count.
  @override
  Future<void> clearAllCache() async {
    await profileBox.clear();
    await personasCountBox.clear();
  }
}
