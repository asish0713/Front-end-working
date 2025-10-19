import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sona_mobile/core/presentation/base/base_bloc.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/persona_builder/core/constants/persona_builder_constants.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/trait_slider.dart';
import 'package:sona_mobile/features/persona_builder/domain/entities/persona_builder_entity.dart';
import 'package:sona_mobile/features/persona_builder/domain/usecases/create_persona_usecase.dart';
import 'package:sona_mobile/features/persona_builder/domain/usecases/delete_draft_use_case.dart';
import 'package:sona_mobile/features/persona_builder/domain/usecases/get_draft_by_id_use_case.dart';
import 'package:sona_mobile/features/persona_builder/domain/usecases/get_default_traits_usecase.dart';
import 'package:sona_mobile/features/persona_builder/domain/usecases/get_persona_category_usecase.dart';
import 'package:sona_mobile/features/persona_builder/presentation/bloc/persona_builder_event.dart';
import 'package:sona_mobile/features/persona_builder/presentation/bloc/persona_builder_state.dart';

class PersonaBuilderBloc
    extends BaseBloc<PersonaBuilderEvent, PersonaBuilderState> {
  PersonaBuilderBloc({
    required this.createPersonaUseCase,
    required this.getPersonaCategoryUseCase,
    required this.getDefaultTraitsUseCase,
    required this.deleteDraftUseCase,
    required this.getDraftByIdUseCase,
  }) : super(const PersonaBuilderInitial()) {
    on<PersonaBuilderStarted>(_onStarted);
    on<PersonaBuilderStartedWithDraft>(_onStartedWithDraft);
    on<PersonaBuilderTitleChanged>(_onTitleChanged);
    on<PersonaBuilderContinuePressed>(_onContinuePressed);
    on<PersonaBuilderBackPressed>(_onBackPressed);
    on<PersonaBuilderCategorySelected>(_onCategorySelected);
    on<PersonaBuilderCreatePressed>(_onCreatePressed);
    on<PersonaBuilderLoadCategories>(_onLoadCategories);
    on<PersonaBuilderLoadTraits>(_onLoadTraits);
    on<PersonaBuilderTraitChanged>(_onTraitChanged);
    on<PersonaBuilderTraitAdded>(_onTraitAdded);
    on<PersonaBuilderTraitDeleted>(_onTraitDeleted);
    on<PersonaBuilderCategoryChanged>(_onCategoryChanged);

    on<PersonaBuilderReset>(_onReset);
  }
  final CreatePersonaUseCase createPersonaUseCase;
  final GetPersonaCategoryUseCase getPersonaCategoryUseCase;
  final GetDefaultTraitsUseCase getDefaultTraitsUseCase;
  final DeleteDraftUseCase deleteDraftUseCase;
  final GetDraftByIdUseCase getDraftByIdUseCase;

  void _onStarted(
    PersonaBuilderStarted event,
    Emitter<PersonaBuilderState> emit,
  ) {
    emit(
      state.copyWith(
        step: PersonaBuilderStep.nameInput,
        status: PersonaBuilderStatus.initial,
      ),
    );
  }

  Future<void> _onStartedWithDraft(
    PersonaBuilderStartedWithDraft event,
    Emitter<PersonaBuilderState> emit,
  ) async {
    emit(
      state.copyWith(
        status: PersonaBuilderStatus.loading,
        draftId: event.draftId,
      ),
    );

    try {
      // Load draft data
      final draftResult = await getDraftByIdUseCase(
        GetDraftByIdParams(id: event.draftId),
      );

      await draftResult.fold(
        (failure) async {
          emit(
            state.copyWith(
              status: PersonaBuilderStatus.error,
              errorMessage: failure.message,
            ),
          );
        },
        (draft) async {
          if (draft != null) {
            // Convert draft to PersonaBuilderEntity and populate state
            final persona = PersonaBuilderEntity(
              title: draft.title,
              category: draft.category,
            );

            // Use traits from draft directly
            final traits = draft.traits;

            // Determine the appropriate step based on draft data
            PersonaBuilderStep step = PersonaBuilderStep.nameInput;
            if (draft.title != null && draft.title!.isNotEmpty) {
              step = PersonaBuilderStep.nameEntered;
              if (draft.category != null && draft.category!.isNotEmpty) {
                step = PersonaBuilderStep.categorySelected;
              }
            }

            emit(
              state.copyWith(
                step: step,
                persona: persona,
                traits: traits,
                status: PersonaBuilderStatus.success,
                draftId: event.draftId,
              ),
            );
          } else {
            // Draft not found, start fresh
            emit(
              state.copyWith(
                step: PersonaBuilderStep.nameInput,
                status: PersonaBuilderStatus.initial,
                draftId: event.draftId,
              ),
            );
          }
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: PersonaBuilderStatus.error,
          errorMessage: 'Failed to load draft: $e',
        ),
      );
    }
  }

  void _onTitleChanged(
    PersonaBuilderTitleChanged event,
    Emitter<PersonaBuilderState> emit,
  ) {
    final updatedPersona = state.persona.copyWith(title: event.title);
    final newStep = event.title.trim().isNotEmpty
        ? PersonaBuilderStep.nameEntered
        : PersonaBuilderStep.nameInput;

    emit(
      state.copyWith(
        persona: updatedPersona,
        step: newStep,
        status: PersonaBuilderStatus.success,
      ),
    );
  }

  void _onContinuePressed(
    PersonaBuilderContinuePressed event,
    Emitter<PersonaBuilderState> emit,
  ) {
    switch (state.step) {
      case PersonaBuilderStep.nameEntered:
        // Move to category selection
        emit(
          state.copyWith(
            step: PersonaBuilderStep.categorySelection,
            status: PersonaBuilderStatus.success,
          ),
        );
        // Load categories
        add(const PersonaBuilderLoadCategories());
        break;
      case PersonaBuilderStep.categorySelected:
        // Create persona
        add(const PersonaBuilderCreatePressed());
        break;
      default:
        break;
    }
  }

  void _onBackPressed(
    PersonaBuilderBackPressed event,
    Emitter<PersonaBuilderState> emit,
  ) {
    switch (state.step) {
      case PersonaBuilderStep.categorySelection:
      case PersonaBuilderStep.categorySelected:
        // Go back to name step
        final step = state.persona.hasTitle
            ? PersonaBuilderStep.nameEntered
            : PersonaBuilderStep.nameInput;
        emit(state.copyWith(step: step, status: PersonaBuilderStatus.success));
        break;
      default:
        break;
    }
  }

  void _onCategorySelected(
    PersonaBuilderCategorySelected event,
    Emitter<PersonaBuilderState> emit,
  ) {
    final updatedPersona = state.persona.copyWith(category: event.category);

    emit(
      state.copyWith(
        persona: updatedPersona,
        step: PersonaBuilderStep.categorySelected,
        status: PersonaBuilderStatus.success,
      ),
    );
  }

  Future<void> _onCreatePressed(
    PersonaBuilderCreatePressed event,
    Emitter<PersonaBuilderState> emit,
  ) async {
    emit(state.copyWith(status: PersonaBuilderStatus.creating));

    final result = await createPersonaUseCase(
      CreatePersonaParams(
        title: state.persona.title ?? '',
        category: state.persona.category ?? '',
        traits: state.traits,
      ),
    );

    await result.fold(
      (failure) async {
        emit(
          state.copyWith(
            status: PersonaBuilderStatus.error,
            errorMessage: failure.message,
          ),
        );
      },
      (_) async {
        // Persona created successfully, delete the draft if it exists
        if (state.draftId != null) {
          await deleteDraftUseCase(DeleteDraftParams(id: state.draftId!));
        }
        emit(state.copyWith(status: PersonaBuilderStatus.created));
      },
    );
  }

  Future<void> _onLoadCategories(
    PersonaBuilderLoadCategories event,
    Emitter<PersonaBuilderState> emit,
  ) async {
    emit(state.copyWith(status: PersonaBuilderStatus.loading));

    final result = await getPersonaCategoryUseCase(NoParams());

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: PersonaBuilderStatus.error,
          errorMessage: failure.message,
          availableCategories: PersonaBuilderConstants.defaultCategories,
        ),
      ),
      (categories) {
        return emit(
          state.copyWith(
            status: PersonaBuilderStatus.success,
            availableCategories: categories,
          ),
        );
      },
    );
  }

  void _onReset(PersonaBuilderReset event, Emitter<PersonaBuilderState> emit) {
    emit(const PersonaBuilderInitial());
  }

  Future<void> _onLoadTraits(
    PersonaBuilderLoadTraits event,
    Emitter<PersonaBuilderState> emit,
  ) async {
    emit(state.copyWith(status: PersonaBuilderStatus.loading));

    final result = await getDefaultTraitsUseCase(NoParams());

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: PersonaBuilderStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (traits) => emit(
        state.copyWith(
          traits: traits,
          status: PersonaBuilderStatus.success,
        ),
      ),
    );
  }

  void _onTraitChanged(
    PersonaBuilderTraitChanged event,
    Emitter<PersonaBuilderState> emit,
  ) {
    final updatedTraits = state.traits.map((trait) {
      if (trait.keyLeft == event.traitKey) {
        trait.value = event.value;
        return trait;
      }
      return trait;
    }).toList();

    emit(state.copyWith(traits: updatedTraits));
  }

  void _onTraitAdded(
    PersonaBuilderTraitAdded event,
    Emitter<PersonaBuilderState> emit,
  ) {
    // Check if trait already exists to avoid duplicates
    final existingTraitIndex = state.traits.indexWhere(
      (trait) => trait.keyLeft == event.trait.keyLeft,
    );

    List<TraitModel> updatedTraits;
    if (existingTraitIndex != -1) {
      // Update existing trait
      updatedTraits = List.from(state.traits);
      updatedTraits[existingTraitIndex] = event.trait;
    } else {
      // Check if we already have 10 traits (maximum limit)
      if (state.traits.length >= 10) {
        // Don't add more traits if we already have 10
        return;
      }
      // Add new trait
      updatedTraits = [...state.traits, event.trait];
    }

    emit(state.copyWith(traits: updatedTraits));
  }

  void _onTraitDeleted(
    PersonaBuilderTraitDeleted event,
    Emitter<PersonaBuilderState> emit,
  ) {
    // Remove the trait with the specified key
    final updatedTraits = state.traits
        .where((trait) => trait.keyLeft != event.traitKey)
        .toList();

    emit(state.copyWith(traits: updatedTraits));
  }

  void _onCategoryChanged(
    PersonaBuilderCategoryChanged event,
    Emitter<PersonaBuilderState> emit,
  ) {
    final updatedPersona = state.persona.copyWith(category: event.category);
    emit(state.copyWith(persona: updatedPersona));
  }
}
