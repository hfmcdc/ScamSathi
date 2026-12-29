import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scamsathi/main.dart';

void main() {
  testWidgets('bottom bar switches tabs', (tester) async {
    await tester.pumpWidget(const ScamSathiApp());
    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.text('No checks yet.'), findsOneWidget);

    await tester.tap(find.text('Get help'));
    await tester.pumpAndSettle();
    expect(find.textContaining('1930'), findsOneWidget);
  });

  testWidgets('works on a small phone with very large text', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);

    await tester.pumpWidget(const ScamSathiApp());
    await tester.scrollUntilVisible(
      find.text('Check a link'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Check a link'));
    await tester.pumpAndSettle();
    expect(find.text('This screen is not built yet.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
