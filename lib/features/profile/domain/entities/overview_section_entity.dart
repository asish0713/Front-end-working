import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// Domain entity representing an overview section in the profile
/// Contains section information like title, description, and navigation data
/// Used in profile overview to display different sections and their details
class OverviewSectionEntity extends Equatable {
  final String id;
  final String title;
  final List<OverviewItemEntity> items;

  const OverviewSectionEntity({
    required this.id,
    required this.title,
    required this.items,
  });

  @override
  List<Object?> get props => [id, title, items];
}

class OverviewItemEntity extends Equatable {
  final String id;
  final String title;
  final String? subtitle;
  final IconData? icon;
  final String? iconAsset;
  final Color? iconColor;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool isEnabled;
  final int? badgeCount;

  const OverviewItemEntity({
    required this.id,
    required this.title,
    this.subtitle,
    this.icon,
    this.iconAsset,
    this.iconColor,
    this.trailing,
    this.onTap,
    this.isEnabled = true,
    this.badgeCount,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    subtitle,
    icon,
    iconAsset,
    iconColor,
    trailing,
    isEnabled,
    badgeCount,
  ];

  OverviewItemEntity copyWith({
    String? id,
    String? title,
    String? subtitle,
    IconData? icon,
    String? iconAsset,
    Color? iconColor,
    Widget? trailing,
    VoidCallback? onTap,
    bool? isEnabled,
    int? badgeCount,
  }) {
    return OverviewItemEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      icon: icon ?? this.icon,
      iconAsset: iconAsset ?? this.iconAsset,
      iconColor: iconColor ?? this.iconColor,
      trailing: trailing ?? this.trailing,
      onTap: onTap ?? this.onTap,
      isEnabled: isEnabled ?? this.isEnabled,
      badgeCount: badgeCount ?? this.badgeCount,
    );
  }
}
