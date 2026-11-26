import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:exercise/main.dart';
import 'package:exercise/data_ex4/jokes.dart';

void main() {
  test('There are at least 20 jokes with unique IDs', () {
    expect(jokes.length, greaterThanOrEqualTo(20));
    expect(jokes.map((joke) => joke.id).toSet().length, jokes.length);
  });

  testWidgets('Favorite moves between cards, clears, and list scrolls', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: JokesScreen()));
    expect(find.byIcon(Icons.favorite), findsNothing);

    final firstCard = find.widgetWithText(FavoriteCard, jokes.first.title);
    final secondCard = find.widgetWithText(FavoriteCard, jokes[1].title);
    final firstButton = find.descendant(
      of: firstCard,
      matching: find.byType(IconButton),
    );
    final secondButton = find.descendant(
      of: secondCard,
      matching: find.byType(IconButton),
    );

    await tester.tap(firstButton);
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(
      find.descendant(of: firstCard, matching: find.byIcon(Icons.favorite)),
      findsOneWidget,
    );

    await tester.tap(secondButton);
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(
      find.descendant(
        of: firstCard,
        matching: find.byIcon(Icons.favorite_border),
      ),
      findsOneWidget,
    );

    await tester.tap(secondButton);
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsNothing);

    await tester.scrollUntilVisible(find.text(jokes.last.title), 300);
    expect(find.text(jokes.last.title), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
