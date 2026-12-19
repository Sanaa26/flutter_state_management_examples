import 'dart:math';

import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasourace/quotes_local_data_source.dart';
import '../../data/repositories/quote_repository_impl.dart';
import '../../domain/entities/quote.dart';
import '../../domain/usecase/get_quotes.dart';

enum RiverpodQuoteStatus { initial, loading, success, failure }

class RiverpodQuoteState extends Equatable {
  final RiverpodQuoteStatus status;
  final List<Quote> quotes;
  final int currentIndex;
  final String? errorMessage;

  const RiverpodQuoteState({
    this.status = RiverpodQuoteStatus.initial,
    this.quotes = const [],
    this.currentIndex = 0,
    this.errorMessage,
  });

  Quote? get currentQuote =>
      quotes.isNotEmpty && currentIndex < quotes.length
          ? quotes[currentIndex]
          : null;

  RiverpodQuoteState copyWith({
    RiverpodQuoteStatus? status,
    List<Quote>? quotes,
    int? currentIndex,
    String? errorMessage,
  }) {
    return RiverpodQuoteState(
      status: status ?? this.status,
      quotes: quotes ?? this.quotes,
      currentIndex: currentIndex ?? this.currentIndex,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, quotes, currentIndex, errorMessage];
}

final quotesLocalDataSourceProvider = Provider<QuotesLocalDataSource>((ref) {
  return QuotesLocalDataSource();
});

final quoteRepositoryProvider = Provider<QuoteRepositoryImpl>((ref) {
  final dataSource = ref.watch(quotesLocalDataSourceProvider);
  return QuoteRepositoryImpl(localDataSource: dataSource);
});

final getQuotesUseCaseProvider = Provider<GetQuotes>((ref) {
  final repository = ref.watch(quoteRepositoryProvider);
  return GetQuotes(repository);
});

final quoteNotifierProvider =
    StateNotifierProvider<QuoteNotifier, RiverpodQuoteState>((ref) {
  final getQuotes = ref.watch(getQuotesUseCaseProvider);
  return QuoteNotifier(getQuotes: getQuotes);
});

class QuoteNotifier extends StateNotifier<RiverpodQuoteState> {
  final GetQuotes getQuotes;

  QuoteNotifier({required this.getQuotes})
      : super(const RiverpodQuoteState()) {
    loadQuotes();
  }

  Future<void> loadQuotes() async {
    state = state.copyWith(
      status: RiverpodQuoteStatus.loading,
      errorMessage: null,
    );

    try {
      final quotes = await getQuotes();
      state = state.copyWith(
        status: RiverpodQuoteStatus.success,
        quotes: quotes,
        currentIndex: 0,
      );
    } catch (e) {
      state = state.copyWith(
        status: RiverpodQuoteStatus.failure,
        errorMessage: 'Failed to load quotes',
      );
    }
  }

  void nextQuote() {
    if (state.quotes.isEmpty) return;
    final nextIndex = (state.currentIndex + 1) % state.quotes.length;
    state = state.copyWith(currentIndex: nextIndex);
  }

  void previousQuote() {
    if (state.quotes.isEmpty) return;
    final prevIndex =
        (state.currentIndex - 1 + state.quotes.length) % state.quotes.length;
    state = state.copyWith(currentIndex: prevIndex);
  }

  void randomQuote() {
    if (state.quotes.isEmpty) return;
    final random = Random();
    final randomIndex = random.nextInt(state.quotes.length);
    state = state.copyWith(currentIndex: randomIndex);
  }
}
