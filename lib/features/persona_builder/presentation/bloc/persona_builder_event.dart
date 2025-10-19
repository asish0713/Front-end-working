import 'package:sona_mobile/core/presentation/base/base_bloc.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/trait_slider.dart';

/// Base class for PersonaBuilder events
abstract class PersonaBuilderEvent extends BaseEvent {
  const PersonaBuilderEvent();
}

/// Event to start the persona building process
class PersonaBuilderStarted extends PersonaBuilderEvent {
  const PersonaBuilderStarted();
}

/// Event to start the persona building process with a draft
class PersonaBuilderStartedWithDraft extends PersonaBuilderEvent {
  final String draftId;

  const PersonaBuilderStartedWithDraft(this.draftId);

  @override
  List<Object> get props => [draftId];
}

/// Event when user types in the title field
class PersonaBuilderTitleChanged extends PersonaBuilderEvent {
  final String title;

  const PersonaBuilderTitleChanged(this.title);

  @override
  List<Object> get props => [title];
}

/// Event when user proceeds to next step
class PersonaBuilderContinuePressed extends PersonaBuilderEvent {
  const PersonaBuilderContinuePressed();
}

/// Event when user goes back to previous step
class PersonaBuilderBackPressed extends PersonaBuilderEvent {
  const PersonaBuilderBackPressed();
}

/// Event when user selects a category
class PersonaBuilderCategorySelected extends PersonaBuilderEvent {
  final String category;

  const PersonaBuilderCategorySelected(this.category);

  @override
  List<Object> get props => [category];
}

/// Event to create the persona
class PersonaBuilderCreatePressed extends PersonaBuilderEvent {
  const PersonaBuilderCreatePressed();
}

/// Event to load available categories
class PersonaBuilderLoadCategories extends PersonaBuilderEvent {
  const PersonaBuilderLoadCategories();
}

/// Event to reset the builder
class PersonaBuilderReset extends PersonaBuilderEvent {
  const PersonaBuilderReset();
}

/// Event to load traits
class PersonaBuilderLoadTraits extends PersonaBuilderEvent {
  const PersonaBuilderLoadTraits();
}

/// Event when user changes a trait value
class PersonaBuilderTraitChanged extends PersonaBuilderEvent {
  final String traitKey;
  final double value;

  const PersonaBuilderTraitChanged(this.traitKey, this.value);

  @override
  List<Object> get props => [traitKey, value];
}

/// Event when user changes category
class PersonaBuilderCategoryChanged extends PersonaBuilderEvent {
  final String category;

  const PersonaBuilderCategoryChanged(this.category);

  @override
  List<Object> get props => [category];
}

/// Event when user adds a new trait
class PersonaBuilderTraitAdded extends PersonaBuilderEvent {
  final TraitModel trait;

  const PersonaBuilderTraitAdded(this.trait);

  @override
  List<Object> get props => [trait];
}

/// Event when user deletes a trait
class PersonaBuilderTraitDeleted extends PersonaBuilderEvent {
  final String traitKey;

  const PersonaBuilderTraitDeleted(this.traitKey);

  @override
  List<Object> get props => [traitKey];
}
