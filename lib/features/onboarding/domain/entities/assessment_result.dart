class AssessmentResult {
  final int questionIndex;
  final String question;
  final int selectedAnswerIndex;
  final String selectedAnswerText;
  final DateTime timestamp;

  const AssessmentResult({
    required this.questionIndex,
    required this.question,
    required this.selectedAnswerIndex,
    required this.selectedAnswerText,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      'questionIndex': questionIndex,
      'question': question,
      'selectedAnswerIndex': selectedAnswerIndex,
      'selectedAnswerText': selectedAnswerText,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory AssessmentResult.fromJson(Map<String, dynamic> json) {
    return AssessmentResult(
      questionIndex: json['questionIndex'] as int,
      question: json['question'] as String,
      selectedAnswerIndex: json['selectedAnswerIndex'] as int,
      selectedAnswerText: json['selectedAnswerText'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  @override
  String toString() {
    return 'AssessmentResult(Q${questionIndex + 1}: $selectedAnswerText)';
  }
}