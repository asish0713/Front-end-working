import 'package:sona_mobile/core/presentation/base/base_state.dart';
import 'package:sona_mobile/features/profile/domain/entities/faq_entity.dart';
import 'package:sona_mobile/features/profile/domain/entities/getting_started_entity.dart';

abstract class SupportState extends BaseState {
  const SupportState();

  @override
  List<Object?> get props => [];
}

class SupportInitial extends SupportState {
  const SupportInitial();
}

class SupportLoading extends SupportState {
  const SupportLoading();
}

class FaqsLoaded extends SupportState {
  final FaqListEntity faqList;

  const FaqsLoaded({required this.faqList});

  @override
  List<Object?> get props => [faqList];
}

class GettingStartedLoaded extends SupportState {
  final GettingStartedEntity gettingStarted;

  const GettingStartedLoaded({required this.gettingStarted});

  @override
  List<Object?> get props => [gettingStarted];
}

class SupportError extends SupportState {
  final String message;

  const SupportError({required this.message});

  @override
  List<Object?> get props => [message];
}
