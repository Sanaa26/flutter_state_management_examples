import 'package:equatable/equatable.dart';

abstract class QuoteEvent extends Equatable {
  const QuoteEvent();

  @override
  List<Object?> get props => [];
}

class LoadQuotes extends QuoteEvent {}

class NextQuote extends QuoteEvent {}

class PreviousQuote extends QuoteEvent {}

class RandomQuote extends QuoteEvent {}
