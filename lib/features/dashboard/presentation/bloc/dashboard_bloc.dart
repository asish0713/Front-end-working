import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sona_mobile/core/presentation/base/base_bloc.dart';
import 'package:sona_mobile/core/presentation/base/base_state.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/dashboard/core/constants/dashboard_constants.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/dashboard_item_entity.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/persona_entity.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/tone_entity.dart';
import 'package:sona_mobile/features/dashboard/domain/usecases/delete_persona_usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/usecases/delete_tone_usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/usecases/fetch_tones_and_personas_usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/usecases/get_cached_categories_use_case.dart';
import 'package:sona_mobile/features/dashboard/domain/usecases/get_cached_personas_usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/usecases/get_cached_tones_usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/usecases/toggle_persona_usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/usecases/toggle_tone_usecase.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends BaseBloc<DashboardEvent, DashboardState> {
  // Debounce timers for API calls - keyed by itemId
  final Map<String, Timer> _debounceTimers = {};
  static const Duration _debounceDuration = Duration(milliseconds: 300);

  DashboardBloc({
    required this.fetchTonesAndPersonasUseCase,
    required this.getCachedTonesUseCase,
    required this.getCachedPersonasUseCase,
    required this.getCachedCategoriesUseCase,
    required this.toggleToneUseCase,
    required this.togglePersonaUseCase,
    required this.deleteToneUseCase,
    required this.deletePersonaUseCase,
  }) : super(DashboardInitial()) {
    on<FetchDashboardDataEvent>(_onFetchDashboardData);
    on<LoadCachedDataEvent>(_onLoadCachedData);
    on<SelectCategoryEvent>(_onSelectCategory);
    on<RefreshDashboardEvent>(_onRefreshDashboard);
    on<ToggleItemEvent>(_onToggleItem);

    on<ToggleItemApiEvent>(_onToggleItemApi);
    on<DeleteItemEvent>(_onDeleteItem);
  }
  final FetchTonesAndPersonasUseCase fetchTonesAndPersonasUseCase;
  final GetCachedTonesUseCase getCachedTonesUseCase;
  final GetCachedPersonasUseCase getCachedPersonasUseCase;
  final GetCachedCategoriesUseCase getCachedCategoriesUseCase;
  final ToggleToneUseCase toggleToneUseCase;
  final TogglePersonaUseCase togglePersonaUseCase;
  final DeleteToneUseCase deleteToneUseCase;
  final DeletePersonaUseCase deletePersonaUseCase;

  @override
  Future<void> close() {
    // Cancel all pending debounce timers
    for (final timer in _debounceTimers.values) {
      timer.cancel();
    }
    _debounceTimers.clear();
    return super.close();
  }

  Future<void> _onFetchDashboardData(
    FetchDashboardDataEvent event,
    Emitter<DashboardState> emit,
  ) async {
    // Determine the initial category to use
    var initialCategory = state.selectedCategory;
    if (event.initialCategory != null && event.initialCategory!.isNotEmpty) {
      // Validate that the category exists in available categories
      // For now, we'll set it and validate later when data is loaded
      initialCategory = event.initialCategory!;
    }

    emit(
      DashboardLoading(
        tones: state.tones,
        personas: state.personas,
        selectedCategory: initialCategory,
        categories: state.categories,
      ),
    );

    final result = await fetchTonesAndPersonasUseCase(NoParams());

    await result.fold(
      (failure) async => emit(
        DashboardError(
          tones: [],
          personas: state.personas,
          selectedCategory: initialCategory,
          categories: state.categories,
          message: failure.message,
        ),
      ),
      (response) async {
        final updatedCategories = await _getUpdatedCategories(
          response.data.tones,
          response.data.personas,
        );

        // Validate the initial category against available categories
        var validatedCategory = initialCategory;
        if (!updatedCategories.contains(initialCategory)) {
          validatedCategory = DashboardConstants.defaultSelectedCategory;
        }

        final newState = DashboardLoaded(
          tones: [],
          personas: response.data.personas,
          selectedCategory: validatedCategory,
          categories: updatedCategories,
        );
        emit(newState);
      },
    );
  }

  Future<void> _onLoadCachedData(
    LoadCachedDataEvent event,
    Emitter<DashboardState> emit,
  ) async {
    emit(
      DashboardLoading(
        tones: state.tones,
        personas: state.personas,
        selectedCategory: state.selectedCategory,
        categories: state.categories,
      ),
    );

    final tonesResult = await getCachedTonesUseCase(NoParams());
    final personasResult = await getCachedPersonasUseCase(
      const GetCachedPersonasParams(isDeleted: false),
    );

    if (tonesResult.isLeft() || personasResult.isLeft()) {
      emit(
        DashboardError(
          tones: state.tones,
          personas: state.personas,
          selectedCategory: state.selectedCategory,
          categories: state.categories,
          message: 'Failed to load cached data',
        ),
      );
      return;
    }

    final tones = tonesResult.getOrElse(() => []);
    final personas = personasResult.getOrElse(() => []);

    final updatedCategories = await _getUpdatedCategories(tones, personas);

    emit(
      DashboardLoaded(
        tones: [],
        personas: personas,
        selectedCategory: state.selectedCategory,
        categories: updatedCategories,
      ),
    );
  }

  void _onSelectCategory(
    SelectCategoryEvent event,
    Emitter<DashboardState> emit,
  ) {
    if (state is DashboardLoaded) {
      emit(
        DashboardLoaded(
          tones: state.tones,
          personas: state.personas,
          selectedCategory: event.category,
          categories: state.categories,
          loadingItemIds: state.loadingItemIds,
        ),
      );
    }
  }

  Future<void> _onRefreshDashboard(
    RefreshDashboardEvent event,
    Emitter<DashboardState> emit,
  ) async {
    // Keep current selected category when refreshing
    final initialCategory = state.selectedCategory;

    emit(
      DashboardLoading(
        tones: state.tones,
        personas: state.personas,
        selectedCategory: initialCategory,
        categories: state.categories,
      ),
    );

    final result = await fetchTonesAndPersonasUseCase(NoParams());

    await result.fold(
      (failure) async => emit(
        DashboardError(
          tones: state.tones,
          personas: state.personas,
          selectedCategory: initialCategory,
          categories: state.categories,
          message: failure.message,
        ),
      ),
      (response) async {
        final updatedCategories = await _getUpdatedCategories(
          response.data.tones,
          response.data.personas,
        );

        // Validate the initial category against available categories
        var validatedCategory = initialCategory;
        if (!updatedCategories.contains(initialCategory)) {
          validatedCategory = DashboardConstants.defaultSelectedCategory;
        }

        final newState = DashboardLoaded(
          tones: [],
          personas: response.data.personas,
          selectedCategory: validatedCategory,
          categories: updatedCategories,
        );
        emit(newState);
      },
    );
  }

  Future<List<String>> _getUpdatedCategories(
    List<ToneEntity> tones,
    List<PersonaEntity> personas,
  ) async {
    // Try to get cached categories first
    final cachedCategoriesResult = await getCachedCategoriesUseCase(NoParams());

    return cachedCategoriesResult.fold(
      (failure) {
        // Fallback: calculate from current items if cache fails
        final allItems = <DashboardItemEntity>[...tones, ...personas];
        final categorySet = <String>{DashboardCategory.all.value};

        for (final item in allItems) {
          if (item.isEnabled && !item.isDeleted) {
            categorySet.add(item.category);
          }
        }

        return categorySet.toList()..sort();
      },
      (cachedCategories) {
        // Use cached categories and ensure 'All' is included, exclude 'other'
        final categorySet = <String>{DashboardCategory.all.value};

        // Filter out 'other' category
        final filteredCategories = cachedCategories.where(
          (category) => category.toLowerCase() != DashboardCategory.other.value,
        );

        print('Cached categories: $cachedCategories');

        categorySet.addAll(filteredCategories);
        return categorySet.toList()..sort();
      },
    );
  }

  Future<void> _onToggleItem(
    ToggleItemEvent event,
    Emitter<DashboardState> emit,
  ) async {
    if (state is! DashboardLoaded) return;

    final currentState = state as DashboardLoaded;

    // 1. Update state optimistically for immediate UI feedback
    DashboardState optimisticState;
    if (event.isTone) {
      final updatedTones = currentState.tones.map((tone) {
        if (tone.id == event.itemId) {
          return ToneEntity(
            id: tone.id,
            title: tone.title,
            value: tone.value,
            category: tone.category,
            isDefault: tone.isDefault,
            isDeleted: tone.isDeleted,
            isEnabled: event.isEnabled,
            deletedAt: tone.deletedAt,
            createdAt: tone.createdAt,
            updatedAt: tone.updatedAt,
          );
        }
        return tone;
      }).toList();

      optimisticState = currentState.copyWith(tones: updatedTones);
    } else {
      final updatedPersonas = currentState.personas.map((persona) {
        if (persona.id == event.itemId) {
          return PersonaEntity(
            id: persona.id,
            title: persona.title,
            value: persona.value,
            category: persona.category,
            isDefault: persona.isDefault,
            isDeleted: persona.isDeleted,
            isEnabled: event.isEnabled,
            deletedAt: persona.deletedAt,
            createdAt: persona.createdAt,
            updatedAt: persona.updatedAt,
          );
        }
        return persona;
      }).toList();

      optimisticState = currentState.copyWith(personas: updatedPersonas);
    }

    emit(optimisticState);

    // 2. Cancel any existing debounce timer for this item
    _debounceTimers[event.itemId]?.cancel();

    // 3. Start new debounce timer for API call
    _debounceTimers[event.itemId] = Timer(_debounceDuration, () {
      // Remove timer from map when it executes
      _debounceTimers.remove(event.itemId);

      // Trigger API call
      add(
        ToggleItemApiEvent(
          itemId: event.itemId,
          isEnabled: event.isEnabled,
          isTone: event.isTone,
        ),
      );
    });
  }

  /// Handle debounced API call (after optimistic update)
  Future<void> _onToggleItemApi(
    ToggleItemApiEvent event,
    Emitter<DashboardState> emit,
  ) async {
    if (state is! DashboardLoaded) return;

    final currentState = state as DashboardLoaded;

    // Add item to loading list to show loading indicator
    final updatedLoadingIds = List<String>.from(currentState.loadingItemIds)
      ..add(event.itemId);

    emit(currentState.copyWith(loadingItemIds: updatedLoadingIds));

    try {
      if (event.isTone) {
        final result = await toggleToneUseCase(
          ToggleToneParams(toneId: event.itemId, isEnabled: event.isEnabled),
        );

        result.fold(
          (failure) {
            // API failed - revert optimistic state
            final revertedTones = currentState.tones.map((tone) {
              if (tone.id == event.itemId) {
                return ToneEntity(
                  id: tone.id,
                  title: tone.title,
                  value: tone.value,
                  category: tone.category,
                  isDefault: tone.isDefault,
                  isDeleted: tone.isDeleted,
                  isEnabled: !event.isEnabled, // Revert to original state
                  deletedAt: tone.deletedAt,
                  createdAt: tone.createdAt,
                  updatedAt: tone.updatedAt,
                );
              }
              return tone;
            }).toList();

            final updatedLoadingIds = List<String>.from(
              (state as DashboardLoaded).loadingItemIds,
            )..remove(event.itemId);

            emit(
              (state as DashboardLoaded).copyWith(
                status: DashboardStatus.failure,
                message: 'Failed to toggle tone: ${failure.message}',
                tones: revertedTones,
                loadingItemIds: updatedLoadingIds,
              ),
            );
          },
          (_) {
            // API success - just remove from loading (state already updated optimistically)
            final updatedLoadingIds = List<String>.from(
              (state as DashboardLoaded).loadingItemIds,
            )..remove(event.itemId);

            emit(
              (state as DashboardLoaded).copyWith(
                status: DashboardStatus.success,
                loadingItemIds: updatedLoadingIds,
                message:
                    'Tone ${event.isEnabled ? 'enabled' : 'disabled'} successfully',
              ),
            );
          },
        );
      } else {
        final result = await togglePersonaUseCase(
          TogglePersonaParams(
            personaId: event.itemId,
            isEnabled: event.isEnabled,
          ),
        );

        result.fold(
          (failure) {
            // API failed - revert optimistic state
            final revertedPersonas = currentState.personas.map((persona) {
              if (persona.id == event.itemId) {
                return PersonaEntity(
                  id: persona.id,
                  title: persona.title,
                  value: persona.value,
                  category: persona.category,
                  isDefault: persona.isDefault,
                  isDeleted: persona.isDeleted,
                  isEnabled: !event.isEnabled, // Revert to original state
                  deletedAt: persona.deletedAt,
                  createdAt: persona.createdAt,
                  updatedAt: persona.updatedAt,
                );
              }
              return persona;
            }).toList();

            final updatedLoadingIds = List<String>.from(
              (state as DashboardLoaded).loadingItemIds,
            )..remove(event.itemId);

            emit(
              (state as DashboardLoaded).copyWith(
                status: DashboardStatus.failure,
                message: 'Failed to toggle persona: ${failure.message}',
                personas: revertedPersonas,
                loadingItemIds: updatedLoadingIds,
              ),
            );
          },
          (_) {
            // API success - just remove from loading
            final updatedLoadingIds = List<String>.from(
              (state as DashboardLoaded).loadingItemIds,
            )..remove(event.itemId);

            emit(
              (state as DashboardLoaded).copyWith(
                status: DashboardStatus.success,
                loadingItemIds: updatedLoadingIds,
                message:
                    'Persona ${event.isEnabled ? 'enabled' : 'disabled'} successfully',
              ),
            );
          },
        );
      }
    } catch (e) {
      // Handle unexpected errors - revert optimistic state
      if (event.isTone) {
        final revertedTones = currentState.tones.map((tone) {
          if (tone.id == event.itemId) {
            return ToneEntity(
              id: tone.id,
              title: tone.title,
              value: tone.value,
              category: tone.category,
              isDefault: tone.isDefault,
              isDeleted: tone.isDeleted,
              isEnabled: !event.isEnabled, // Revert to original state
              deletedAt: tone.deletedAt,
              createdAt: tone.createdAt,
              updatedAt: tone.updatedAt,
            );
          }
          return tone;
        }).toList();

        final updatedLoadingIds = List<String>.from(
          (state as DashboardLoaded).loadingItemIds,
        )..remove(event.itemId);

        emit(
          (state as DashboardLoaded).copyWith(
            status: DashboardStatus.failure,
            message: 'Failed to toggle tone: ${e.toString()}',
            tones: revertedTones,
            loadingItemIds: updatedLoadingIds,
          ),
        );
      } else {
        final revertedPersonas = currentState.personas.map((persona) {
          if (persona.id == event.itemId) {
            return PersonaEntity(
              id: persona.id,
              title: persona.title,
              value: persona.value,
              category: persona.category,
              isDefault: persona.isDefault,
              isDeleted: persona.isDeleted,
              isEnabled: !event.isEnabled, // Revert to original state
              deletedAt: persona.deletedAt,
              createdAt: persona.createdAt,
              updatedAt: persona.updatedAt,
            );
          }
          return persona;
        }).toList();

        final updatedLoadingIds = List<String>.from(
          (state as DashboardLoaded).loadingItemIds,
        )..remove(event.itemId);

        emit(
          (state as DashboardLoaded).copyWith(
            status: DashboardStatus.failure,
            message: 'Failed to toggle persona: ${e.toString()}',
            personas: revertedPersonas,
            loadingItemIds: updatedLoadingIds,
          ),
        );
      }
    }
  }

  Future<void> _onDeleteItem(
    DeleteItemEvent event,
    Emitter<DashboardState> emit,
  ) async {
    if (state is! DashboardLoaded) return;

    final currentState = state as DashboardLoaded;

    try {
      // Add item to deleting list for delete animation
      final updatedDeletingIds = List<String>.from(currentState.deletingItemIds)
        ..add(event.itemId);

      emit(currentState.copyWith(deletingItemIds: updatedDeletingIds));

      // Call delete API
      if (event.isTone) {
        final result = await deleteToneUseCase(
          DeleteToneParams(toneId: event.itemId),
        );

        result.fold(
          (failure) {
            // Remove from deleting and show error
            final updatedDeletingIds = List<String>.from(
              (state as DashboardLoaded).deletingItemIds,
            )..remove(event.itemId);

            emit(
              (state as DashboardLoaded).copyWith(
                status: DashboardStatus.failure,
                message: failure.message,
                deletingItemIds: updatedDeletingIds,
              ),
            );
          },
          (_) {
            // Remove item from local state
            final updatedTones = currentState.tones
                .where((tone) => tone.id != event.itemId)
                .toList();

            final updatedDeletingIds = List<String>.from(
              (state as DashboardLoaded).deletingItemIds,
            )..remove(event.itemId);

            emit(
              (state as DashboardLoaded).copyWith(
                status: DashboardStatus.success,
                tones: updatedTones,
                deletingItemIds: updatedDeletingIds,
                message: 'Tone deleted successfully',
              ),
            );
          },
        );
      } else {
        final result = await deletePersonaUseCase(
          DeletePersonaParams(personaId: event.itemId),
        );

        result.fold(
          (failure) {
            // Remove from deleting and show error
            final updatedDeletingIds = List<String>.from(
              (state as DashboardLoaded).deletingItemIds,
            )..remove(event.itemId);

            emit(
              (state as DashboardLoaded).copyWith(
                status: DashboardStatus.failure,
                message: failure.message,
                deletingItemIds: updatedDeletingIds,
              ),
            );
          },
          (_) {
            // Remove item from local state
            print(currentState.personas.length);
            final updatedPersonas = currentState.personas
                .where((persona) => persona.id != event.itemId)
                .toList();
            print(updatedPersonas.length);

            final updatedDeletingIds = List<String>.from(
              (state as DashboardLoaded).deletingItemIds,
            )..remove(event.itemId);

            emit(
              (state as DashboardLoaded).copyWith(
                status: DashboardStatus.success,
                personas: updatedPersonas,
                deletingItemIds: updatedDeletingIds,
                message: 'Persona deleted successfully',
              ),
            );
          },
        );
      }
    } catch (e) {
      // Remove from deleting and show error
      final updatedDeletingIds = List<String>.from(
        (state as DashboardLoaded).deletingItemIds,
      )..remove(event.itemId);

      emit(
        (state as DashboardLoaded).copyWith(
          status: DashboardStatus.failure,
          message: 'Failed to delete item: ${e.toString()}',
          deletingItemIds: updatedDeletingIds,
        ),
      );
    }
  }
}
