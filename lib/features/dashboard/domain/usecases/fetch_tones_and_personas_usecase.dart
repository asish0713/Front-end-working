import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/dashboard_response_entity.dart';
import 'package:sona_mobile/features/dashboard/domain/repositories/dashboard_repository.dart';

/// Use case for fetching tones and personas from the API
/// Handles the business logic for retrieving dashboard data
/// Returns Either&lt;Failure, DashboardResponseEntity&gt; for error handling
class FetchTonesAndPersonasUseCase
    extends BaseUseCase<DashboardResponseEntity, NoParams> {
  final DashboardRepository repository;

  FetchTonesAndPersonasUseCase({required this.repository}) : super();

  /// Fetches tones and personas data from the API
  /// Returns complete dashboard response with both tones and personas
  @override
  Future<Either<Failure, DashboardResponseEntity>> call(NoParams params) async {
    return await repository.fetchTonesAndPersonas();
  }
}
