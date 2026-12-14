import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/theme_provider.dart';
import 'quote_body.dart';

class QuotesView extends StatelessWidget {
  const QuotesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BLoC - Quotes'),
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
      body: const QuoteBody(),
    );
  }
}
