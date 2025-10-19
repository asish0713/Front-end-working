import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/persona_entity.dart';
import 'package:sona_mobile/features/dashboard/domain/repositories/dashboard_repository.dart';

/// Use case for retrieving cached personas from local storage
/// Handles the business logic for getting locally stored personas
/// Returns Either&lt;Failure, List&lt;PersonaEntity&gt;&gt; for error handling
class GetCachedPersonasUseCase
    extends BaseUseCase<List<PersonaEntity>, GetCachedPersonasParams> {
  GetCachedPersonasUseCase({required this.repository}) : super();

  final DashboardRepository repository;

  /// Retrieves cached personas from local storage
  /// Filters personas based on deletion status
  @override
  Future<Either<Failure, List<PersonaEntity>>> call(
    GetCachedPersonasParams params,
  ) async {
    final result = await repository.getCachedPersonas();

    if (result.isLeft()) {
      return result;
    }

    final personas = result.getOrElse(() => []);

    // Filter personas based on isDeleted parameter
    final filteredPersonas = personas.where((persona) {
      return persona.isDeleted == params.isDeleted;
    }).toList();

    return Right(filteredPersonas);
  }
}

class GetCachedPersonasParams extends Equatable {
  final bool isDeleted;

  const GetCachedPersonasParams({this.isDeleted = false});

  @override
  List<Object?> get props => [isDeleted];
}
