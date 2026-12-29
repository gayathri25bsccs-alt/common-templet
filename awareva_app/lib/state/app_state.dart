import 'package:flutter/foundation.dart';

import '../services/local_storage.dart';

/// App-wide state for bookmarked topics and best quiz scores.
///
/// Persists changes locally as JSON with [LocalStorage] so everything works
/// offline.
class AppState extends ChangeNotifier {
  AppState({LocalStorage? storage}) : _storage = storage ?? const LocalStorage();

  final LocalStorage _storage;

  final Set<String> _bookmarks = <String>{};
  final Map<String, int> _bestScores = <String, int>{};

  bool _loaded = false;
  String? _lastSaveError;

  /// Whether persisted data has been loaded from disk.
  bool get isLoaded => _loaded;

  /// A message describing the last failed save, or `null` when saves succeed.
  String? get lastSaveError => _lastSaveError;

  /// Ids of all bookmarked topics.
  Set<String> get bookmarks => Set.unmodifiable(_bookmarks);

  /// Best score per topic id.
  Map<String, int> get bestScores => Map.unmodifiable(_bestScores);

  /// Loads bookmarks and best scores from local storage.
  ///
  /// Never throws: corrupt or unreadable data falls back to empty state.
  Future<void> load() async {
    final stored = await _storage.load();

    _bookmarks
      ..clear()
      ..addAll(stored.bookmarks);
    _bestScores
      ..clear()
      ..addAll(stored.bestScores);

    _loaded = true;
    notifyListeners();
  }

  /// Whether the topic with [topicId] is bookmarked.
  bool isBookmarked(String topicId) => _bookmarks.contains(topicId);

  /// Adds or removes [topicId] from bookmarks and persists the change.
  Future<void> toggleBookmark(String topicId) async {
    if (!_bookmarks.remove(topicId)) {
      _bookmarks.add(topicId);
    }
    notifyListeners();
    await _persist();
  }

  /// Best score for [topicId], or 0 if the quiz has not been attempted.
  int getBestScore(String topicId) => _bestScores[topicId] ?? 0;

  /// Stores [score] for [topicId] if it beats the current best score.
  ///
  /// Returns `true` when a new best score was recorded.
  Future<bool> setBestScore(String topicId, int score) async {
    final current = getBestScore(topicId);
    if (score <= current) {
      return false;
    }

    _bestScores[topicId] = score;
    notifyListeners();
    await _persist();
    return true;
  }

  /// Writes the current state to local storage, recording any failure.
  Future<void> _persist() async {
    final ok = await _storage.save(
      bookmarks: _bookmarks,
      bestScores: _bestScores,
    );
    final message = ok ? null : 'Could not save your progress locally.';
    if (message != _lastSaveError) {
      _lastSaveError = message;
      notifyListeners();
    }
  }
}
