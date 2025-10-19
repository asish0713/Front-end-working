import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/repositories/dashboard_repository.dart';

/// Use case for deleting a tone from the dashboard
/// Handles the business logic for tone deletion with cache management
/// Returns Either&lt;Failure, void&gt; for error handling
class DeleteToneUseCase extends BaseUseCase<void, DeleteToneParams> {
  final DashboardRepository repository;

  DeleteToneUseCase({required this.repository}) : super();

  /// Executes the delete tone operation
  /// Delegates to repository for tone deletion
  @override
  Future<Either<Failure, void>> call(DeleteToneParams params) {
    return repository.deleteTone(params.toneId);
  }
}

/// Parameters for DeleteToneUseCase
/// Contains the tone ID to be deleted
class DeleteToneParams extends Equatable {
  final String toneId;

  const DeleteToneParams({required this.toneId});

  @override
  List<Object?> get props => [toneId];
}
