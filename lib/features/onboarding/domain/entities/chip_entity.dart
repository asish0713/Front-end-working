import 'package:equatable/equatable.dart';

/// Domain entity representing a selectable chip in onboarding.
/// Contains chip information like title, value, and selection state.
/// Used in onboarding flow for category and preference selection.
class ChipEntity extends Equatable {
  /// Creates a [ChipEntity] with required fields.
  const ChipEntity({
    required this.id,
    required this.title,
    required this.value,
    this.selected = false,
  });

  /// Factory constructor to create a [ChipEntity] from JSON.
  factory ChipEntity.fromJson(Map<String, dynamic> json) => ChipEntity(
    id: json['id'] as int,
    title: json['title'] as String,
    value: json['value'] as String,
    selected: (json['selected'] ?? false) as bool,
  );

  /// Unique identifier for the chip.
  final int id;

  /// Display title for the chip.
  final String title;

  /// Value associated with the chip.
  final String value;

  /// Whether the chip is currently selected.
  final bool selected;

  /// Returns a copy of this chip with updated fields.
  ChipEntity copyWith({int? id, String? title, String? value, bool? selected}) {
    return ChipEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      value: value ?? this.value,
      selected: selected ?? this.selected,
    );
  }

  /// Converts this chip entity to JSON.
  Map<String, dynamic> toJson() => {
    'type': 'ChipEntity',
    'id': id,
    'title': title,
    'value': value,
    'selected': selected,
  };

  /// Returns a string representation of the chip entity.
  @override
  String toString() {
    return 'ChipEntity(id: $id, title: $title, value: $value, selected: $selected)';
  }

  /// Equatable props for comparison.
  @override
  List<Object?> get props => [id, title, value, selected];
}