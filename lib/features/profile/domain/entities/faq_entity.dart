import 'package:equatable/equatable.dart';

class FaqEntity extends Equatable {
  final String question;
  final String answer;
  final List<String> tags;

  const FaqEntity({
    required this.question,
    required this.answer,
    this.tags = const [],
  });

  @override
  List<Object?> get props => [question, answer, tags];
}

class FaqListEntity extends Equatable {
  final List<FaqEntity> faqs;
  final DateTime lastUpdated;
  final String version;

  const FaqListEntity({
    required this.faqs,
    required this.lastUpdated,
    required this.version,
  });

  @override
  List<Object?> get props => [faqs, lastUpdated, version];
}
