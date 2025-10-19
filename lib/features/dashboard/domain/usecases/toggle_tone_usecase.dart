import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/tone_entity.dart';
import 'package:sona_mobile/features/dashboard/domain/repositories/dashboard_repository.dart';

/// Use case for toggling tone enabled/disabled status
/// Handles the business logic for enabling or disabling tones
/// Returns Either&lt;Failure, void&gt; for error handling
class ToggleToneUseCase extends BaseUseCase<ToneEntity, ToggleToneParams> {
  final DashboardRepository repository;

  ToggleToneUseCase(this.repository) : super();

  /// Toggles the enabled status of a tone
  /// Updates both local cache and remote server
  @override
  Future<Either<Failure, ToneEntity>> call(ToggleToneParams params) async {
    return await repository.toggleTone(params.toneId, params.isEnabled);
  }
}

/// Parameters for ToggleToneUseCase
/// Contains tone ID and the desired enabled status
class ToggleToneParams extends Equatable {
  final String toneId;
  final bool isEnabled;

  const ToggleToneParams({required this.toneId, required this.isEnabled});

  @override
  List<Object?> get props => [toneId, isEnabled];
}
