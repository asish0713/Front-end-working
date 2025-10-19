import 'package:flutter/material.dart';
import 'package:sona_mobile/core/presentation/base/base_state.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/features/persona_builder/core/constants/persona_builder_constants.dart';
import 'package:sona_mobile/features/persona_builder/domain/entities/persona_builder_entity.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/trait_slider.dart';

/// Status enum for PersonaBuilder
enum PersonaBuilderStatus {
  initial,
  loading,
  success,
  error,
  creating,
  created,
}

/// Base state for PersonaBuilder
class PersonaBuilderState extends BaseState {
  final PersonaBuilderStep step;
  final PersonaBuilderEntity persona;
  final List<String> availableCategories;
  final List<TraitModel> traits;
  final PersonaBuilderStatus status;
  final String? errorMessage;
  final String? draftId; // ID of the draft being resumed

  const PersonaBuilderState({
    this.step = PersonaBuilderStep.nameInput,
    this.persona = const PersonaBuilderEntity(),
    this.availableCategories = const [],
    this.traits = const [],
    this.status = PersonaBuilderStatus.initial,
    this.errorMessage,
    this.draftId,
  });

  PersonaBuilderState copyWith({
    PersonaBuilderStep? step,
    PersonaBuilderEntity? persona,
    List<String>? availableCategories,
    List<TraitModel>? traits,
    PersonaBuilderStatus? status,
    String? errorMessage,
    String? draftId,
  }) {
    return PersonaBuilderState(
      step: step ?? this.step,
      persona: persona ?? this.persona,
      availableCategories: availableCategories ?? this.availableCategories,
      traits: traits ?? this.traits,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      draftId: draftId ?? this.draftId,
    );
  }

  // Helper getters
  bool get isLoading => status == PersonaBuilderStatus.loading;
  bool get isCreating => status == PersonaBuilderStatus.creating;
  bool get hasError => status == PersonaBuilderStatus.error;
  bool get isCreated => status == PersonaBuilderStatus.created;

  bool get canContinue {
    switch (step) {
      case PersonaBuilderStep.nameInput:
        return false;
      case PersonaBuilderStep.nameEntered:
        return persona.hasTitle;
      case PersonaBuilderStep.categorySelection:
        return false;
      case PersonaBuilderStep.categorySelected:
        return persona.hasCategory;
    }
  }

  bool get showContinueButton {
    return step == PersonaBuilderStep.nameEntered ||
        step == PersonaBuilderStep.categorySelected;
  }

  String continueButtonText(BuildContext context) {
    final l10n = L10n.of(context)!;
    if (step == PersonaBuilderStep.categorySelected) {
      return l10n.createPersonaButton;
    }
    return l10n.continueButton;
  }

  @override
  List<Object?> get props => [
    step,
    persona,
    availableCategories,
    traits,
    status,
    errorMessage,
    draftId,
  ];
}

/// Initial state
class PersonaBuilderInitial extends PersonaBuilderState {
  const PersonaBuilderInitial() : super();
}
