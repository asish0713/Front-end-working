import 'dart:convert';
import 'package:equatable/equatable.dart';

class DashboardItemEntity extends Equatable {
  const DashboardItemEntity({
    required this.id,
    required this.title,
    required this.value,
    required this.category,
    required this.isDefault,
    required this.isDeleted,
    required this.isEnabled,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  final String id;
  final String title;
  final String value;
  final String category;
  final bool isDefault;
  final bool isDeleted;
  final bool isEnabled;
  final DateTime? deletedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
    id,
    title,
    value,
    category,
    isDefault,
    isDeleted,
    isEnabled,
    deletedAt,
    createdAt,
    updatedAt,
  ];
}

extension DashboardItemEntityExtension on DashboardItemEntity {
  /// Generates a subtitle string from persona traits data
  /// Expected format: "value: trait name" (e.g., "9: Trusting - Skeptical")
  /// Returns the original value if parsing fails
  String get subtitle {
    var newValue = '';
    try {
      // Try to parse the value as JSON array

      final dynamic decoded = jsonDecode(value);
      if (decoded is! List) return value;

      final traits = decoded;

      // Extract trait names and values, format as "value: trait name"
      final formattedTraits = traits
          .whereType<Map<String, dynamic>>()
          .map((traitMap) {
            final traitName = traitMap['trait']?.toString() ?? '';
            final traitValue = traitMap['value']?.toString() ?? '';

            if (traitName.isNotEmpty && traitValue.isNotEmpty) {
              return '$traitValue: $traitName';
            }
            return null;
          })
          .where((item) => item != null)
          .cast<String>()
          .toList();

      // Return formatted traits joined with commas, or original value if empty
      newValue = formattedTraits.isNotEmpty
          ? formattedTraits.join(', ')
          : value;
    } on FormatException {
      // Return original value if JSON parsing fails
      print('Fornat Exception: $value');
      newValue = value;
    } on Exception {
      // Return original value if any other error occurs
      print('Exception: $value');
      newValue = value;
    }
    return newValue.isEmpty || newValue == '[]' ? title : newValue;
  }
}
