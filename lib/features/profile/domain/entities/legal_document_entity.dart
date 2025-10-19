import 'package:equatable/equatable.dart';

class LegalDocumentEntity extends Equatable {
  final String title;
  final String content;
  final DateTime lastUpdated;
  final String version;
  final String contentType;

  const LegalDocumentEntity({
    required this.title,
    required this.content,
    required this.lastUpdated,
    required this.version,
    required this.contentType,
  });

  @override
  List<Object?> get props => [
        title,
        content,
        lastUpdated,
        version,
        contentType,
      ];
}
