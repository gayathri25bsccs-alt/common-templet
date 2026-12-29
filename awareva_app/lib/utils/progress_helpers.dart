/// Completion state of a topic's quiz.
enum TopicStatus {
  notStarted('Not started'),
  inProgress('In progress'),
  completed('Completed');

  const TopicStatus(this.label);

  /// Human-readable label shown in the UI.
  final String label;
}

/// Pure helpers for turning quiz scores into percentages, labels and statuses.
abstract final class ProgressHelpers {
  /// Percentage of correct answers for [score] out of [totalQuestions],
  /// rounded to the nearest whole number and clamped to 0..100.
  static int getQuizPercentage(int score, int totalQuestions) {
    if (totalQuestions <= 0) {
      return 0;
    }
    final clampedScore = score.clamp(0, totalQuestions);
    return ((clampedScore / totalQuestions) * 100).round().clamp(0, 100);
  }

  /// Formats [score] out of [totalQuestions] as `"score/total"`.
  static String formatScore(int score, int totalQuestions) {
    if (totalQuestions <= 0) {
      return '0/0';
    }
    final clampedScore = score.clamp(0, totalQuestions);
    return '$clampedScore/$totalQuestions';
  }

  /// Derives the topic status from the [bestScore] out of [totalQuestions].
  ///
  /// - `Not started` when no correct answer has been recorded.
  /// - `Completed` when the best score reaches every question.
  /// - `In progress` for any partial best score in between.
  static TopicStatus getTopicStatus({
    required int bestScore,
    required int totalQuestions,
  }) {
    if (totalQuestions <= 0 || bestScore <= 0) {
      return TopicStatus.notStarted;
    }
    if (bestScore >= totalQuestions) {
      return TopicStatus.completed;
    }
    return TopicStatus.inProgress;
  }
}
