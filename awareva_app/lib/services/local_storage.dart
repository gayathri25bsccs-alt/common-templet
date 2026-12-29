import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Data persisted by [LocalStorage] as a single JSON document.
@immutable
class StoredState {
  const StoredState({
    this.bookmarks = const <String>{},
    this.bestScores = const <String, int>{},
  });

  final Set<String> bookmarks;
  final Map<String, int> bestScores;
}

/// Saves and loads AwareVA state as JSON in [SharedPreferences].
///
/// All operations catch storage and decoding errors and fall back to safe
/// defaults so the app keeps working offline.
class LocalStorage {
  const LocalStorage({this.key = defaultKey});

  static const String defaultKey = 'awareva.state.v1';

  final String key;

  /// Reads the saved state. Returns an empty [StoredState] when nothing is
  /// stored or when the stored JSON is missing, corrupt or unreadable.
  Future<StoredState> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(key);
      if (raw == null || raw.isEmpty) {
        return const StoredState();
      }

      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) {
        debugPrint('LocalStorage: ignoring non-object JSON payload.');
        return const StoredState();
      }

      final bookmarks = <String>{};
      final rawBookmarks = decoded['bookmarks'];
      if (rawBookmarks is List) {
        for (final entry in rawBookmarks) {
          if (entry is String && entry.isNotEmpty) {
            bookmarks.add(entry);
          }
        }
      }

      final bestScores = <String, int>{};
      final rawScores = decoded['bestScores'];
      if (rawScores is Map) {
        rawScores.forEach((topicId, score) {
          if (topicId is String && score is num) {
            bestScores[topicId] = score.toInt();
          }
        });
      }

      return StoredState(bookmarks: bookmarks, bestScores: bestScores);
    } catch (error, stackTrace) {
      debugPrint('LocalStorage: failed to load state: $error');
      debugPrintStack(stackTrace: stackTrace);
      return const StoredState();
    }
  }

  /// Writes [bookmarks] and [bestScores] as JSON.
  ///
  /// Returns `true` on success and `false` when the write fails.
  Future<bool> save({
    required Set<String> bookmarks,
    required Map<String, int> bestScores,
  }) async {
    try {
      final payload = jsonEncode({
        'bookmarks': bookmarks.toList()..sort(),
        'bestScores': bestScores,
      });
      final prefs = await SharedPreferences.getInstance();
      return await prefs.setString(key, payload);
    } catch (error, stackTrace) {
      debugPrint('LocalStorage: failed to save state: $error');
      debugPrintStack(stackTrace: stackTrace);
      return false;
    }
  }

  /// Removes the saved state.
  Future<bool> clear() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.remove(key);
    } catch (error) {
      debugPrint('LocalStorage: failed to clear state: $error');
      return false;
    }
  }
}
