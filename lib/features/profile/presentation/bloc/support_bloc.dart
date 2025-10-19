import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sona_mobile/core/presentation/base/base_bloc.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';

import 'package:sona_mobile/features/profile/domain/usecases/get_faqs_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_getting_started_usecase.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/support_event.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/support_state.dart';

class SupportBloc extends BaseBloc<SupportEvent, SupportState> {
  final GetFaqsUseCase getFaqsUseCase;
  final GetGettingStartedUseCase getGettingStartedUseCase;

  SupportBloc({
    required this.getFaqsUseCase,
    required this.getGettingStartedUseCase,
  }) : super(const SupportInitial()) {
    on<LoadFaqsEvent>(_onLoadFaqs);
    on<LoadGettingStartedEvent>(_onLoadGettingStarted);
  }

  Future<void> _onLoadFaqs(
    LoadFaqsEvent event,
    Emitter<SupportState> emit,
  ) async {
    emit(const SupportLoading());

    final result = await getFaqsUseCase(NoParams());

    result.fold(
      (failure) => emit(SupportError(message: failure.message)),
      (faqList) => emit(FaqsLoaded(faqList: faqList)),
    );
  }

  Future<void> _onLoadGettingStarted(
    LoadGettingStartedEvent event,
    Emitter<SupportState> emit,
  ) async {
    emit(const SupportLoading());

    final result = await getGettingStartedUseCase(NoParams());

    result.fold(
      (failure) => emit(SupportError(message: failure.message)),
      (gettingStarted) =>
          emit(GettingStartedLoaded(gettingStarted: gettingStarted)),
    );
  }
}
