import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_state_management_examples/core/theme/theme_provider.dart';
import 'package:flutter_state_management_examples/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart' as p;

void main() {
  testWidgets('Splash Screen renders State Management Lab title',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: p.ChangeNotifierProvider(
          create: (_) => AppThemeProvider(),
          child: const QuotesApp(),
        ),
      ),
    );

    expect(find.text('State Management Lab'), findsOneWidget);
    expect(
      find.text('Compare BLoC, Provider, Riverpod, GetX & More'),
      findsOneWidget,
    );

    // Advance fake async timer to complete SplashScreen timer
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });
}
