import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mpx_cat/models/catModel.dart';
import 'package:mpx_cat/widgets/catCardWidget.dart';

void main() {
  testWidgets('cat card shows the breed name, origin, and temperament',
      (tester) async {
    const cat = CatModel(
      id: 'abys',
      name: 'Abyssinian',
      origin: 'Egypt',
      temperament: 'Active, Energetic, Curious',
    );

    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: SizedBox(height: 500, child: CatCardWidget(cat: cat))),
    ));

    expect(find.text('Abyssinian'), findsOneWidget);
    expect(find.text('Egypt'), findsOneWidget);
    expect(find.text('Active, Energetic, Curious'), findsOneWidget);
    // No photo URL, so the card falls back to the paw placeholder.
    expect(find.byIcon(Icons.pets), findsOneWidget);
    // The swipe stamps are part of the card.
    expect(find.text('LIKE'), findsOneWidget);
    expect(find.text('NOPE'), findsOneWidget);
  });
}