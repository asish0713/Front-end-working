import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/data/base/base_repository.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/platform/network_info.dart';
import 'package:sona_mobile/features/auth/domain/entities/user_entity.dart';
import 'package:sona_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/persona_entity.dart';
import 'package:sona_mobile/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:sona_mobile/features/persona_builder/domain/repositories/persona_draft_repository.dart';
import 'package:sona_mobile/features/profile/data/datasources/about_remote_data_source.dart';
import 'package:sona_mobile/features/profile/data/datasources/app_review_remote_data_source.dart';
import 'package:sona_mobile/features/profile/data/datasources/deactivated_personas_remote_data_source.dart';
import 'package:sona_mobile/features/profile/data/datasources/deleted_personas_remote_data_source.dart';
import 'package:sona_mobile/features/profile/data/datasources/invite_remote_data_source.dart';
import 'package:sona_mobile/features/profile/data/datasources/support_remote_data_source.dart';
import 'package:sona_mobile/features/profile/data/models/app_review_model.dart';
import 'package:sona_mobile/features/profile/domain/entities/app_review_entity.dart';
import 'package:sona_mobile/features/profile/domain/entities/faq_entity.dart';
import 'package:sona_mobile/features/profile/domain/entities/getting_started_entity.dart';
import 'package:sona_mobile/features/profile/domain/entities/invite_response_entity.dart';
import 'package:sona_mobile/features/profile/domain/entities/invitee_entity.dart';
import 'package:sona_mobile/features/profile/domain/entities/legal_document_entity.dart';
import 'package:sona_mobile/features/profile/domain/entities/legal_document_type.dart';
import 'package:sona_mobile/features/profile/domain/repositories/profile_repository.dart';

