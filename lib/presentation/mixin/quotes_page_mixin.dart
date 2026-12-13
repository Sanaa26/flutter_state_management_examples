import 'package:flutter/material.dart';

import '../../data/datasourace/quotes_local_data_source.dart';
import '../../data/repositories/quote_repository_impl.dart';
import '../../domain/entities/quote.dart';
import '../../domain/usecase/get_quotes.dart';
import 'quote_navigation_mixin.dart';

class MixinQuotesPage extends StatefulWidget {
  const MixinQuotesPage({super.key});

  @override
  State<MixinQuotesPage> createState() => _MixinQuotesPageState();
}

// Uses the QuoteNavigationMixin via the 'with' keyword
class _MixinQuotesPageState extends State<MixinQuotesPage>
    with QuoteNavigationMixin<MixinQuotesPage> {
  late final GetQuotes getQuotes;
  List<Quote> quotes = [];
  bool isLoading = false;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    final localDataSource = QuotesLocalDataSource();
    final repository = QuoteRepositoryImpl(localDataSource: localDataSource);
    getQuotes = GetQuotes(repository);
    loadQuotes();
  }

  Future<void> loadQuotes() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final result = await getQuotes();
      setState(() {
        quotes = result;
        isLoading = false;
        currentIndex = 0;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage = 'Failed to load quotes';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mixin - Quotes Example'),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline,
                          size: 48, color: Colors.red),
                      const SizedBox(height: 12),
                      Text(errorMessage!),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: loadQuotes,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // Navigation & Quote Card
                      if (quotes.isNotEmpty) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.secondaryContainer,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Quote ${currentIndex + 1} of ${quotes.length}',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: theme.colorScheme.onSecondaryContainer,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.format_quote_rounded,
                                  size: 48,
                                  color: theme.colorScheme.primary
                                      .withValues(alpha: 0.7),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  '"${quotes[currentIndex].quote}"',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                    color: theme.colorScheme.onSurface,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  '— ${quotes[currentIndex].author}',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: theme.colorScheme.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        // Control Buttons invoking Mixin methods
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surfaceContainerHighest
                                .withValues(alpha: 0.5),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              IconButton.filledTonal(
                                onPressed: () => previousQuote(quotes),
                                icon: const Icon(Icons.arrow_back_rounded),
                                tooltip: 'Previous',
                              ),
                              FilledButton.icon(
                                onPressed: () => randomQuote(quotes),
                                icon: const Icon(Icons.shuffle_rounded),
                                label: const Text('Random'),
                              ),
                              IconButton.filledTonal(
                                onPressed: () => nextQuote(quotes),
                                icon: const Icon(Icons.arrow_forward_rounded),
                                tooltip: 'Next',
                              ),
                            ],
                          ),
                        ),
                      ],

                      const SizedBox(height: 24),

                      // Explanatory Section: Mixin vs Inheritance
                      _buildComparisonCard(theme),
                    ],
                  ),
                ),
    );
  }

  Widget _buildComparisonCard(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: theme.colorScheme.outlineVariant,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.lightbulb_outline_rounded,
                  color: theme.colorScheme.primary),
              const SizedBox(width: 8),
              const Text(
                'Mixin vs Inheritance in Dart',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const Divider(height: 24),
          _buildFeatureRow(
            title: 'Mixin (with)',
            description:
                'Multiple code reuse without class hierarchies. Allows sharing behavior across unrelated classes.',
            icon: Icons.extension_rounded,
            color: Colors.purple,
          ),
          const SizedBox(height: 14),
          _buildFeatureRow(
            title: 'Inheritance (extends)',
            description:
                'Single hierarchical relationship ("IS-A"). Inherits fields and methods from a single parent class.',
            icon: Icons.account_tree_rounded,
            color: Colors.blue,
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureRow({
    required String title,
    required String description,
    required IconData icon,
    required Color color,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: color,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                description,
                style: const TextStyle(fontSize: 13, height: 1.4),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
