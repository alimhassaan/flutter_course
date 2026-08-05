// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_complete_project/core/routing/app_router.dart';
import 'package:flutter_complete_project/doc_app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_complete_project/core/di/dependency_injection.dart';


void main() {
  testWidgets('App builds without errors', (WidgetTester tester) async {
    // Register dependencies and build the app.
    await setupGetIt();
    await tester.pumpWidget(DocApp(
      appRouter: AppRouter(),
    ));

    // Let animations settle and ensure the app is present.
    await tester.pumpAndSettle();
    expect(find.byType(DocApp), findsOneWidget);
  });
}
