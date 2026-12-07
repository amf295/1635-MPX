import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mpx_cat/widgets/errorStateWidget.dart';

void main() {
  testWidgets('error state shows its message and a Retry button', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: ErrorStateWidget(message: 'Could not load cats.', onRetry: () {}),
      ),
    ));

    expect(find.text('Something went wrong'), findsOneWidget);
    expect(find.text('Could not load cats.'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('tapping Retry calls the retry callback', (tester) async {
    var taps = 0;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: ErrorStateWidget(message: 'x', onRetry: () => taps++),
      ),
    ));

    await tester.tap(find.text('Retry'));
    await tester.pump();

    expect(taps, 1);
  });
}