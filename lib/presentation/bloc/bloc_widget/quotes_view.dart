import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/theme_provider.dart';
import 'quote_body.dart';

class QuotesView extends StatelessWidget {
  const QuotesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF131525),
      appBar: AppBar(
        backgroundColor: const Color(0xFF131525),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.account_tree_rounded, color: Colors.indigoAccent, size: 22),
            SizedBox(width: 8),
            Text(
              'BLoC Architecture',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          PopupMenuButton<Color>(
            icon: const Icon(Icons.palette_outlined, color: Colors.white70),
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
                icon: Icon(icon, color: Colors.white70),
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
