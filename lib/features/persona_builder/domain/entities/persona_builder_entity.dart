import 'package:equatable/equatable.dart';

/// Entity representing a persona being built
class PersonaBuilderEntity extends Equatable {
  final String? title;
  final String? category;
  final String? value;
  final bool isComplete;

  const PersonaBuilderEntity({
    this.title,
    this.category,
    this.value,
    this.isComplete = false,
  });

  PersonaBuilderEntity copyWith({
    String? title,
    String? category,
    String? value,
    bool? isComplete,
  }) {
    return PersonaBuilderEntity(
      title: title ?? this.title,
      category: category ?? this.category,
      value: value ?? this.value,
      isComplete: isComplete ?? this.isComplete,
    );
  }

  bool get hasTitle => title != null && title!.trim().isNotEmpty;
  bool get hasCategory => category != null && category!.trim().isNotEmpty;
  bool get canProceedToCategory => hasTitle;
  bool get canComplete => hasTitle && hasCategory;

  @override
  List<Object?> get props => [title, category, value, isComplete];
}
