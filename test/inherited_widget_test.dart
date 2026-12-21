import 'package:flutter/material.dart';
import 'package:flutter_state_management_examples/domain/entities/quote.dart';
import 'package:flutter_state_management_examples/presentation/inherited_widget/quote_inherited_widget.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('QuoteInheritedWidget Unit & Widget Tests', () {
    const mockQuotes = [
      Quote(
        id: 1,
        quote: 'Life is 10% what happens to us.',
        author: 'Dennis P. Kimbro',
      ),
      Quote(
        id: 2,
        quote: 'The best way to predict the future is to create it.',
        author: 'Peter Drucker',
      ),
    ];

    test('updateShouldNotify returns false when values are identical', () {
      final widget1 = QuoteInheritedWidget(
        quotes: mockQuotes,
        currentIndex: 0,
        isLoading: false,
        errorMessage: null,
        onNextQuote: () {},
        onPreviousQuote: () {},
        onRandomQuote: () {},
        onRetry: () {},
        child: const SizedBox(),
      );

      final widget2 = QuoteInheritedWidget(
        quotes: mockQuotes,
        currentIndex: 0,
        isLoading: false,
        errorMessage: null,
        onNextQuote: () {},
        onPreviousQuote: () {},
        onRandomQuote: () {},
        onRetry: () {},
        child: const SizedBox(),
      );

      expect(widget2.updateShouldNotify(widget1), isFalse);
    });

    test('updateShouldNotify returns true when currentIndex changes', () {
      final widget1 = QuoteInheritedWidget(
        quotes: mockQuotes,
        currentIndex: 0,
        isLoading: false,
        errorMessage: null,
        onNextQuote: () {},
        onPreviousQuote: () {},
        onRandomQuote: () {},
        onRetry: () {},
        child: const SizedBox(),
      );

      final widget2 = QuoteInheritedWidget(
        quotes: mockQuotes,
        currentIndex: 1,
        isLoading: false,
        errorMessage: null,
        onNextQuote: () {},
        onPreviousQuote: () {},
        onRandomQuote: () {},
        onRetry: () {},
        child: const SizedBox(),
      );

      expect(widget2.updateShouldNotify(widget1), isTrue);
    });

    test('updateShouldNotify returns true when isLoading changes', () {
      final widget1 = QuoteInheritedWidget(
        quotes: mockQuotes,
        currentIndex: 0,
        isLoading: false,
        errorMessage: null,
        onNextQuote: () {},
        onPreviousQuote: () {},
        onRandomQuote: () {},
        onRetry: () {},
        child: const SizedBox(),
      );

      final widget2 = QuoteInheritedWidget(
        quotes: mockQuotes,
        currentIndex: 0,
        isLoading: true,
        errorMessage: null,
        onNextQuote: () {},
        onPreviousQuote: () {},
        onRandomQuote: () {},
        onRetry: () {},
        child: const SizedBox(),
      );

      expect(widget2.updateShouldNotify(widget1), isTrue);
    });

    test('currentQuote returns correct item based on currentIndex', () {
      final inherited = QuoteInheritedWidget(
        quotes: mockQuotes,
        currentIndex: 1,
        isLoading: false,
        onNextQuote: () {},
        onPreviousQuote: () {},
        onRandomQuote: () {},
        onRetry: () {},
        child: const SizedBox(),
      );

      expect(inherited.currentQuote, equals(mockQuotes[1]));
    });

    testWidgets('Child widget accesses QuoteInheritedWidget data via BuildContext',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: QuoteInheritedWidget(
            quotes: mockQuotes,
            currentIndex: 0,
            isLoading: false,
            errorMessage: null,
            onNextQuote: () {},
            onPreviousQuote: () {},
            onRandomQuote: () {},
            onRetry: () {},
            child: Builder(
              builder: (context) {
                final inherited = QuoteInheritedWidget.of(context);
                return Text(inherited?.currentQuote?.quote ?? 'No Quote');
              },
            ),
          ),
        ),
      );

      expect(find.text('Life is 10% what happens to us.'), findsOneWidget);
    });

    testWidgets('Triggering callbacks from child widget notifies parent listeners',
        (WidgetTester tester) async {
      bool nextCalled = false;

      await tester.pumpWidget(
        MaterialApp(
          home: QuoteInheritedWidget(
            quotes: mockQuotes,
            currentIndex: 0,
            isLoading: false,
            onNextQuote: () => nextCalled = true,
            onPreviousQuote: () {},
            onRandomQuote: () {},
            onRetry: () {},
            child: Builder(
              builder: (context) {
                return ElevatedButton(
                  onPressed: () {
                    QuoteInheritedWidget.of(context)?.onNextQuote();
                  },
                  child: const Text('Next'),
                );
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('Next'));
      await tester.pump();

      expect(nextCalled, isTrue);
    });
  });
}
