import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart' as p;

import 'core/theme/theme_provider.dart';
import 'core/utils/app_routes.dart';
import 'data/service/firebase_messaging_service.dart';
import 'data/service/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase (safely catch if config missing)
  try {
    await Firebase.initializeApp();
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  } catch (e) {
    debugPrint('Firebase initialization skipped or failed: $e');
  }

  // Initialize notification service
  try {
    await NotificationService.instance.initialize();
  } catch (e) {
    debugPrint('Notification service initialization skipped or failed: $e');
  }

  runApp(
    ProviderScope(
      child: p.ChangeNotifierProvider(
        create: (_) => AppThemeProvider(),
        child: const QuotesApp(),
      ),
    ),
  );
}

class QuotesApp extends StatelessWidget {
  const QuotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return p.Consumer<AppThemeProvider>(
      builder: (context, themeProvider, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'State Management Examples',
          theme: themeProvider.lightTheme,
          darkTheme: themeProvider.darkTheme,
          themeMode: themeProvider.themeMode,
          initialRoute: AppRoutes.dashboard,
          routes: AppRoutes.getRoutes(),
        );
      },
    );
  }
}
