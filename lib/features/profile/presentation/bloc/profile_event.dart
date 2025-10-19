import 'package:sona_mobile/core/presentation/base/base_bloc.dart';
import 'package:sona_mobile/features/auth/domain/entities/user_entity.dart';

/// Base class for all profile-related events
/// Used in ProfileBloc to handle different profile actions
/// Extends BaseEvent for consistent event handling
abstract class ProfileEvent extends BaseEvent {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class LoadProfileEvent extends ProfileEvent {
  const LoadProfileEvent();
}

class LoadCachedProfileEvent extends ProfileEvent {
  const LoadCachedProfileEvent();
}

class RefreshProfileEvent extends ProfileEvent {
  const RefreshProfileEvent();
}

class UpdateProfileEvent extends ProfileEvent {
  final UserEntity profile;

  const UpdateProfileEvent(this.profile);

  @override
  List<Object?> get props => [profile];
}

class UpdateProfileImageEvent extends ProfileEvent {
  final String imagePath;

  const UpdateProfileImageEvent(this.imagePath);

  @override
  List<Object?> get props => [imagePath];
}

class LoadIncompletePersonasEvent extends ProfileEvent {
  const LoadIncompletePersonasEvent();
}

class RefreshIncompletePersonasEvent extends ProfileEvent {
  const RefreshIncompletePersonasEvent();
}

class LogoutEvent extends ProfileEvent {
  const LogoutEvent();
}

class NavigateToSectionEvent extends ProfileEvent {
  final String sectionId;
  final String itemId;

  const NavigateToSectionEvent({
    required this.sectionId,
    required this.itemId,
  });

  @override
  List<Object?> get props => [sectionId, itemId];
}
