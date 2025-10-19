import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/tone_entity.dart';
import 'package:sona_mobile/features/dashboard/domain/repositories/dashboard_repository.dart';

/// Use case for retrieving cached tones from local storage
/// Handles the business logic for getting locally stored tones
/// Returns Either&lt;Failure, List&lt;ToneEntity&gt;&gt; for error handling
class GetCachedTonesUseCase extends BaseUseCase<List<ToneEntity>, NoParams> {
  final DashboardRepository repository;

  GetCachedTonesUseCase({required this.repository}) : super();

  /// Retrieves cached tones from local storage
  /// Returns all locally stored tone entities
  @override
  Future<Either<Failure, List<ToneEntity>>> call(NoParams params) async {
    return await repository.getCachedTones();
  }
}
