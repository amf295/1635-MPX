import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mpx_cat/widgets/emptyStateWidget.dart';

void main() {
  testWidgets('empty state shows the paw icon and its message', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: EmptyStateWidget(message: 'No favorites yet. Swipe right on a cat!'),
      ),
    ));

    expect(find.byIcon(Icons.pets), findsOneWidget);
    expect(find.text('No favorites yet. Swipe right on a cat!'), findsOneWidget);
  });
}