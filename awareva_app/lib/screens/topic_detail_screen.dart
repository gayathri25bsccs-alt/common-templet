import 'package:material_ui/material_ui.dart';

import '../data/sample_questions.dart';
import '../models/topic.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/app_button.dart';

/// Full learning view for a single legal awareness [Topic].
class TopicDetailScreen extends StatelessWidget {
  const TopicDetailScreen({
    super.key,
    required this.topic,
    required this.appState,
    this.onStartQuiz,
    this.onQuickReference,
    this.hasQuiz,
  });

  final Topic topic;
  final AppState appState;

  /// Overrides the quiz availability check. When omitted, the screen checks
  /// whether any sample question belongs to [topic].
  final bool? hasQuiz;

  /// Opens the quiz for this topic. When omitted the button is disabled.
  final VoidCallback? onStartQuiz;

  /// Opens a quick revision view. When omitted a summary sheet is shown.
  final VoidCallback? onQuickReference;

  void _openQuickReference(BuildContext context) {
    if (onQuickReference != null) {
      onQuickReference!();
      return;
    }
    final theme = Theme.of(context);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Quick Reference',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  topic.title,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Remember',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                for (final point in topic.keyPoints)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.check_circle_outline,
                          size: 18,
                          color: AppColors.teal,
                        ),
                        const SizedBox(width: 8),
                        Expanded(child: Text(point)),
                      ],
                    ),
                  ),
                if (topic.lawReferences.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    'Laws & Authorities',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  for (final law in topic.lawReferences)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.balance,
                            size: 18,
                            color: AppColors.gold,
                          ),
                          const SizedBox(width: 8),
                          Expanded(child: Text(law)),
                        ],
                      ),
                    ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  /// Whether this topic has at least one quiz question.
  bool get _quizAvailable =>
      hasQuiz ?? sampleQuestions.any((q) => q.topicId == topic.id);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final quizAvailable = _quizAvailable;

    return Scaffold(
      appBar: AppBar(
        title: Text(topic.title, overflow: TextOverflow.ellipsis),
        actions: [
          ListenableBuilder(
            listenable: appState,
            builder: (context, _) {
              final bookmarked = appState.isBookmarked(topic.id);
              return IconButton(
                tooltip: bookmarked ? 'Remove bookmark' : 'Bookmark topic',
                onPressed: () => appState.toggleBookmark(topic.id),
                icon: Icon(
                  bookmarked
                      ? Icons.star_rounded
                      : Icons.star_border_rounded,
                  color: bookmarked ? AppColors.gold : Colors.white,
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.teal.withValues(alpha: 0.16),
                    borderRadius: const BorderRadius.all(Radius.circular(999)),
                  ),
                  child: Text(
                    topic.category.toUpperCase(),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: isDark ? AppColors.tealBright : AppColors.teal,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.schedule,
                      size: 14,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${topic.readMinutes} min read',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              topic.title,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 14),
            _SummaryCard(summary: topic.summary),
            if (topic.explanation.isNotEmpty) ...[
              const SizedBox(height: 24),
              _SectionTitle(icon: Icons.lightbulb_outline, title: 'Explanation'),
              const SizedBox(height: 8),
              Text(
                topic.explanation,
                style: theme.textTheme.bodyLarge?.copyWith(height: 1.55),
              ),
            ],
            if (topic.examples.isNotEmpty) ...[
              const SizedBox(height: 24),
              _SectionTitle(icon: Icons.fact_check_outlined, title: 'Examples'),
              const SizedBox(height: 10),
              for (var i = 0; i < topic.examples.length; i++)
                _ExampleTile(number: i + 1, text: topic.examples[i]),
            ],
            if (topic.keyPoints.isNotEmpty) ...[
              const SizedBox(height: 24),
              _SectionTitle(
                icon: Icons.push_pin_outlined,
                title: 'Key Points',
              ),
              const SizedBox(height: 10),
              for (final point in topic.keyPoints) _BulletTile(text: point),
            ],
            if (topic.lawReferences.isNotEmpty) ...[
              const SizedBox(height: 24),
              _SectionTitle(icon: Icons.balance, title: 'Law References'),
              const SizedBox(height: 10),
              for (final law in topic.lawReferences) _LawTile(text: law),
            ],
            const SizedBox(height: 32),
            AppButton(
              label: quizAvailable
                  ? 'Test your knowledge'
                  : 'Quiz coming soon',
              icon: quizAvailable
                  ? Icons.quiz_outlined
                  : Icons.hourglass_empty,
              expanded: true,
              onPressed: quizAvailable ? onStartQuiz : null,
            ),
            const SizedBox(height: 12),
            AppButton(
              label: 'Quick Reference',
              icon: Icons.bolt_outlined,
              variant: AppButtonVariant.outline,
              expanded: true,
              onPressed: () => _openQuickReference(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.summary});

  final String summary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: (isDark ? AppColors.navySurface : AppColors.lightSurface),
        borderRadius: const BorderRadius.all(Radius.circular(18)),
        border: Border.all(
          color: AppColors.teal.withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.summarize_outlined, color: AppColors.teal),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              summary,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.gold),
        const SizedBox(width: 8),
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _ExampleTile extends StatelessWidget {
  const _ExampleTile({required this.number, required this.text});

  final int number;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 12,
            backgroundColor: AppColors.teal.withValues(alpha: 0.18),
            child: Text(
              '$number',
              style: theme.textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.teal,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _BulletTile extends StatelessWidget {
  const _BulletTile({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 3),
            child: Icon(
              Icons.check_circle,
              size: 18,
              color: AppColors.teal,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _LawTile extends StatelessWidget {
  const _LawTile({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.gold.withValues(alpha: isDark ? 0.12 : 0.14),
        borderRadius: const BorderRadius.all(Radius.circular(14)),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.gavel, size: 18, color: AppColors.gold),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}
