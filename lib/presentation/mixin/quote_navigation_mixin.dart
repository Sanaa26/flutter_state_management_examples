import 'dart:math';
import 'package:flutter/material.dart';

import '../../domain/entities/quote.dart';

/// A reusable Mixin that provides quote index navigation & shuffle behavior
/// to any StatefulWidget State without requiring single-class inheritance.
mixin QuoteNavigationMixin<T extends StatefulWidget> on State<T> {
  int currentIndex = 0;

  void nextQuote(List<Quote> quotes) {
    if (quotes.isEmpty) return;
    setState(() {
      currentIndex = (currentIndex + 1) % quotes.length;
    });
  }

  void previousQuote(List<Quote> quotes) {
    if (quotes.isEmpty) return;
    setState(() {
      currentIndex = (currentIndex - 1 + quotes.length) % quotes.length;
    });
  }

  void randomQuote(List<Quote> quotes) {
    if (quotes.isEmpty) return;
    final random = Random();
    setState(() {
      currentIndex = random.nextInt(quotes.length);
    });
  }
}
