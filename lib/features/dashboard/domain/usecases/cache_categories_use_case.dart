import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/repositories/dashboard_repository.dart';

/// UseCase for caching categories locally
class CacheCategoriesUseCase extends BaseUseCase<void, CacheCategoriesParams> {
  final DashboardRepository repository;

  CacheCategoriesUseCase({required this.repository}) : super();

  @override
  Future<Either<Failure, void>> call(CacheCategoriesParams params) async {
    return repository.cacheCategories(params.categories);
  }
}

/// Parameters for CacheCategoriesUseCase
class CacheCategoriesParams extends Equatable {
  final List<String> categories;

  const CacheCategoriesParams({required this.categories});

  @override
  List<Object?> get props => [categories];
}
