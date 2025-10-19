import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/features/auth/domain/entities/user_entity.dart';
import 'package:sona_mobile/features/dashboard/domain/entities/persona_entity.dart';
import 'package:sona_mobile/features/profile/domain/entities/app_review_entity.dart';
import 'package:sona_mobile/features/profile/domain/entities/faq_entity.dart';
import 'package:sona_mobile/features/profile/domain/entities/getting_started_entity.dart';
import 'package:sona_mobile/features/profile/domain/entities/invite_response_entity.dart';
import 'package:sona_mobile/features/profile/domain/entities/invitee_entity.dart';
import 'package:sona_mobile/features/profile/domain/entities/legal_document_entity.dart';
import 'package:sona_mobile/features/profile/domain/entities/legal_document_type.dart';

abstract class ProfileRepository {
  /// Get user profile data
  Future<Either<Failure, UserEntity>> getProfile();

  /// Update user profile
  Future<Either<Failure, UserEntity>> updateProfile(Map<String, dynamic> data);

  /// Get cached profile data
  Future<Either<Failure, UserEntity>> getCachedProfile();

  /// Cache profile data locally
  Future<Either<Failure, void>> cacheProfile(UserEntity profile);

  /// Update profile image
  Future<Either<Failure, String>> updateProfileImage(String imagePath);

  /// Get incomplete personas count
  Future<Either<Failure, int>> getIncompletePersonasCount();

  /// Get deleted personas
  Future<Either<Failure, List<PersonaEntity>>> getDeletedPersonas();

  /// Restore deleted persona
  Future<Either<Failure, void>> restorePersona(String personaId);

  /// Get deactivated personas
  Future<Either<Failure, List<PersonaEntity>>> getDeactivatedPersonas();

  /// Get local cached personas
  Future<Either<Failure, List<PersonaEntity>>> getLocalPersonas();

  /// Toggle persona status (enable/disable)
  Future<Either<Failure, PersonaEntity>> togglePersona(
    String personaId,
    bool isEnabled,
  );

  /// Get legal document (Privacy Policy, Terms of Use, Licenses)
  Future<Either<Failure, LegalDocumentEntity>> getLegalDocument(
    LegalDocumentType type,
  );

  /// Submit app review
  Future<Either<Failure, void>> submitAppReview(AppReviewEntity review);

  /// Get FAQ list
  Future<Either<Failure, FaqListEntity>> getFaqs();

  /// Get Getting Started guide
  Future<Either<Failure, GettingStartedEntity>> getGettingStarted();

  /// Logout user
  Future<Either<Failure, void>> logout();

  /// Invite contact via API
  Future<Either<Failure, InviteResponseEntity>> inviteContact({
    required String contactType,
    required String contactValue,
  });

  /// Get invitee list
  Future<Either<Failure, InviteeListEntity>> getInviteeList();
}
