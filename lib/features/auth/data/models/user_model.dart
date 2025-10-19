// Model for representing user data, including Hive integration and conversion utilities.

import 'package:hive/hive.dart';
import 'package:sona_mobile/core/constants/hive_type_ids.dart';
import 'package:sona_mobile/features/auth/data/models/subscription_model.dart';
import 'package:sona_mobile/features/auth/data/models/user_preference_model.dart';
import 'package:sona_mobile/features/auth/domain/entities/user_entity.dart';

part 'user_model.g.dart';

/// The user model, used for storing and converting user data.
@HiveType(typeId: HiveTypeIds.profile)
class UserModel extends HiveObject {
  /// The constructor for UserModel.
  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.preference,
    this.subscription,
    this.picture,
    this.linkedinUrl,
    this.isOnboarding = false,
  });

  /// Creates a [UserModel] from a [UserEntity].
  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      id: entity.id,
      name: entity.name,
      email: entity.email,
      picture: entity.picture,
      linkedinUrl: entity.linkedinUrl,
      preference: entity.preference != null
          ? UserPreferenceModel.fromEntity(entity.preference!)
          : null,
      subscription: entity.subscription != null
          ? SubscriptionModel.fromEntity(entity.subscription!)
          : null,
      isOnboarding: entity.isOnboarding,
    );
  }

  /// Creates a [UserModel] from a JSON object.
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      picture: json['picture'] as String?,
      linkedinUrl: json['linkedinUrl'] as String?,
      preference: json['preference'] != null
          ? UserPreferenceModel.fromJson(
              json['preference'] as Map<String, dynamic>,
            )
          : null,
      subscription: json['subscription'] != null
          ? SubscriptionModel.fromJson(
              json['subscription'] as Map<String, dynamic>,
            )
          : null,
      isOnboarding: json['preference'] != null,
    );
  }

  /// The user ID.
  @HiveField(0)
  final String id;

  /// The user name.
  @HiveField(1)
  final String name;

  /// The user email.
  @HiveField(2)
  final String email;

  /// The user picture.
  @HiveField(3)
  final String? picture;

  /// The user LinkedIn URL.
  @HiveField(4)
  final String? linkedinUrl;

  /// The user preference.
  @HiveField(5)
  final UserPreferenceModel? preference;

  /// The user subscription.
  @HiveField(6)
  final SubscriptionModel? subscription;

  /// Whether the user is on boarding.
  @HiveField(7)
  final bool isOnboarding;

  /// Converts the [UserModel] to a JSON object.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'picture': picture,
      'linkedinUrl': linkedinUrl,
      'preference': preference?.toJson(),
      'subscription': subscription?.toJson(),
      'isOnboarding': isOnboarding,
    };
  }

  /// Converts the [UserModel] to a [UserEntity].
  UserEntity toEntity() {
    return UserEntity(
      id: id,
      name: name,
      email: email,
      picture: picture,
      linkedinUrl: linkedinUrl,
      preference: preference?.toEntity(),
      subscription: subscription?.toEntity(),
      isOnboarding: isOnboarding,
    );
  }
}