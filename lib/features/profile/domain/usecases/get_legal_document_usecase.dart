import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';

import 'package:sona_mobile/features/profile/domain/entities/legal_document_entity.dart';
import 'package:sona_mobile/features/profile/domain/entities/legal_document_type.dart';
import 'package:sona_mobile/features/profile/domain/repositories/profile_repository.dart';

class GetLegalDocumentUseCase
    extends BaseUseCase<LegalDocumentEntity, GetLegalDocumentParams> {
  final ProfileRepository repository;

  GetLegalDocumentUseCase({required this.repository});

  @override
  Future<Either<Failure, LegalDocumentEntity>> call(
    GetLegalDocumentParams params,
  ) async {
    return await repository.getLegalDocument(params.type);
  }
}

class GetLegalDocumentParams extends Equatable {
  final LegalDocumentType type;

  const GetLegalDocumentParams({required this.type});

  @override
  List<Object?> get props => [type];
}
