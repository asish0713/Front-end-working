import 'package:sona_mobile/features/profile/domain/entities/legal_document_entity.dart';

class LegalDocumentModel extends LegalDocumentEntity {
  const LegalDocumentModel({
    required super.title,
    required super.content,
    required super.lastUpdated,
    required super.version,
    required super.contentType,
  });

  factory LegalDocumentModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>;
    return LegalDocumentModel(
      title: data['title'] as String,
      content: data['content'] as String,
      lastUpdated: DateTime.parse(data['lastUpdated'] as String),
      version: data['version'] as String,
      contentType: data['contentType'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': {
        'title': title,
        'content': content,
        'lastUpdated': lastUpdated.toIso8601String(),
        'version': version,
        'contentType': contentType,
      }
    };
  }
}
