import 'package:flutter/material.dart';
import '../../domain/entities/quote.dart';

class QuoteInheritedWidget extends InheritedWidget {
  final List<Quote> quotes;
  final int currentIndex;
  final bool isLoading;
  final String? errorMessage;
  final VoidCallback onNextQuote;
  final VoidCallback onPreviousQuote;
  final VoidCallback onRandomQuote;
  final VoidCallback onRetry;

  const QuoteInheritedWidget({
    super.key,
    required this.quotes,
    required this.currentIndex,
    required this.isLoading,
    this.errorMessage,
    required this.onNextQuote,
    required this.onPreviousQuote,
    required this.onRandomQuote,
    required this.onRetry,
    required super.child,
  });

  Quote? get currentQuote =>
      quotes.isNotEmpty && currentIndex < quotes.length
          ? quotes[currentIndex]
          : null;

  static QuoteInheritedWidget? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<QuoteInheritedWidget>();
  }

  @override
  bool updateShouldNotify(QuoteInheritedWidget oldWidget) {
    return oldWidget.quotes != quotes ||
        oldWidget.currentIndex != currentIndex ||
        oldWidget.isLoading != isLoading ||
        oldWidget.errorMessage != errorMessage;
  }
}
