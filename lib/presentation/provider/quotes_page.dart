import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/theme_provider.dart';
import '../../data/datasourace/quotes_local_data_source.dart';
import '../../data/repositories/quote_repository_impl.dart';
import '../../domain/usecase/get_quotes.dart';
import 'quote_provider.dart';

class ProviderQuotesPage extends StatelessWidget {
  const ProviderQuotesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final localDataSource = QuotesLocalDataSource();
    final repository = QuoteRepositoryImpl(localDataSource: localDataSource);
    final getQuotes = GetQuotes(repository);

    return ChangeNotifierProvider(
      create: (_) => QuoteProvider(getQuotes: getQuotes)..loadQuotes(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Provider Pattern'),
          centerTitle: true,
          actions: [
            PopupMenuButton<Color>(
              icon: const Icon(Icons.palette_outlined),
              tooltip: 'Change Theme Color',
              onSelected: (color) {
                context.read<AppThemeProvider>().changeSeedColor(color);
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: Colors.deepPurple,
                  child: Row(
                    children: [
                      Icon(Icons.circle, color: Colors.deepPurple),
                      SizedBox(width: 8),
                      Text('Deep Purple'),
                    ],
                  ),
                ),
                const PopupMenuItem(
                  value: Colors.teal,
                  child: Row(
                    children: [
                      Icon(Icons.circle, color: Colors.teal),
                      SizedBox(width: 8),
                      Text('Teal'),
                    ],
                  ),
                ),
                const PopupMenuItem(
                  value: Colors.indigo,
                  child: Row(
                    children: [
                      Icon(Icons.circle, color: Colors.indigo),
                      SizedBox(width: 8),
                      Text('Indigo'),
                    ],
                  ),
                ),
              ],
            ),
            Consumer<AppThemeProvider>(
              builder: (context, themeProvider, child) {
                IconData icon;
                if (themeProvider.themeMode == ThemeMode.dark) {
                  icon = Icons.dark_mode_rounded;
                } else if (themeProvider.themeMode == ThemeMode.light) {
                  icon = Icons.light_mode_rounded;
                } else {
                  icon = Icons.brightness_auto_rounded;
                }

                return IconButton(
                  icon: Icon(icon),
                  tooltip:
                      'Theme: ${themeProvider.themeMode.name.toUpperCase()}',
                  onPressed: () {
                    themeProvider.toggleThemeMode();
                  },
                );
              },
            ),
          ],
        ),
        body: Consumer<QuoteProvider>(
          builder: (context, provider, child) {
            final theme = Theme.of(context);

            if (provider.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (provider.errorMessage != null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline,
                        size: 48, color: Colors.red),
                    const SizedBox(height: 12),
                    Text(provider.errorMessage!),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<QuoteProvider>().loadQuotes();
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            if (provider.quotes.isEmpty) {
              return const Center(child: Text('No quotes available'));
            }

            final quote = provider.quotes[provider.currentIndex];

            return Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                children: [
                  // Top Provider Chip
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color:
                              theme.colorScheme.primary.withValues(alpha: 0.12),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.layers_rounded,
                          size: 18,
                          color: theme.colorScheme.onPrimaryContainer,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'CHANGENOTIFIER PROVIDER • ${provider.currentIndex + 1} / ${provider.quotes.length}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onPrimaryContainer,
                            fontSize: 12,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  // Royal Curved Floating Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          theme.colorScheme.primaryContainer,
                          theme.colorScheme.surface,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: BorderRadius.circular(32),
                      border: Border.all(
                        color: theme.colorScheme.primary.withValues(alpha: 0.2),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color:
                              theme.colorScheme.primary.withValues(alpha: 0.15),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.format_quote_rounded,
                          size: 56,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '"${quote.quote}"',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            height: 1.45,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Chip(
                          avatar: CircleAvatar(
                            backgroundColor: theme.colorScheme.primary,
                            child: const Icon(
                              Icons.person_rounded,
                              size: 14,
                              color: Colors.white,
                            ),
                          ),
                          label: Text(
                            quote.author,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  // Action Controls
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.secondaryContainer
                          .withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        IconButton.filledTonal(
                          onPressed: () {
                            context.read<QuoteProvider>().previousQuote();
                          },
                          icon: const Icon(Icons.arrow_back_rounded),
                          tooltip: 'Previous Quote',
                        ),
                        FilledButton.icon(
                          onPressed: () {
                            context.read<QuoteProvider>().randomQuote();
                          },
                          icon: const Icon(Icons.shuffle_rounded),
                          label: const Text('Random'),
                        ),
                        IconButton.filledTonal(
                          onPressed: () {
                            context.read<QuoteProvider>().nextQuote();
                          },
                          icon: const Icon(Icons.arrow_forward_rounded),
                          tooltip: 'Next Quote',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
