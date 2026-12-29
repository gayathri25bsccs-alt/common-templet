import 'package:material_ui/material_ui.dart';

import '../data/sample_questions.dart';
import '../models/topic.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../utils/progress_helpers.dart';
import '../widgets/app_text_input.dart';
import '../widgets/status_badge.dart';

/// Browse, search and filter legal awareness topics.
class TopicListScreen extends StatefulWidget {
  const TopicListScreen({
    super.key,
    required this.topics,
    required this.appState,
    this.onTopicTap,
    this.onBookmarksTap,
  });

  final List<Topic> topics;
  final AppState appState;
  final ValueChanged<Topic>? onTopicTap;
  final VoidCallback? onBookmarksTap;

  @override
  State<TopicListScreen> createState() => _TopicListScreenState();
}

class _TopicListScreenState extends State<TopicListScreen> {
  final TextEditingController _searchController = TextEditingController();

  String _query = '';
  String _selectedCategory = _allCategory;

  static const String _allCategory = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<String> get _categories {
    final categories = <String>{_allCategory};
    for (final topic in widget.topics) {
      categories.add(topic.category);
    }
    return categories.toList();
  }

  List<Topic> get _visibleTopics {
    final query = _query.trim().toLowerCase();
    return widget.topics.where((topic) {
      final matchesCategory = _selectedCategory == _allCategory ||
          topic.category == _selectedCategory;
      if (!matchesCategory) {
        return false;
      }
      if (query.isEmpty) {
        return true;
      }
      return topic.title.toLowerCase().contains(query) ||
          topic.summary.toLowerCase().contains(query) ||
          topic.category.toLowerCase().contains(query);
    }).toList();
  }

  int _questionCountFor(String topicId) {
    return sampleQuestions.where((q) => q.topicId == topicId).length;
  }

  void _onSearchChanged(String value) {
    setState(() => _query = value);
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _query = '');
  }

  @override
  Widget build(BuildContext context) {
    final categories = _categories;
    final visibleTopics = _visibleTopics;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Topics'),
        actions: [
          IconButton(
            tooltip: 'Bookmarks',
            onPressed: widget.onBookmarksTap,
            icon: const Icon(Icons.bookmarks_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: AppTextInput(
                controller: _searchController,
                hint: 'Search topics, rights, laws…',
                prefixIcon: Icons.search,
                textInputAction: TextInputAction.search,
                onChanged: _onSearchChanged,
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Clear search',
                        onPressed: _clearSearch,
                        icon: const Icon(Icons.close),
                      ),
              ),
            ),
            SizedBox(
              height: 48,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: categories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final selected = category == _selectedCategory;
                  return ChoiceChip(
                    label: Text(category),
                    selected: selected,
                    onSelected: (_) =>
                        setState(() => _selectedCategory = category),
                    selectedColor: AppColors.teal.withValues(alpha: 0.22),
                    labelStyle: TextStyle(
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 4),
            Expanded(
              child: ListenableBuilder(
                listenable: widget.appState,
                builder: (context, _) {
                  if (visibleTopics.isEmpty) {
                    return _EmptyTopics(query: _query);
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    itemCount: visibleTopics.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final topic = visibleTopics[index];
                      return _TopicCard(
                        topic: topic,
                        bookmarked:
                            widget.appState.isBookmarked(topic.id),
                        status: ProgressHelpers.getTopicStatus(
                          bestScore: widget.appState.getBestScore(topic.id),
                          totalQuestions: _questionCountFor(topic.id),
                        ),
                        onTap: () => widget.onTopicTap?.call(topic),
                        onToggleBookmark: () =>
                            widget.appState.toggleBookmark(topic.id),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopicCard extends StatelessWidget {
  const _TopicCard({
    required this.topic,
    required this.bookmarked,
    required this.status,
    required this.onTap,
    required this.onToggleBookmark,
  });

  final Topic topic;
  final bool bookmarked;
  final TopicStatus status;
  final VoidCallback onTap;
  final VoidCallback onToggleBookmark;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final isDark = theme.brightness == Brightness.dark;

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 8, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          topic.category.toUpperCase(),
                          style: textTheme.labelSmall?.copyWith(
                            color: isDark
                                ? AppColors.tealBright
                                : AppColors.teal,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.8,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          topic.title,
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip:
                        bookmarked ? 'Remove bookmark' : 'Bookmark topic',
                    onPressed: onToggleBookmark,
                    icon: Icon(
                      bookmarked ? Icons.star_rounded : Icons.star_border_rounded,
                      color: bookmarked
                          ? AppColors.gold
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Text(
                  topic.summary,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    height: 1.4,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Row(
                  children: [
                    StatusBadge.forStatus(status),
                    const Spacer(),
                    Icon(
                      Icons.schedule,
                      size: 14,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${topic.readMinutes} min read',
                      style: textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyTopics extends StatelessWidget {
  const _EmptyTopics({required this.query});

  final String query;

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
              Icons.search_off,
              size: 48,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 12),
            Text(
              query.trim().isEmpty
                  ? 'No topics in this category yet.'
                  : 'No topics match "${query.trim()}".',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}
