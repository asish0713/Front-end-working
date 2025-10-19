import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/repositories/dashboard_repository.dart';

/// UseCase for getting cached persona categories from local storage
class GetCachedPersonaCategoriesUseCase extends BaseUseCase<List<String>, NoParams> {
  final DashboardRepository repository;

  GetCachedPersonaCategoriesUseCase({required this.repository}) : super();

  @override
  Future<Either<Failure, List<String>>> call(NoParams params) async {
    return repository.getCachedPersonaCategories();
  }
}
