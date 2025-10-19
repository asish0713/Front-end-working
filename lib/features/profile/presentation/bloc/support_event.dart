import 'package:sona_mobile/core/presentation/base/base_bloc.dart';

abstract class SupportEvent extends BaseEvent {
  const SupportEvent();

  @override
  List<Object?> get props => [];
}

class LoadFaqsEvent extends SupportEvent {
  const LoadFaqsEvent();
}

class LoadGettingStartedEvent extends SupportEvent {
  const LoadGettingStartedEvent();
}
