import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/profile/domain/entities/app_review_entity.dart';
import 'package:sona_mobile/features/profile/domain/repositories/profile_repository.dart';

class SubmitAppReviewUseCase extends BaseUseCase<void, SubmitAppReviewParams> {
  SubmitAppReviewUseCase({required this.repository}) : super();

  final ProfileRepository repository;

  @override
  Future<Either<Failure, void>> call(SubmitAppReviewParams params) async {
    return repository.submitAppReview(params.review);
  }
}

class SubmitAppReviewParams extends Equatable {
  const SubmitAppReviewParams({required this.review});

  final AppReviewEntity review;

  @override
  List<Object> get props => [review];
}
