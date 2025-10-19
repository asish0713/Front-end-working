import 'package:sona_mobile/features/onboarding/domain/entities/assessment_result.dart';

/// Enhanced assessment data model that represents the complete results from the backend
class AssessmentData {
  final String softAnchor;
  final String softAnchorDescription;
  final List<WorkTrait> workTraits;
  final String userId;
  final DateTime completedAt;
  final List<AssessmentResult> individualAnswers; // Original assessment answers

  AssessmentData({
    required this.softAnchor,
    required this.softAnchorDescription,
    required this.workTraits,
    required this.userId,
    required this.completedAt,
    required this.individualAnswers,
  });

  factory AssessmentData.fromJson(Map<String, dynamic> json) {
    var traitsList = json['workTraits'] as List? ?? [];
    List<WorkTrait> traits = traitsList
        .map((i) => WorkTrait.fromJson(i as Map<String, dynamic>))
        .toList();

    var answersList = json['individualAnswers'] as List? ?? [];
    List<AssessmentResult> answers = answersList
        .map((i) => AssessmentResult.fromJson(i as Map<String, dynamic>))
        .toList();

    return AssessmentData(
      softAnchor: json['softAnchor'] as String? ?? '',
      softAnchorDescription: json['softAnchorDescription'] as String? ?? '',
      workTraits: traits,
      userId: json['userId'] as String? ?? '',
      completedAt: DateTime.tryParse(json['completedAt'] as String? ?? '') ?? DateTime.now(),
      individualAnswers: answers,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'softAnchor': softAnchor,
      'softAnchorDescription': softAnchorDescription,
      'workTraits': workTraits.map((trait) => trait.toJson()).toList(),
      'userId': userId,
      'completedAt': completedAt.toIso8601String(),
      'individualAnswers': individualAnswers.map((answer) => answer.toJson()).toList(),
    };
  }

  /// Create a copy with updated values
  AssessmentData copyWith({
    String? softAnchor,
    String? softAnchorDescription,
    List<WorkTrait>? workTraits,
    String? userId,
    DateTime? completedAt,
    List<AssessmentResult>? individualAnswers,
  }) {
    return AssessmentData(
      softAnchor: softAnchor ?? this.softAnchor,
      softAnchorDescription: softAnchorDescription ?? this.softAnchorDescription,
      workTraits: workTraits ?? this.workTraits,
      userId: userId ?? this.userId,
      completedAt: completedAt ?? this.completedAt,
      individualAnswers: individualAnswers ?? this.individualAnswers,
    );
  }

  @override
  String toString() {
    return 'AssessmentData(softAnchor: $softAnchor, userId: $userId, traitsCount: ${workTraits.length})';
  }
}

/// Work trait model representing personality and work style characteristics
class WorkTrait {
  final String name;
  final double value; // 0.0 to 1.0
  final String description;
  final String category; // e.g., "communication", "leadership", "problem-solving"

  WorkTrait({
    required this.name,
    required this.value,
    required this.description,
    required this.category,
  });

  factory WorkTrait.fromJson(Map<String, dynamic> json) {
    return WorkTrait(
      name: json['name'] as String? ?? '',
      value: (json['value'] as num?)?.toDouble() ?? 0.0,
      description: json['description'] as String? ?? '',
      category: json['category'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'value': value,
      'description': description,
      'category': category,
    };
  }

  /// Get a percentage representation of the value
  int get percentage => (value * 100).round();

  /// Get a color based on the value range
  String get levelColor {
    if (value >= 0.8) return '#28C46A'; // High - Green
    if (value >= 0.6) return '#FFA726'; // Medium-High - Orange
    if (value >= 0.4) return '#42A5F5'; // Medium - Blue
    if (value >= 0.2) return '#EF5350'; // Low-Medium - Red
    return '#9E9E9E'; // Very Low - Grey
  }

  /// Get a textual level description
  String get levelDescription {
    if (value >= 0.8) return 'Very High';
    if (value >= 0.6) return 'High';
    if (value >= 0.4) return 'Moderate';
    if (value >= 0.2) return 'Low';
    return 'Very Low';
  }

  @override
  String toString() {
    return 'WorkTrait(name: $name, value: $value, category: $category)';
  }
}