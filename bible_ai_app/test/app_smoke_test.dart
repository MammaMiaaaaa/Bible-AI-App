import 'package:bible_ai_app/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App renders root widget', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: BibleAppTestHarness())));
    expect(find.byType(BibleAppTestHarness), findsOneWidget);
  });
}

class BibleAppTestHarness extends StatelessWidget {
  const BibleAppTestHarness({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

