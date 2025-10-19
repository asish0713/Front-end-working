import 'package:sona_mobile/core/presentation/base/base_bloc.dart';
import 'package:sona_mobile/features/profile/domain/entities/legal_document_type.dart';

abstract class AboutEvent extends BaseEvent {
  const AboutEvent();

  @override
  List<Object?> get props => [];
}

class LoadLegalDocumentEvent extends AboutEvent {
  final LegalDocumentType type;

  const LoadLegalDocumentEvent({required this.type});

  @override
  List<Object?> get props => [type];
}
