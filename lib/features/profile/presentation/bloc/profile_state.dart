import 'package:sona_mobile/core/presentation/base/base_state.dart';
import 'package:sona_mobile/features/auth/domain/entities/user_entity.dart';
import 'package:sona_mobile/features/persona_builder/domain/entities/persona_draft_entity.dart';

/// Enum representing different profile status states
/// Used to track the current state of profile operations
enum ProfileStatus {
  initial,
  loading,
  loaded,
  error,
  updating,
  loggedOut,
}

abstract class ProfileState extends BaseState {
  final UserEntity? profile;
  final int incompletePersonasCount;
  final List<PersonaDraftEntity>? incompleteDrafts;
  final String? message;
  final ProfileStatus status;

  const ProfileState({
    this.profile,
    this.incompletePersonasCount = 0,
    this.incompleteDrafts,
    this.message,
    required this.status,
  });

  @override
  List<Object?> get props => [
    profile,
    incompletePersonasCount,
    incompleteDrafts,
    message,
    status,
  ];
}

class ProfileInitial extends ProfileState {
  const ProfileInitial({
    super.incompletePersonasCount,
    super.incompleteDrafts,
  }) : super(status: ProfileStatus.initial);
}

class ProfileLoading extends ProfileState {
  const ProfileLoading({
    UserEntity? profile,
    int incompletePersonasCount = 0,
    List<PersonaDraftEntity>? incompleteDrafts,
  }) : super(
         profile: profile,
         incompletePersonasCount: incompletePersonasCount,
         incompleteDrafts: incompleteDrafts,
         status: ProfileStatus.loading,
       );
}

class ProfileLoaded extends ProfileState {
  const ProfileLoaded({
    required UserEntity profile,
    int incompletePersonasCount = 0,
    List<PersonaDraftEntity>? incompleteDrafts,
    String? message,
  }) : super(
         profile: profile,
         incompletePersonasCount: incompletePersonasCount,
         incompleteDrafts: incompleteDrafts,
         message: message,
         status: ProfileStatus.loaded,
       );

  ProfileLoaded copyWith({
    UserEntity? profile,
    int? incompletePersonasCount,
    List<PersonaDraftEntity>? incompleteDrafts,
    String? message,
  }) {
    return ProfileLoaded(
      profile: profile ?? this.profile!,
      incompletePersonasCount:
          incompletePersonasCount ?? this.incompletePersonasCount,
      incompleteDrafts: incompleteDrafts ?? this.incompleteDrafts,
      message: message,
    );
  }
}

class ProfileError extends ProfileState {
  const ProfileError({
    UserEntity? profile,
    int incompletePersonasCount = 0,
    required String message,
  }) : super(
         profile: profile,
         incompletePersonasCount: incompletePersonasCount,
         message: message,
         status: ProfileStatus.error,
       );
}

class ProfileUpdating extends ProfileState {
  const ProfileUpdating({
    required UserEntity profile,
    int incompletePersonasCount = 0,
  }) : super(
         profile: profile,
         incompletePersonasCount: incompletePersonasCount,
         status: ProfileStatus.updating,
       );
}

class ProfileLoggedOut extends ProfileState {
  const ProfileLoggedOut() : super(status: ProfileStatus.loggedOut);
}
