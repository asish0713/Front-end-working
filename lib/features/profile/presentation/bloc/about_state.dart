import 'package:sona_mobile/core/presentation/base/base_state.dart';
import 'package:sona_mobile/features/profile/domain/entities/legal_document_entity.dart';

enum AboutStatus {
  initial,
  loading,
  loaded,
  error,
}

abstract class AboutState extends BaseState {
  final AboutStatus status;
  final LegalDocumentEntity? document;
  final String? message;

  const AboutState({
    required this.status,
    this.document,
    this.message,
  });

  @override
  List<Object?> get props => [status, document, message];
}

class AboutInitial extends AboutState {
  const AboutInitial() : super(status: AboutStatus.initial);
}

class AboutLoading extends AboutState {
  const AboutLoading() : super(status: AboutStatus.loading);
}

class AboutLoaded extends AboutState {
  const AboutLoaded({required LegalDocumentEntity document})
    : super(status: AboutStatus.loaded, document: document);
}

class AboutError extends AboutState {
  const AboutError({required String message})
    : super(status: AboutStatus.error, message: message);
}
