import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';

import 'package:sona_mobile/features/profile/domain/entities/faq_entity.dart';
import 'package:sona_mobile/features/profile/domain/repositories/profile_repository.dart';

class GetFaqsUseCase implements BaseUseCase<FaqListEntity, NoParams> {
  GetFaqsUseCase({required this.repository});
  final ProfileRepository repository;

  @override
  Future<Either<Failure, FaqListEntity>> call(NoParams params) async {
    return repository.getFaqs();
  }
}
