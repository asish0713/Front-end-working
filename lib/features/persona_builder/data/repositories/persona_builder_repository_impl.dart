import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/data/base/base_repository.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/platform/network_info.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/dashboard/data/datasources/dashboard_local_data_source.dart';
import 'package:sona_mobile/features/dashboard/data/models/persona_model.dart';
import 'package:sona_mobile/features/dashboard/domain/usecases/get_cached_persona_categories_use_case.dart';
import 'package:sona_mobile/features/dashboard/domain/usecases/get_cached_personas_usecase.dart';
import 'package:sona_mobile/features/persona_builder/core/constants/persona_builder_constants.dart';
import 'package:sona_mobile/features/persona_builder/core/constants/persona_traits_constants.dart';
import 'package:sona_mobile/features/persona_builder/data/datasources/persona_builder_remote_data_source.dart';
import 'package:sona_mobile/features/persona_builder/data/models/create_persona_request_model.dart';
import 'package:sona_mobile/features/persona_builder/domain/entities/persona_builder_entity.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/trait_slider.dart';
import 'package:sona_mobile/features/persona_builder/domain/repositories/persona_builder_repository.dart';

class PersonaBuilderRepositoryImpl extends BaseRepository
    implements PersonaBuilderRepository {
  PersonaBuilderRepositoryImpl({
    required this.getCachedPersonaCategoriesUseCase,
    required this.getCachedPersonasUseCase,
    required this.dashboardLocalDataSource,
    required this.remoteDataSource,
    required NetworkInfo networkInfo,
  }) : super(networkInfo);

  final GetCachedPersonaCategoriesUseCase getCachedPersonaCategoriesUseCase;
  final GetCachedPersonasUseCase getCachedPersonasUseCase;
  final DashboardLocalDataSource dashboardLocalDataSource;
  final PersonaBuilderRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, void>> createPersona(
    String title,
    String category,
    List<TraitModel> traits,
  ) async {
    return safeNetworkCall(() async {
      // Convert traits to API format
      final traitsRequest = traits.map(
        (trait) {
          // Convert slider value (0.0-1.0) to API value (1-100)
          final apiValue = (trait.value * 99) + 1;

          return TraitRequestModel(
            trait: '${trait.left} - ${trait.right}',
            value: apiValue.round(),
          );
        },
      ).toList();

      // Create API request
      final request = CreatePersonaRequestModel(
        title: title,
        category: category,
        traits: traitsRequest,
      );

      // Call API and get response
      final response = await remoteDataSource.createPersona(request);

      // Convert response to DashboardPersonaModel and cache
      await _cacheNewPersona(response.data);
    });
  }

  @override
  Future<Either<Failure, List<String>>> getAvailableCategories() async {
    try {
      // Get categories from cached personas in dashboard
      final result = await getCachedPersonaCategoriesUseCase(NoParams());

      return result.fold(
        (failure) {
          // If failed to get cached categories, return default ones
          return Right(PersonaBuilderConstants.defaultCategories);
        },
        (categories) {
          // Categories are already List<String> from cache
          if (categories.isEmpty) {
            return Right(PersonaBuilderConstants.defaultCategories);
          }

          final sortedCategories = categories.toList()..sort();
          return Right(
            sortedCategories.where((c) => c.isValidForPersonaBuilder).toList(),
          );
        },
      );
    } on Exception catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<TraitModel>>> getDefaultTraits() async {
    try {
      return Right(PersonaTraitsConstants.defaultTraits);
    } on Exception catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> validatePersona(
    PersonaBuilderEntity persona,
  ) async {
    try {
      // Validate persona data
      if (!persona.hasTitle) {
        throw Exception('Persona title is required');
      }

      if (!persona.hasCategory) {
        throw Exception('Persona category is required');
      }

      return const Right(true);
    } on Exception catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  /// Cache new persona to dashboard local storage
  Future<void> _cacheNewPersona(PersonaDataModel personaData) async {
    try {
      // Get current cached personas
      final result = await getCachedPersonasUseCase(
        const GetCachedPersonasParams(),
      );

      await result.fold(
        (failure) async {
          // If failed to get cached personas, just ignore caching
          return;
        },
        (personas) async {
          // Convert traits array to JSON string for dashboard format
          final traitsJson = jsonEncode(
            personaData.traits
                .map(
                  (trait) => {
                    'trait': trait.trait,
                    'value': trait.value,
                    '_id': trait.id,
                  },
                )
                .toList(),
          );

          // Create DashboardPersonaModel
          final dashboardPersona = DashboardPersonaModel(
            id: personaData.id,
            title: personaData.title,
            value: traitsJson, // Convert traits to JSON string
            category: personaData.category,
            isDefault: personaData.isDefault,
            isDeleted: personaData.isDeleted,
            isEnabled: personaData.isEnabled,
            deletedAt: personaData.deletedAt,
            createdAt: personaData.createdAt,
            updatedAt: personaData.updatedAt,
          );

          // Add to existing personas and cache
          final updatedPersonas = [
            ...personas.map(
              (p) => DashboardPersonaModel(
                id: p.id,
                title: p.title,
                value: p.value,
                category: p.category,
                isDefault: p.isDefault,
                isDeleted: p.isDeleted,
                isEnabled: p.isEnabled,
                deletedAt: p.deletedAt,
                createdAt: p.createdAt,
                updatedAt: p.updatedAt,
              ),
            ),
            dashboardPersona,
          ];

          // Cache updated personas to dashboard local storage
          await dashboardLocalDataSource.cachePersonas(updatedPersonas);
        },
      );
    } on Exception {
      // Ignore caching errors, don't fail the main operation
    }
  }
}
