/// Difficulty level of a quiz question.
enum QuizDifficulty { easy, medium, hard }

/// A single multiple-choice question belonging to a topic.
class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.topicId,
    required this.question,
    required this.options,
    required this.correctIndex,
    this.explanation = '',
    this.difficulty = QuizDifficulty.easy,
  }) : assert(options.length >= 2, 'A question needs at least two options'),
       assert(
         correctIndex >= 0 && correctIndex < options.length,
         'correctIndex must point at an option',
       );

  final String id;
  final String topicId;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final QuizDifficulty difficulty;

  /// Whether [answerIndex] is the correct option.
  bool isCorrect(int answerIndex) => answerIndex == correctIndex;

  /// The text of the correct option.
  String get correctAnswer => options[correctIndex];

  factory QuizQuestion.fromJson(Map<String, dynamic> json) => QuizQuestion(
        id: json['id'] as String,
        topicId: json['topicId'] as String,
        question: json['question'] as String,
        options: List<String>.from(json['options'] as List),
        correctIndex: json['correctIndex'] as int,
        explanation: json['explanation'] as String? ?? '',
        difficulty: QuizDifficulty.values.firstWhere(
          (d) => d.name == json['difficulty'],
          orElse: () => QuizDifficulty.easy,
        ),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'topicId': topicId,
        'question': question,
        'options': options,
        'correctIndex': correctIndex,
        'explanation': explanation,
        'difficulty': difficulty.name,
      };

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is QuizQuestion && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
