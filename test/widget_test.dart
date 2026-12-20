import 'package:fire_fighter/views/screens/launch/safety/battery_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('battery warning is non-dismissible and requires Agree', (
    WidgetTester tester,
  ) async {
    late BuildContext ctx;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (c) {
            ctx = c;
            return const Scaffold(body: Text('main page'));
          },
        ),
      ),
    );

    showBatterySafetyDialogIfNeeded(ctx);
    await tester.pumpAndSettle();

    expect(find.text('CAUTION: Vehicle Battery Safety'), findsOneWidget);
    expect(find.textContaining('electrical shock'), findsOneWidget);

    // Tapping outside the dialog must not dismiss it.
    await tester.tapAt(const Offset(2, 2));
    await tester.pumpAndSettle();
    expect(find.text('CAUTION: Vehicle Battery Safety'), findsOneWidget);

    // System back must not dismiss it.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('CAUTION: Vehicle Battery Safety'), findsOneWidget);

    // Agree closes it.
    final agree = find.byKey(const Key('battery-safety-ok-button'));
    await tester.ensureVisible(agree);
    await tester.tap(agree);
    await tester.pumpAndSettle();
    expect(find.text('CAUTION: Vehicle Battery Safety'), findsNothing);

    // Same session: does not show again.
    showBatterySafetyDialogIfNeeded(ctx);
    await tester.pumpAndSettle();
    expect(find.text('CAUTION: Vehicle Battery Safety'), findsNothing);
  });
}
