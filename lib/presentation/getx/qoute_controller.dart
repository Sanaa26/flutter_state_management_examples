import 'dart:math';

import 'package:get/get.dart';

import '../../domain/entities/quote.dart';
import '../../domain/usecase/get_quotes.dart';

class QuoteController extends GetxController {
  final GetQuotes getQuotes;

  QuoteController({required this.getQuotes});

  final quotes = <Quote>[].obs;
  final isLoading = false.obs;
  final errorMessage = RxnString();
  final currentIndex = 0.obs;

  Quote? get currentQuote =>
      quotes.isNotEmpty && currentIndex.value < quotes.length
          ? quotes[currentIndex.value]
          : null;

  @override
  void onInit() {
    super.onInit();
    loadQuotes();
  }

  Future<void> loadQuotes() async {
    isLoading.value = true;
    errorMessage.value = null;

    try {
      final result = await getQuotes();
      quotes.assignAll(result);
      currentIndex.value = 0;
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = 'Failed to load quotes';
    }
  }

  void nextQuote() {
    if (quotes.isEmpty) return;
    currentIndex.value = (currentIndex.value + 1) % quotes.length;
  }

  void previousQuote() {
    if (quotes.isEmpty) return;
    currentIndex.value =
        (currentIndex.value - 1 + quotes.length) % quotes.length;
  }

  void randomQuote() {
    if (quotes.isEmpty) return;
    final random = Random();
    currentIndex.value = random.nextInt(quotes.length);
  }
}
