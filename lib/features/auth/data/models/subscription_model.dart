// Model for representing a user's subscription, including Hive integration and conversion utilities.

import 'package:hive/hive.dart';
import 'package:sona_mobile/core/constants/hive_type_ids.dart';
import 'package:sona_mobile/features/auth/domain/entities/user_entity.dart';

part 'subscription_model.g.dart';

// HiveType annotation for storing SubscriptionModel in Hive database.
@HiveType(typeId: HiveTypeIds.subscription)
class SubscriptionModel extends HiveObject {
  // Unique subscription ID.
  @HiveField(0)
  final String id;

  // Name of the subscription plan.
  @HiveField(1)
  final String plan;

  // Current status of the subscription.
  @HiveField(2)
  final String status;

  // Start date of the current billing period.
  @HiveField(3)
  final DateTime currentPeriodStart;

  // End date of the current billing period.
  @HiveField(4)
  final DateTime currentPeriodEnd;

  // Indicates if the subscription will be cancelled at the end of the period.
  @HiveField(5)
  final bool cancelAtPeriodEnd;

  // Amount charged for the subscription.
  @HiveField(6)
  final int amount;

  // Currency of the subscription amount.
  @HiveField(7)
  final String currency;

  // Optional start date of the trial period.
  @HiveField(8)
  final DateTime? trialStart;

  // Optional end date of the trial period.
  @HiveField(9)
  final DateTime? trialEnd;

  // Indicates if the subscription is currently active.
  @HiveField(10)
  final bool isActive;

  // Constructor for SubscriptionModel.
  SubscriptionModel({
    required this.id,
    required this.plan,
    required this.status,
    required this.currentPeriodStart,
    required this.currentPeriodEnd,
    required this.cancelAtPeriodEnd,
    required this.amount,
    required this.currency,
    this.trialStart,
    this.trialEnd,
    required this.isActive,
  });

  // Creates a SubscriptionModel from a JSON map.
  factory SubscriptionModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionModel(
      id: json['id'] as String,
      plan: json['plan'] as String,
      status: json['status'] as String,
      currentPeriodStart: DateTime.parse(json['currentPeriodStart'] as String),
      currentPeriodEnd: DateTime.parse(json['currentPeriodEnd'] as String),
      cancelAtPeriodEnd: json['cancelAtPeriodEnd'] as bool,
      amount: json['amount'] as int,
      currency: json['currency'] as String,
      trialStart: json['trialStart'] != null
          ? DateTime.parse(json['trialStart'] as String)
          : null,
      trialEnd: json['trialEnd'] != null
          ? DateTime.parse(json['trialEnd'] as String)
          : null,
      isActive: json['isActive'] as bool,
    );
  }

  // Converts the SubscriptionModel to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'plan': plan,
      'status': status,
      'currentPeriodStart': currentPeriodStart.toIso8601String(),
      'currentPeriodEnd': currentPeriodEnd.toIso8601String(),
      'cancelAtPeriodEnd': cancelAtPeriodEnd,
      'amount': amount,
      'currency': currency,
      'trialStart': trialStart?.toIso8601String(),
      'trialEnd': trialEnd?.toIso8601String(),
      'isActive': isActive,
    };
  }

  // Converts the SubscriptionModel to a SubscriptionEntity.
  SubscriptionEntity toEntity() {
    return SubscriptionEntity(
      id: id,
      plan: plan,
      status: status,
      currentPeriodStart: currentPeriodStart,
      currentPeriodEnd: currentPeriodEnd,
      cancelAtPeriodEnd: cancelAtPeriodEnd,
      amount: amount,
      currency: currency,
      trialStart: trialStart,
      trialEnd: trialEnd,
      isActive: isActive,
    );
  }

  // Creates a SubscriptionModel from a SubscriptionEntity.
  factory SubscriptionModel.fromEntity(SubscriptionEntity entity) {
    return SubscriptionModel(
      id: entity.id,
      plan: entity.plan,
      status: entity.status,
      currentPeriodStart: entity.currentPeriodStart,
      currentPeriodEnd: entity.currentPeriodEnd,
      cancelAtPeriodEnd: entity.cancelAtPeriodEnd,
      amount: entity.amount,
      currency: entity.currency,
      trialStart: entity.trialStart,
      trialEnd: entity.trialEnd,
      isActive: entity.isActive,
    );
  }
}