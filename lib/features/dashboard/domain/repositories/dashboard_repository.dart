import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/dashboard_response_entity.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/tone_entity.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/persona_entity.dart';

abstract class DashboardRepository {
  /// Fetch tones and personas from remote API
  Future<Either<Failure, DashboardResponseEntity>> fetchTonesAndPersonas();

  /// Get cached tones from local storage
  Future<Either<Failure, List<ToneEntity>>> getCachedTones();

  /// Get cached personas from local storage
  Future<Either<Failure, List<PersonaEntity>>> getCachedPersonas();

  /// Cache categories to local storage
  Future<Either<Failure, void>> cacheCategories(List<String> categories);

  /// Get cached categories from local storage
  Future<Either<Failure, List<String>>> getCachedCategories();

  /// Get cached persona categories from local storage
  Future<Either<Failure, List<String>>> getCachedPersonaCategories();

  /// Get cached tone categories from local storage
  Future<Either<Failure, List<String>>> getCachedToneCategories();

  /// Cache tones to local storage
  Future<Either<Failure, void>> cacheTones(List<ToneEntity> tones);

  /// Cache personas to local storage
  Future<Either<Failure, void>> cachePersonas(List<PersonaEntity> personas);

  /// Clear all cached data
  Future<Either<Failure, void>> clearCache();

  /// Toggle tone status (enable/disable)
  Future<Either<Failure, ToneEntity>> toggleTone(String toneId, bool isEnabled);

  /// Toggle persona status (enable/disable)
  Future<Either<Failure, PersonaEntity>> togglePersona(
    String personaId,
    bool isEnabled,
  );

  /// Delete tone
  Future<Either<Failure, void>> deleteTone(String toneId);

  /// Delete persona (includes local cache update)
  Future<Either<Failure, void>> deletePersona(String personaId);

  /// Delete persona from remote API only (no local cache update)
  Future<Either<Failure, void>> deletePersonaRemote(String personaId);
}