/// Implementation of ProfileRepository
/// Handles profile-related operations including user data, personas, and contacts
/// Bridges between domain layer and data sources (remote API and local storage)
class ProfileRepositoryImpl extends BaseRepository
    implements ProfileRepository {
  ProfileRepositoryImpl({
    required this.authRepository,
    required this.personaDraftRepository,
    required this.dashboardRepository,
    required this.deletedPersonasRemoteDataSource,
    required this.deactivatedPersonasRemoteDataSource,
    required this.aboutRemoteDataSource,
    required this.appReviewRemoteDataSource,
    required this.supportRemoteDataSource,
    required this.inviteRemoteDataSource,
    required NetworkInfo networkInfo,
  }) : super(networkInfo);
  final AuthRepository authRepository;
  final PersonaDraftRepository personaDraftRepository;
  final DashboardRepository dashboardRepository;
  final DeletedPersonasRemoteDataSource deletedPersonasRemoteDataSource;
  final DeactivatedPersonasRemoteDataSource deactivatedPersonasRemoteDataSource;
  final AboutRemoteDataSource aboutRemoteDataSource;
  final AppReviewRemoteDataSource appReviewRemoteDataSource;
  final SupportRemoteDataSource supportRemoteDataSource;
  final InviteRemoteDataSource inviteRemoteDataSource;

  @override
  Future<Either<Failure, UserEntity>> getProfile() async {
    return authRepository.getUserProfile();
  }

  @override
  Future<Either<Failure, UserEntity>> updateProfile(
    Map<String, dynamic> data,
  ) async {
    await authRepository.updateUserProfile(data: data);
    return authRepository.getUserProfile();
  }

  @override
  Future<Either<Failure, UserEntity>> getCachedProfile() async {
    return authRepository.getCachedProfile();
  }

  @override
  Future<Either<Failure, void>> cacheProfile(UserEntity profile) async {
    return authRepository.cacheProfile(profile);
  }

  @override
  Future<Either<Failure, String>> updateProfileImage(String imagePath) async {
    return authRepository.updateProfileImage(imagePath);
  }

  @override
  Future<Either<Failure, int>> getIncompletePersonasCount() async {
    return authRepository.getIncompletePersonasCount();
  }

  @override
  Future<Either<Failure, List<PersonaEntity>>> getDeletedPersonas() async {
    return safeNetworkCall(() async {
      final response = await deletedPersonasRemoteDataSource
          .getDeletedPersonas();
      return response.data.personas;
    });
  }

  @override
  Future<Either<Failure, void>> restorePersona(String personaId) async {
    return safeNetworkCall(() async {
      await deletedPersonasRemoteDataSource.restorePersona(personaId);

      // Update local cache - mark as not deleted
      final cachedPersonasResult = await dashboardRepository
          .getCachedPersonas();
      if (cachedPersonasResult.isRight()) {
        final cachedPersonas = cachedPersonasResult.getOrElse(() => []);
        final updatedPersonas = cachedPersonas.map((persona) {
          if (persona.id == personaId) {
            return PersonaEntity(
              id: persona.id,
              title: persona.title,
              value: persona.value,
              category: persona.category,
              isDefault: persona.isDefault,
              isDeleted: false, // Mark as not deleted
              isEnabled: persona.isEnabled,
              deletedAt: null,
              createdAt: persona.createdAt,
              updatedAt: DateTime.now(),
            );
          }
          return persona;
        }).toList();

        await dashboardRepository.cachePersonas(updatedPersonas);
      }
    });
  }

  @override
  Future<Either<Failure, List<PersonaEntity>>> getLocalPersonas() async {
    // Get all cached personas (including deleted ones for comparison)
    return dashboardRepository.getCachedPersonas();
  }

  @override
  Future<Either<Failure, List<PersonaEntity>>> getDeactivatedPersonas() async {
    return safeNetworkCall(() async {
      final response = await deactivatedPersonasRemoteDataSource
          .getDeactivatedPersonas();
      // Filter to get only deactivated personas (isEnabled = false)
      return response.data.personas
          .where((persona) => !persona.isEnabled && !persona.isDeleted)
          .toList();
    });
  }

  @override
  Future<Either<Failure, PersonaEntity>> togglePersona(
    String personaId,
    bool isEnabled,
  ) async {
    return safeNetworkCall(() async {
      await deactivatedPersonasRemoteDataSource.togglePersona(
        personaId,
        isEnabled,
      );

      // Return updated persona - we need to fetch it or create it
      // For now, we'll create a minimal persona entity
      // In a real app, you might want to fetch the updated persona
      return PersonaEntity(
        id: personaId,
        title: '',
        value: '',
        category: '',
        isDefault: false,
        isDeleted: false,
        isEnabled: isEnabled,
        deletedAt: null,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
    });
  }

  @override
  Future<Either<Failure, LegalDocumentEntity>> getLegalDocument(
    LegalDocumentType type,
  ) async {
    return safeNetworkCall(() async {
      final result = await aboutRemoteDataSource.getLegalDocument(type);
      return result;
    });
  }

  @override
  Future<Either<Failure, void>> submitAppReview(AppReviewEntity review) async {
    return safeNetworkCall(() async {
      final reviewModel = AppReviewModel(
        rating: review.rating,
        title: review.title,
        comment: review.comment,
        appVersion: review.appVersion,
        device: DeviceInfoModel(
          deviceModel: review.device.deviceModel,
          osVersion: review.device.osVersion,
          locale: review.device.locale,
        ),
      );
      await appReviewRemoteDataSource.submitReview(reviewModel);
    });
  }

  @override
  Future<Either<Failure, FaqListEntity>> getFaqs() async {
    return safeNetworkCall(() async {
      final result = await supportRemoteDataSource.getFaqs();
      return result;
    });
  }

  @override
  Future<Either<Failure, GettingStartedEntity>> getGettingStarted() async {
    return safeNetworkCall(() async {
      final result = await supportRemoteDataSource.getGettingStarted();
      return result;
    });
  }

  @override
  Future<Either<Failure, void>> logout() async {
    return authRepository.logout();
  }

  @override
  Future<Either<Failure, InviteResponseEntity>> inviteContact({
    required String contactType,
    required String contactValue,
  }) async {
    return safeNetworkCall(() async {
      final response = await inviteRemoteDataSource.inviteContact(
        contactType: contactType,
        contactValue: contactValue,
      );
      return response.toEntity();
    });
  }

  @override
  Future<Either<Failure, InviteeListEntity>> getInviteeList() async {
    return safeNetworkCall(() async {
      final response = await inviteRemoteDataSource.getInviteeList();
      return response.toEntity();
    });
  }
}
