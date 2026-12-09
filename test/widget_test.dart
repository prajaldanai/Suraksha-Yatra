import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:suraksha_yatra/app.dart';

void main() {
  testWidgets('Splash screen opens onboarding after 3 seconds', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SurakshaYatraApp());

    expect(find.text('Suraksha Yatra'), findsOneWidget);
    expect(find.text('Report road incidents'), findsNothing);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.text('Report road incidents'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
  });

  testWidgets('Next button and swiping move between onboarding screens', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SurakshaYatraApp());
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.text('Report road incidents'), findsOneWidget);
    expect(find.text('Stay informed'), findsNothing);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(find.text('Stay informed'), findsOneWidget);
    expect(find.text('Report road incidents'), findsNothing);

    await tester.drag(find.byType(PageView), const Offset(400, 0));
    await tester.pumpAndSettle();

    expect(find.text('Report road incidents'), findsOneWidget);
    expect(find.text('Stay informed'), findsNothing);

    await tester.drag(find.byType(PageView), const Offset(-400, 0));
    await tester.pumpAndSettle();

    expect(find.text('Stay informed'), findsOneWidget);
    expect(find.text('Report road incidents'), findsNothing);
  });
}
