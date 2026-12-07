import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:my_application/main.dart';

void main() {
  testWidgets('DemoHomePage renders initial tasks and filters', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: MyApp()));

    expect(find.text('Riverpod Task Demo'), findsOneWidget);
    expect(find.text('Explore Riverpod 3 Notifier'), findsOneWidget);
    expect(find.text('Build Demo UI Components'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilterChip, 'Pending'));
    await tester.pumpAndSettle();

    expect(find.text('Explore Riverpod 3 Notifier'), findsOneWidget);
    expect(find.text('Build Demo UI Components'), findsNothing);
  });
}
