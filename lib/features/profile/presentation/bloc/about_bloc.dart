import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sona_mobile/core/presentation/base/base_bloc.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_legal_document_usecase.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/about_event.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/about_state.dart';

class AboutBloc extends BaseBloc<AboutEvent, AboutState> {
  final GetLegalDocumentUseCase getLegalDocumentUseCase;

  AboutBloc({
    required this.getLegalDocumentUseCase,
  }) : super(const AboutInitial()) {
    on<LoadLegalDocumentEvent>(_onLoadLegalDocument);
  }

  Future<void> _onLoadLegalDocument(
    LoadLegalDocumentEvent event,
    Emitter<AboutState> emit,
  ) async {
    emit(const AboutLoading());

    final result = await getLegalDocumentUseCase(
      GetLegalDocumentParams(type: event.type),
    );

    result.fold(
      (failure) => emit(AboutError(message: failure.message)),
      (document) => emit(AboutLoaded(document: document)),
    );
  }
}
