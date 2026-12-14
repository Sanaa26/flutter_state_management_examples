import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart' as p;

import '../../core/theme/theme_provider.dart';
import '../../data/datasourace/quotes_local_data_source.dart';
import '../../data/repositories/quote_repository_impl.dart';
import '../../domain/usecase/get_quotes.dart';
import 'qoute_controller.dart';

class GetXQuotesPage extends StatelessWidget {
  const GetXQuotesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final localDataSource = QuotesLocalDataSource();
    final repository = QuoteRepositoryImpl(localDataSource: localDataSource);
    final getQuotes = GetQuotes(repository);

    final controller = Get.put(QuoteController(getQuotes: getQuotes));

    return Scaffold(
      appBar: AppBar(
        title: const Text('GetX - Quotes'),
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
              const PopupMenuItem(
                value: Colors.deepOrange,
                child: Row(
                  children: [
                    Icon(Icons.circle, color: Colors.deepOrange),
                    SizedBox(width: 8),
                    Text('Deep Orange'),
                  ],
                ),
              ),
            ],
          ),
          p.Consumer<AppThemeProvider>(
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
      body: Obx(() {
        final theme = Theme.of(context);

        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.value != null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.red),
                const SizedBox(height: 12),
                Text(controller.errorMessage.value!),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: controller.loadQuotes,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        if (controller.quotes.isEmpty) {
          return const Center(child: Text('No quotes available'));
        }

        final quote = controller.currentQuote!;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            children: [
              // Index Badge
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
                  'Quote ${controller.currentIndex.value + 1} of ${controller.quotes.length}',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSecondaryContainer,
                    fontSize: 13,
                  ),
                ),
              ),

              const Spacer(),

              // Main Quote Card
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.format_quote_rounded,
                        size: 56,
                        color: theme.colorScheme.primary.withValues(alpha: 0.7),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        '"${quote.quote}"',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          height: 1.4,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 24,
                            height: 2,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            quote.author,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            width: 24,
                            height: 2,
                            color: theme.colorScheme.primary,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const Spacer(),

              // Action Controls
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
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
                      onPressed: controller.previousQuote,
                      icon: const Icon(Icons.arrow_back_rounded),
                      tooltip: 'Previous Quote',
                    ),
                    FilledButton.icon(
                      onPressed: controller.randomQuote,
                      icon: const Icon(Icons.shuffle_rounded),
                      label: const Text('Random'),
                    ),
                    IconButton.filledTonal(
                      onPressed: controller.nextQuote,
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
      }),
    );
  }
}
