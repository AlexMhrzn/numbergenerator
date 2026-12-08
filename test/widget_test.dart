import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:homework/main.dart';

void main() {
  testWidgets('game plays ten rounds and can be restarted', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Number Generator'), findsOneWidget);
    expect(find.text('Rounds played: 0/10'), findsOneWidget);

    for (int round = 1; round <= 10; round++) {
      final List<int> numbers = tester
          .widgetList<ElevatedButton>(find.byType(ElevatedButton))
          .take(2)
          .map((button) {
            final Text text = button.child! as Text;
            return int.parse(text.data!);
          })
          .toList();

      expect(numbers[0], inInclusiveRange(1, 100));
      expect(numbers[1], inInclusiveRange(1, 100));
      expect(numbers[0], isNot(numbers[1]));

      final int smallerNumber = numbers[0] < numbers[1]
          ? numbers[0]
          : numbers[1];
      await tester.tap(find.widgetWithText(ElevatedButton, '$smallerNumber'));
      await tester.pump();

      expect(find.text('Incorrect: $round'), findsOneWidget);
      expect(find.text('Rounds played: $round/10'), findsOneWidget);
    }

    expect(find.text('YOU LOSE!'), findsOneWidget);
    expect(find.text('Restart'), findsOneWidget);

    await tester.tap(find.text('Restart'));
    await tester.pump();

    expect(find.text('Correct: 0'), findsOneWidget);
    expect(find.text('Incorrect: 0'), findsOneWidget);
    expect(find.text('Rounds played: 0/10'), findsOneWidget);
    expect(find.text('YOU LOSE!'), findsNothing);
  });

  testWidgets('seven correct answers win the game', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    for (int round = 1; round <= 10; round++) {
      final List<int> numbers = tester
          .widgetList<ElevatedButton>(find.byType(ElevatedButton))
          .take(2)
          .map((button) {
            final Text text = button.child! as Text;
            return int.parse(text.data!);
          })
          .toList();

      final bool shouldBeCorrect = round <= 7;
      final int chosenNumber = shouldBeCorrect
          ? (numbers[0] > numbers[1] ? numbers[0] : numbers[1])
          : (numbers[0] < numbers[1] ? numbers[0] : numbers[1]);
      await tester.tap(find.widgetWithText(ElevatedButton, '$chosenNumber'));
      await tester.pump();
    }

    expect(find.text('Correct: 7'), findsOneWidget);
    expect(find.text('Incorrect: 3'), findsOneWidget);
    expect(find.text('YOU WIN!'), findsOneWidget);
  });
}
