/// A legal-awareness learning topic shown on the dashboard and learn list.
class Topic {
  const Topic({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
    this.explanation = '',
    this.examples = const [],
    this.keyPoints = const [],
    this.lawReferences = const [],
    this.readMinutes = 5,
    this.lessonCount = 0,
  });

  final String id;
  final String title;
  final String category;
  final String summary;

  /// Longer plain-language explanation of the topic.
  final String explanation;

  /// Real-life situations that illustrate the topic.
  final List<String> examples;

  /// Short takeaways a learner should remember.
  final List<String> keyPoints;

  /// The laws, Acts or authorities that back the topic.
  final List<String> lawReferences;

  final int readMinutes;
  final int lessonCount;

  factory Topic.fromJson(Map<String, dynamic> json) => Topic(
        id: json['id'] as String,
        title: json['title'] as String,
        category: json['category'] as String,
        summary: json['summary'] as String,
        explanation: json['explanation'] as String? ?? '',
        examples: List<String>.from(json['examples'] as List? ?? const []),
        keyPoints: List<String>.from(json['keyPoints'] as List? ?? const []),
        lawReferences:
            List<String>.from(json['lawReferences'] as List? ?? const []),
        readMinutes: json['readMinutes'] as int? ?? 5,
        lessonCount: json['lessonCount'] as int? ?? 0,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'summary': summary,
        'explanation': explanation,
        'examples': examples,
        'keyPoints': keyPoints,
        'lawReferences': lawReferences,
        'readMinutes': readMinutes,
        'lessonCount': lessonCount,
      };

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Topic && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
