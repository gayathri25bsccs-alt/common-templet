import 'package:material_ui/material_ui.dart';

import '../data/sample_questions.dart';
import '../models/quiz_question.dart';
import '../models/topic.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/app_button.dart';
import 'quiz_result_screen.dart';

/// One-question-at-a-time quiz for a [Topic].
class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    required this.topic,
    required this.appState,
    this.questions,
  });

  final Topic topic;
  final AppState appState;

  /// Questions to ask. Defaults to the sample questions for [topic].
  final List<QuizQuestion>? questions;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const List<String> _optionLetters = ['A', 'B', 'C', 'D', 'E', 'F'];

  late final List<QuizQuestion> _questions;

  int _currentIndex = 0;
  int? _selectedIndex;
  int _score = 0;
  bool _finished = false;
  bool _isNewBest = false;

  @override
  void initState() {
    super.initState();
    _questions = widget.questions ??
        sampleQuestions
            .where((q) => q.topicId == widget.topic.id)
            .toList(growable: false);
  }

  QuizQuestion get _currentQuestion => _questions[_currentIndex];
  bool get _isLastQuestion => _currentIndex == _questions.length - 1;

  void _selectOption(int index) {
    if (_selectedIndex != null) {
      return; // Answer already locked for this question.
    }
    setState(() {
      _selectedIndex = index;
      if (_currentQuestion.isCorrect(index)) {
        _score++;
      }
    });
  }

  Future<void> _next() async {
    if (_selectedIndex == null) {
      return;
    }
    if (_isLastQuestion) {
      final isNewBest = await widget.appState.setBestScore(
        widget.topic.id,
        _score,
      );
      if (!mounted) {
        return;
      }
      setState(() {
        _isNewBest = isNewBest;
        _finished = true;
      });
      return;
    }
    setState(() {
      _currentIndex++;
      _selectedIndex = null;
    });
  }

  void _retake() {
    setState(() {
      _currentIndex = 0;
      _selectedIndex = null;
      _score = 0;
      _finished = false;
      _isNewBest = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Quiz · ${widget.topic.title}',
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: SafeArea(
        child: _questions.isEmpty
            ? _NoQuestions(topic: widget.topic)
            : _finished
                ? QuizResultScreen(
                    topic: widget.topic,
                    appState: widget.appState,
                    score: _score,
                    total: _questions.length,
                    isNewBest: _isNewBest,
                    onRetry: _retake,
                    onBack: () => Navigator.of(context).pop(),
                  )
                : _buildQuestion(context),
      ),
    );
  }

  Widget _buildQuestion(BuildContext context) {
    final theme = Theme.of(context);
    final question = _currentQuestion;
    final answered = _selectedIndex != null;
    final progress = (_currentIndex + 1) / _questions.length;

    return Column(
      children: [
        LinearProgressIndicator(
          value: progress,
          minHeight: 6,
          backgroundColor: theme.colorScheme.surfaceContainerHighest,
          color: AppColors.teal,
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            children: [
              Text(
                'Question ${_currentIndex + 1} of ${_questions.length}',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: AppColors.teal,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                question.question,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 20),
              for (var i = 0; i < question.options.length; i++) ...[
                _OptionTile(
                  letter: i < _optionLetters.length
                      ? _optionLetters[i]
                      : '${i + 1}',
                  text: question.options[i],
                  state: _optionState(i, question),
                  enabled: !answered,
                  onTap: () => _selectOption(i),
                ),
                const SizedBox(height: 10),
              ],
              if (answered) ...[
                const SizedBox(height: 8),
                _FeedbackCard(question: question, selectedIndex: _selectedIndex!),
              ],
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: AppButton(
            label: _isLastQuestion ? 'See results' : 'Next',
            icon: _isLastQuestion ? Icons.flag_outlined : Icons.arrow_forward,
            expanded: true,
            onPressed: answered ? _next : null,
          ),
        ),
      ],
    );
  }

  _OptionState _optionState(int index, QuizQuestion question) {
    if (_selectedIndex == null) {
      return _OptionState.idle;
    }
    if (index == question.correctIndex) {
      return _OptionState.correct;
    }
    if (index == _selectedIndex) {
      return _OptionState.wrong;
    }
    return _OptionState.dimmed;
  }
}

enum _OptionState { idle, correct, wrong, dimmed }

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.letter,
    required this.text,
    required this.state,
    required this.enabled,
    required this.onTap,
  });

  final String letter;
  final String text;
  final _OptionState state;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final Color borderColor;
    final Color? backgroundColor;
    final Color letterColor;
    IconData? trailingIcon;

    switch (state) {
      case _OptionState.idle:
        borderColor = theme.colorScheme.outlineVariant;
        backgroundColor = theme.colorScheme.surface;
        letterColor = theme.colorScheme.primary;
      case _OptionState.correct:
        borderColor = AppColors.success;
        backgroundColor = AppColors.success.withValues(alpha: isDark ? 0.2 : 0.12);
        letterColor = AppColors.success;
        trailingIcon = Icons.check_circle;
      case _OptionState.wrong:
        borderColor = AppColors.danger;
        backgroundColor = AppColors.danger.withValues(alpha: isDark ? 0.2 : 0.1);
        letterColor = AppColors.danger;
        trailingIcon = Icons.cancel;
      case _OptionState.dimmed:
        borderColor = theme.colorScheme.outlineVariant;
        backgroundColor = theme.colorScheme.surface;
        letterColor = theme.colorScheme.onSurfaceVariant;
    }

    return Semantics(
      button: true,
      enabled: enabled,
      selected: state == _OptionState.correct || state == _OptionState.wrong,
      child: Material(
        color: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.all(Radius.circular(14)),
          side: BorderSide(color: borderColor, width: 1.4),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: enabled ? onTap : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            child: Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: letterColor.withValues(alpha: 0.14),
                  ),
                  child: Text(
                    letter,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: letterColor,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    text,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: state == _OptionState.dimmed
                          ? theme.colorScheme.onSurfaceVariant
                          : theme.colorScheme.onSurface,
                    ),
                  ),
                ),
                if (trailingIcon != null) ...[
                  const SizedBox(width: 8),
                  Icon(trailingIcon, color: letterColor, size: 22),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FeedbackCard extends StatelessWidget {
  const _FeedbackCard({required this.question, required this.selectedIndex});

  final QuizQuestion question;
  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final correct = question.isCorrect(selectedIndex);
    final color = correct ? AppColors.success : AppColors.danger;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: isDark ? 0.18 : 0.1),
        borderRadius: const BorderRadius.all(Radius.circular(14)),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                correct ? Icons.check_circle : Icons.cancel,
                color: color,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                correct ? 'Correct!' : 'Not quite',
                style: theme.textTheme.titleSmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          if (!correct) ...[
            const SizedBox(height: 8),
            Text(
              'Correct answer: ${question.correctAnswer}',
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
          if (question.explanation.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              question.explanation,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
            ),
          ],
        ],
      ),
    );
  }
}

class _NoQuestions extends StatelessWidget {
  const _NoQuestions({required this.topic});

  final Topic topic;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.quiz_outlined,
              size: 56,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 16),
            Text(
              'No quiz questions yet for ${topic.title}.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}
