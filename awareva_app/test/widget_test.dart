import 'package:flutter_test/flutter_test.dart';

import 'package:awareva_app/app.dart';
import 'package:awareva_app/state/app_state.dart';

void main() {
  testWidgets('Welcome screen navigates to the topic list', (tester) async {
    final appState = AppState();
    await tester.pumpWidget(AwarevaApp(appState: appState));

    expect(find.text('Awareva'), findsOneWidget);
    expect(find.text('Know your rights. Learn Safety.'), findsOneWidget);

    await tester.tap(find.text('Explore Topics'));
    await tester.pumpAndSettle();

    expect(find.text('Topics'), findsOneWidget);
    expect(find.text('Workplace Safety'), findsOneWidget);
  });
}
