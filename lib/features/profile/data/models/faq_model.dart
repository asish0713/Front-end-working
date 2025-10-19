import 'package:sona_mobile/features/profile/domain/entities/faq_entity.dart';

class FaqModel extends FaqEntity {
  const FaqModel({
    required super.question,
    required super.answer,
    super.tags = const [],
  });

  factory FaqModel.fromJson(Map<String, dynamic> json) {
    return FaqModel(
      question: json['question'] as String,
      answer: json['answer'] as String,
      tags: (json['tags'] as List<dynamic>?)
              ?.map((tag) => tag as String)
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'question': question,
      'answer': answer,
      'tags': tags,
    };
  }
}

class FaqListModel extends FaqListEntity {
  const FaqListModel({
    required super.faqs,
    required super.lastUpdated,
    required super.version,
  });

  factory FaqListModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>;
    final faqsJson = data['faqs'] as List<dynamic>;
    
    return FaqListModel(
      faqs: faqsJson
          .map((faqJson) => FaqModel.fromJson(faqJson as Map<String, dynamic>))
          .toList(),
      lastUpdated: DateTime.parse(data['lastUpdated'] as String),
      version: data['version'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': {
        'faqs': faqs.map((faq) => (faq as FaqModel).toJson()).toList(),
        'lastUpdated': lastUpdated.toIso8601String(),
        'version': version,
      }
    };
  }
}
