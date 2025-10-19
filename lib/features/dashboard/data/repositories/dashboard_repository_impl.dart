import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/data/base/base_repository.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/platform/network_info.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/dashboard_response_entity.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/tone_entity.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/persona_entity.dart';
import 'package:sona_mobile/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:sona_mobile/features/dashboard/data/datasources/dashboard_remote_data_source.dart';
import 'package:sona_mobile/features/dashboard/data/datasources/dashboard_local_data_source.dart';
import 'package:sona_mobile/features/dashboard/data/models/tone_model.dart';
import 'package:sona_mobile/features/dashboard/data/models/persona_model.dart';

class DashboardRepositoryImpl extends BaseRepository
    implements DashboardRepository {
  final DashboardRemoteDataSource remoteDataSource;
  final DashboardLocalDataSource localDataSource;

  DashboardRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required NetworkInfo networkInfo,
  }) : super(networkInfo);

  @override
  Future<Either<Failure, DashboardResponseEntity>>
  fetchTonesAndPersonas() async {
    return safeNetworkCall(() async {
      final response = await remoteDataSource.fetchTonesAndPersonas();

      // Cache the data locally - convert entities back to models for caching
      final toneModels = response.data.tones
          .map(
            (tone) => DashboardToneModel(
              id: tone.id,
              title: tone.title,
              value: tone.value,
              category: tone.category,
              isDefault: tone.isDefault,
              isDeleted: tone.isDeleted,
              isEnabled: tone.isEnabled,
              deletedAt: tone.deletedAt,
              createdAt: tone.createdAt,
              updatedAt: tone.updatedAt,
            ),
          )
          .toList();

      final personaModels = response.data.personas
          .map(
            (persona) => DashboardPersonaModel(
              id: persona.id,
              title: persona.title,
              value: persona.value,
              category: persona.category,
              isDefault: persona.isDefault,
              isDeleted: persona.isDeleted,
              isEnabled: persona.isEnabled,
              deletedAt: persona.deletedAt,
              createdAt: persona.createdAt,
              updatedAt: persona.updatedAt,
            ),
          )
          .toList();

      await localDataSource.cacheTones(toneModels);
      await localDataSource.cachePersonas(personaModels);
      final allCategories = <String>{};
      final personaCategories = <String>{};
      final toneCategories = <String>{};

      // Extract categories from tones
      for (final tone in response.data.tones) {
        if (tone.category.isNotEmpty) {
          final formattedCategory = _capitalizeFirstLetter(
            tone.category.toLowerCase(),
          );
          allCategories.add(formattedCategory);
          toneCategories.add(formattedCategory);
        }
      }

      // Extract categories from personas
      for (final persona in response.data.personas) {
        if (persona.category.isNotEmpty) {
          final formattedCategory = _capitalizeFirstLetter(
            persona.category.toLowerCase(),
          );
          allCategories.add(formattedCategory);
          personaCategories.add(formattedCategory);
        }
      }
      final cachedCategories = await localDataSource.getCachedCategories();
      if (cachedCategories.isEmpty ||
          cachedCategories.length < allCategories.length) {
        // Extract and cache categories separately

        // Cache categories if any found
        if (allCategories.isNotEmpty) {
          await localDataSource.cacheCategories(allCategories.toList());
        }

        // Cache persona categories separately
        if (personaCategories.isNotEmpty) {
          await localDataSource.cachePersonaCategories(
            personaCategories.toList(),
          );
        }

        // Cache tone categories separately
        if (toneCategories.isNotEmpty) {
          await localDataSource.cacheToneCategories(toneCategories.toList());
        }
      }

      return response;
    });
  }

  @override
  Future<Either<Failure, List<ToneEntity>>> getCachedTones() async {
    return safeLocalCall(() async {
      final tones = await localDataSource.getCachedTones();
      return tones.map((tone) => tone.toEntity()).toList();
    });
  }

  @override
  Future<Either<Failure, List<PersonaEntity>>> getCachedPersonas() async {
    return safeLocalCall(() async {
      final personas = await localDataSource.getCachedPersonas();
      return personas.map((persona) => persona.toEntity()).toList();
    });
  }

  @override
  Future<Either<Failure, void>> cacheCategories(List<String> categories) async {
    return safeLocalCall(() async {
      await localDataSource.cacheCategories(categories);
    });
  }

  @override
  Future<Either<Failure, List<String>>> getCachedCategories() async {
    return safeLocalCall(() async {
      return localDataSource.getCachedCategories();
    });
  }

  @override
  Future<Either<Failure, List<String>>> getCachedPersonaCategories() async {
    return safeLocalCall(() async {
      return localDataSource.getCachedPersonaCategories();
    });
  }

  @override
  Future<Either<Failure, List<String>>> getCachedToneCategories() async {
    return safeLocalCall(() async {
      return localDataSource.getCachedToneCategories();
    });
  }

  @override
  Future<Either<Failure, void>> cacheTones(List<ToneEntity> tones) async {
    return safeLocalCall(() async {
      final toneModels = tones
          .map(
            (tone) => DashboardToneModel(
              id: tone.id,
              title: tone.title,
              value: tone.value,
              category: tone.category,
              isDefault: tone.isDefault,
              isDeleted: tone.isDeleted,
              isEnabled: tone.isEnabled,
              deletedAt: tone.deletedAt,
              createdAt: tone.createdAt,
              updatedAt: tone.updatedAt,
            ),
          )
          .toList();

      await localDataSource.cacheTones(toneModels);
    });
  }

  @override
  Future<Either<Failure, void>> cachePersonas(
    List<PersonaEntity> personas,
  ) async {
    return safeLocalCall(() async {
      final personaModels = personas
          .map(
            (persona) => DashboardPersonaModel(
              id: persona.id,
              title: persona.title,
              value: persona.value,
              category: persona.category,
              isDefault: persona.isDefault,
              isDeleted: persona.isDeleted,
              isEnabled: persona.isEnabled,
              deletedAt: persona.deletedAt,
              createdAt: persona.createdAt,
              updatedAt: persona.updatedAt,
            ),
          )
          .toList();

      await localDataSource.cachePersonas(personaModels);
    });
  }

  @override
  Future<Either<Failure, void>> clearCache() async {
    return safeLocalCall(() async {
      await localDataSource.clearCache();
    });
  }

  @override
  Future<Either<Failure, ToneEntity>> toggleTone(
    String toneId,
    bool isEnabled,
  ) async {
    return safeNetworkCall(() async {
      // API call returns message only
      await remoteDataSource.toggleTone(toneId, isEnabled);

      // Update local cache manually
      final cachedTones = await localDataSource.getCachedTones();
      final updatedTones = cachedTones.map((tone) {
        if (tone.id == toneId) {
          return DashboardToneModel(
            id: tone.id,
            title: tone.title,
            value: tone.value,
            category: tone.category,
            isDefault: tone.isDefault,
            isDeleted: tone.isDeleted,
            isEnabled: isEnabled,
            deletedAt: tone.deletedAt,
            createdAt: tone.createdAt,
            updatedAt: DateTime.now(),
          );
        }
        return tone;
      }).toList();

      await localDataSource.cacheTones(updatedTones);

      // Return the updated tone entity
      final updatedTone = updatedTones.firstWhere((tone) => tone.id == toneId);
      return updatedTone.toEntity();
    });
  }

  @override
  Future<Either<Failure, PersonaEntity>> togglePersona(
    String personaId,
    bool isEnabled,
  ) async {
    return safeNetworkCall(() async {
      // API call returns message only
      await remoteDataSource.togglePersona(personaId, isEnabled);

      // Update local cache manually
      final cachedPersonas = await localDataSource.getCachedPersonas();
      final updatedPersonas = cachedPersonas.map((persona) {
        if (persona.id == personaId) {
          return DashboardPersonaModel(
            id: persona.id,
            title: persona.title,
            value: persona.value,
            category: persona.category,
            isDefault: persona.isDefault,
            isDeleted: persona.isDeleted,
            isEnabled: isEnabled,
            deletedAt: persona.deletedAt,
            createdAt: persona.createdAt,
            updatedAt: DateTime.now(),
          );
        }
        return persona;
      }).toList();

      await localDataSource.cachePersonas(updatedPersonas);

      // Return the updated persona entity
      final updatedPersona = updatedPersonas.firstWhere(
        (persona) => persona.id == personaId,
      );
      return updatedPersona.toEntity();
    });
  }

  @override
  Future<Either<Failure, void>> deleteTone(String toneId) async {
    return safeNetworkCall(() async {
      // API call to delete tone
      await remoteDataSource.deleteTone(toneId);

      // Remove from local cache
      await localDataSource.deleteTone(toneId);
    });
  }

  @override
  Future<Either<Failure, void>> deletePersona(String personaId) async {
    return safeNetworkCall(() async {
      // API call to delete persona
      await remoteDataSource.deletePersona(personaId);

      // Update local cache - mark as deleted instead of removing
      final cachedPersonas = await localDataSource.getCachedPersonas();
      final updatedPersonas = cachedPersonas.map((persona) {
        if (persona.id == personaId) {
          return DashboardPersonaModel(
            id: persona.id,
            title: persona.title,
            value: persona.value,
            category: persona.category,
            isDefault: persona.isDefault,
            isDeleted: true, // Mark as deleted
            isEnabled: persona.isEnabled,
            deletedAt: DateTime.now(),
            createdAt: persona.createdAt,
            updatedAt: persona.updatedAt,
          );
        }
        return persona;
      }).toList();

      await localDataSource.cachePersonas(updatedPersonas);
    });
  }

  @override
  Future<Either<Failure, void>> deletePersonaRemote(String personaId) async {
    return safeNetworkCall(() async {
      // Only API call to delete persona, no local cache update
      await remoteDataSource.deletePersona(personaId);
    });
  }

  /// Helper method to capitalize first letter of a string
  String _capitalizeFirstLetter(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }
}
