import 'package:material_ui/material_ui.dart';

import 'data/sample_questions.dart';
import 'data/sample_topics.dart';
import 'models/topic.dart';
import 'screens/quick_reference_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/topic_detail_screen.dart';
import 'screens/topic_list_screen.dart';
import 'screens/welcome_screen.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

/// Root widget that owns [AppState] and wires screen navigation.
///
/// Flow: Welcome -> Topic List -> Topic Detail -> Quiz / Quick Reference
/// -> back.
class AwarevaApp extends StatefulWidget {
  const AwarevaApp({super.key, this.appState});

  /// Optional state instance, useful for tests. When omitted the app creates
  /// and loads its own.
  final AppState? appState;

  @override
  State<AwarevaApp> createState() => _AwarevaAppState();
}

class _AwarevaAppState extends State<AwarevaApp> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  late final AppState _appState;
  late final bool _ownsAppState;

  @override
  void initState() {
    super.initState();
    _ownsAppState = widget.appState == null;
    _appState = widget.appState ?? AppState();
    if (_ownsAppState) {
      _appState.load();
    }
  }

  @override
  void dispose() {
    if (_ownsAppState) {
      _appState.dispose();
    }
    super.dispose();
  }

  Future<void> _push(Widget page) {
    final navigator = _navigatorKey.currentState;
    if (navigator == null) {
      return Future.value();
    }
    return navigator.push<void>(MaterialPageRoute<void>(builder: (_) => page));
  }

  void _openTopicList() {
    _push(
      TopicListScreen(
        topics: sampleTopics,
        appState: _appState,
        onTopicTap: _openTopicDetail,
      ),
    );
  }

  void _openTopicDetail(Topic topic) {
    _push(
      TopicDetailScreen(
        topic: topic,
        appState: _appState,
        onStartQuiz: () => _openQuiz(topic),
        onQuickReference: () => _openQuickReference(topic),
      ),
    );
  }

  void _openQuiz(Topic topic) {
    final questions = sampleQuestions
        .where((q) => q.topicId == topic.id)
        .toList(growable: false);
    if (questions.isEmpty) {
      return; // Button is disabled in this case; guard anyway.
    }
    _push(
      QuizScreen(
        topic: topic,
        appState: _appState,
        questions: questions,
      ),
    );
  }

  void _openQuickReference(Topic topic) {
    _push(QuickReferenceScreen(topic: topic));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Awareva',
      debugShowCheckedModeBanner: false,
      navigatorKey: _navigatorKey,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: WelcomeScreen(onExplore: _openTopicList),
    );
  }
}
