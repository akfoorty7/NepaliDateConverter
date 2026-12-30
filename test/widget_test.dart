import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nepalidateconverter/main.dart';

void main() {
  testWidgets('converts AD to BS by default', (tester) async {
    await tester.pumpWidget(const DateConverter());
    await tester.enterText(find.byType(TextField), '2024-04-13');
    await tester.pump();

    expect(find.text('Date (BS): 2081-01-01'), findsOneWidget);
  });

  testWidgets('converts BS to AD after switching direction', (tester) async {
    await tester.pumpWidget(const DateConverter());
    await tester.tap(find.text('AD to BS'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('BS to AD').last);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '2081-01-01');
    await tester.pump();

    expect(find.text('Date (AD): 2024-04-13'), findsOneWidget);
  });

  testWidgets('does not crash on partial input', (tester) async {
    await tester.pumpWidget(const DateConverter());
    await tester.enterText(find.byType(TextField), '2');
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(find.text('Enter a valid date'), findsNothing);
  });

  testWidgets('shows an error for a date that does not exist', (tester) async {
    await tester.pumpWidget(const DateConverter());
    await tester.enterText(find.byType(TextField), '2023-02-29');
    await tester.pump();

    expect(find.text('Enter a valid date'), findsOneWidget);
  });
}
