import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

import '../../core/theme/theme_provider.dart';
import '../../data/datasourace/quotes_local_data_source.dart';
import '../../data/repositories/quote_repository_impl.dart';
import '../../domain/usecase/get_quotes.dart';
import 'qoute_cubit.dart';
import 'qoute_state.dart';

class CubitQuotesPage extends StatelessWidget {
  const CubitQuotesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final localDataSource = QuotesLocalDataSource();
    final repository = QuoteRepositoryImpl(localDataSource: localDataSource);
    final getQuotes = GetQuotes(repository);

    return BlocProvider(
      create: (_) => QuoteCubit(getQuotes: getQuotes)..loadQuotes(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Cubit Light BLoC'),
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
                  value: Colors.cyan,
                  child: Row(
                    children: [
                      Icon(Icons.circle, color: Colors.cyan),
                      SizedBox(width: 8),
                      Text('Cyan'),
                    ],
                  ),
                ),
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
                      'Theme Mode: ${themeProvider.themeMode.name.toUpperCase()}',
                  onPressed: () {
                    themeProvider.toggleThemeMode();
                  },
                );
              },
            ),
          ],
        ),
        body: BlocBuilder<QuoteCubit, CubitQuoteState>(
          builder: (context, state) {
            final theme = Theme.of(context);

            if (state.status == CubitQuoteStatus.loading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.status == CubitQuoteStatus.failure) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.widgets_rounded,
                        size: 52, color: Colors.cyan),
                    const SizedBox(height: 12),
                    Text(state.errorMessage ?? 'Cubit state error'),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<QuoteCubit>().loadQuotes();
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            if (state.quotes.isEmpty) {
              return const Center(child: Text('No quotes available'));
            }

            final quote = state.quotes[state.currentIndex];

            return Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                children: [
                  // Cubit Pill Badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.cyan.shade50,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Colors.cyan.shade300,
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.widgets_rounded,
                          size: 18,
                          color: Colors.cyan.shade800,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'CUBIT STATE EMITTER • ${state.currentIndex + 1} / ${state.quotes.length}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.cyan.shade900,
                            fontSize: 12,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  // Geometric Cubit Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(
                        color: Colors.cyan.shade400.withValues(alpha: 0.5),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.cyan.shade900.withValues(alpha: 0.08),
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
                          size: 52,
                          color: Colors.cyan.shade700,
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
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.cyan.shade100.withValues(alpha: 0.5),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '— ${quote.author}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: Colors.cyan.shade900,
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
                      color: Colors.cyan.shade50.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        IconButton.filledTonal(
                          onPressed: () {
                            context.read<QuoteCubit>().previousQuote();
                          },
                          icon: const Icon(Icons.arrow_back_rounded),
                          tooltip: 'Previous Quote',
                        ),
                        FilledButton.icon(
                          onPressed: () {
                            context.read<QuoteCubit>().randomQuote();
                          },
                          icon: const Icon(Icons.shuffle_rounded),
                          label: const Text('Random'),
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.cyan.shade800,
                            foregroundColor: Colors.white,
                          ),
                        ),
                        IconButton.filledTonal(
                          onPressed: () {
                            context.read<QuoteCubit>().nextQuote();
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
