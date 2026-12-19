import 'dart:math';
import 'package:flutter/foundation.dart';
import '../../domain/entities/quote.dart';
import '../../domain/usecase/get_quotes.dart';

enum QuoteProviderStatus {
  initial,
  loading,
  success,
  failure,
}

class QuoteProvider extends ChangeNotifier {
  final GetQuotes getQuotes;

  QuoteProviderStatus _status = QuoteProviderStatus.initial;
  List<Quote> _quotes = [];
  int _currentIndex = 0;
  String? _errorMessage;

  QuoteProvider({required this.getQuotes});

  QuoteProviderStatus get status => _status;
  List<Quote> get quotes => _quotes;
  int get currentIndex => _currentIndex;
  String? get errorMessage => _errorMessage;

  bool get isLoading => _status == QuoteProviderStatus.loading;

  Quote? get currentQuote =>
      _quotes.isNotEmpty && _currentIndex < _quotes.length
          ? _quotes[_currentIndex]
          : null;

  Future<void> loadQuotes() async {
    _status = QuoteProviderStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _quotes = await getQuotes();
      _status = QuoteProviderStatus.success;
      _currentIndex = 0;
    } catch (e) {
      _status = QuoteProviderStatus.failure;
      _errorMessage = 'Failed to load quotes';
    }
    notifyListeners();
  }

  void nextQuote() {
    if (_quotes.isEmpty) return;
    _currentIndex = (_currentIndex + 1) % _quotes.length;
    notifyListeners();
  }

  void previousQuote() {
    if (_quotes.isEmpty) return;
    _currentIndex = (_currentIndex - 1 + _quotes.length) % _quotes.length;
    notifyListeners();
  }

  void randomQuote() {
    if (_quotes.isEmpty) return;
    final random = Random();
    _currentIndex = random.nextInt(_quotes.length);
    notifyListeners();
  }
}
