import 'package:flutter/material.dart';

/// Entity representing a single item within a profile section
class OverviewItemEntity {
  final String id;
  final String title;
  final int? badgeCount;
  final VoidCallback? onTap;

  const OverviewItemEntity({
    required this.id,
    required this.title,
    this.badgeCount,
    this.onTap,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is OverviewItemEntity &&
        other.id == id &&
        other.title == title &&
        other.badgeCount == badgeCount;
  }

  @override
  int get hashCode {
    return id.hashCode ^ title.hashCode ^ badgeCount.hashCode;
  }

  @override
  String toString() {
    return 'ProfileItemEntity(id: $id, title: $title, badgeCount: $badgeCount)';
  }
}
