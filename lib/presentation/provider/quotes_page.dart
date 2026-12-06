import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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
      child: const _ProviderQuotesView(),
    );
  }
}

class _ProviderQuotesView extends StatelessWidget {
  const _ProviderQuotesView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFCD0B31),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: Consumer<QuoteProvider>(
          builder: (context, provider, child) {
            if (provider.quotes.isEmpty) return const SizedBox.shrink();
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.3),
                  width: 1,
                ),
              ),
              child: Text(
                'QUOTE ${provider.currentIndex + 1} OF ${provider.quotes.length}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            );
          },
        ),
        centerTitle: true,
      ),
      body: Consumer<QuoteProvider>(
        builder: (context, provider, child) {
          if (provider.status == QuoteProviderStatus.loading) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          }

          if (provider.status == QuoteProviderStatus.failure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.white),
                  const SizedBox(height: 12),
                  Text(
                    provider.errorMessage ?? 'Something went wrong',
                    style: const TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => provider.loadQuotes(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFFCD0B31),
                    ),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (provider.quotes.isEmpty) {
            return const Center(
              child: Text(
                'No quotes available',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          final quote = provider.currentQuote!;

          return GestureDetector(
            onHorizontalDragEnd: (details) {
              if (details.primaryVelocity != null) {
                if (details.primaryVelocity! < 0) {
                  provider.nextQuote();
                } else if (details.primaryVelocity! > 0) {
                  provider.previousQuote();
                }
              }
            },
            child: Container(
              width: double.infinity,
              height: double.infinity,
              color: const Color(0xFFCD0B31),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Column(
                    children: [
                      const Spacer(),

                      // Framed Quote Container with Holding Hand
                      Center(
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final frameWidth = constraints.maxWidth > 380
                                ? 340.0
                                : constraints.maxWidth * 0.88;
                            return SizedBox(
                              width: frameWidth,
                              child: Stack(
                                clipBehavior: Clip.none,
                                alignment: Alignment.centerLeft,
                                children: [
                                  // White Poster Frame
                                  Container(
                                    width: frameWidth,
                                    padding: const EdgeInsets.all(14),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(4),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withValues(alpha: 0.35),
                                          blurRadius: 20,
                                          offset: const Offset(0, 10),
                                        ),
                                      ],
                                    ),
                                    child: Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 24,
                                        vertical: 36,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFC0082B),
                                        borderRadius: BorderRadius.circular(2),
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            quote.quote.toUpperCase(),
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 20,
                                              fontWeight: FontWeight.w800,
                                              height: 1.45,
                                              letterSpacing: 1.1,
                                            ),
                                          ),
                                          const SizedBox(height: 28),
                                          Text(
                                            '— ${quote.author.toUpperCase()}',
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                              letterSpacing: 1.5,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),

                                  // 3D Sculpture Hand Holding Left Frame Edge
                                  Positioned(
                                    left: -48,
                                    top: 60,
                                    child: CustomPaint(
                                      size: const Size(90, 140),
                                      painter: _SculptedHandPainter(),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),

                      const Spacer(),

                      // Navigation Control Bar
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.3),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: () => provider.previousQuote(),
                              icon: const Icon(
                                Icons.arrow_back_ios_new_rounded,
                                color: Colors.white,
                                size: 20,
                              ),
                              tooltip: 'Previous Quote',
                            ),
                            const SizedBox(width: 16),
                            InkWell(
                              onTap: () => provider.randomQuote(),
                              borderRadius: BorderRadius.circular(20),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Row(
                                  children: [
                                    Icon(
                                      Icons.shuffle_rounded,
                                      color: Color(0xFFCD0B31),
                                      size: 18,
                                    ),
                                    SizedBox(width: 6),
                                    Text(
                                      'RANDOM',
                                      style: TextStyle(
                                        color: Color(0xFFCD0B31),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                        letterSpacing: 1.0,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            IconButton(
                              onPressed: () => provider.nextQuote(),
                              icon: const Icon(
                                Icons.arrow_forward_ios_rounded,
                                color: Colors.white,
                                size: 20,
                              ),
                              tooltip: 'Next Quote',
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SculptedHandPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.35)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

    final handGradient = LinearGradient(
      colors: const [
        Color(0xFFFFF0F5),
        Color(0xFFF8D7E3),
        Color(0xFFECA3BF),
        Color(0xFFC95B83),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final handPaint = Paint()
      ..shader = handGradient
      ..style = PaintingStyle.fill;

    // Path for wrist and hand coming from left
    final handPath = Path();
    handPath.moveTo(0, size.height * 0.32);

    // Top curve of wrist
    handPath.cubicTo(
      size.width * 0.25, size.height * 0.28,
      size.width * 0.45, size.height * 0.22,
      size.width * 0.58, size.height * 0.18,
    );

    // Thumb pointing up
    handPath.cubicTo(
      size.width * 0.68, size.height * 0.12,
      size.width * 0.78, size.height * 0.08,
      size.width * 0.76, size.height * 0.22,
    );

    // Base of thumb to fingers
    handPath.cubicTo(
      size.width * 0.70, size.height * 0.32,
      size.width * 0.75, size.height * 0.36,
      size.width * 0.82, size.height * 0.38,
    );

    // Index finger curling over frame
    handPath.cubicTo(
      size.width * 0.98, size.height * 0.40,
      size.width * 0.98, size.height * 0.50,
      size.width * 0.78, size.height * 0.52,
    );

    // Middle finger curling over frame
    handPath.cubicTo(
      size.width * 0.96, size.height * 0.54,
      size.width * 0.96, size.height * 0.64,
      size.width * 0.74, size.height * 0.66,
    );

    // Ring finger
    handPath.cubicTo(
      size.width * 0.92, size.height * 0.68,
      size.width * 0.90, size.height * 0.78,
      size.width * 0.70, size.height * 0.79,
    );

    // Pinky finger
    handPath.cubicTo(
      size.width * 0.82, size.height * 0.81,
      size.width * 0.80, size.height * 0.89,
      size.width * 0.58, size.height * 0.88,
    );

    // Bottom curve of palm and wrist
    handPath.cubicTo(
      size.width * 0.40, size.height * 0.85,
      size.width * 0.20, size.height * 0.70,
      0, size.height * 0.65,
    );

    handPath.close();

    // Draw drop shadow
    canvas.drawPath(handPath.shift(const Offset(-3, 5)), shadowPaint);

    // Draw main hand
    canvas.drawPath(handPath, handPaint);

    // Draw finger crease/highlight details
    final detailPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    // Highlight on thumb
    final thumbHighlight = Path()
      ..moveTo(size.width * 0.50, size.height * 0.24)
      ..cubicTo(
        size.width * 0.60, size.height * 0.18,
        size.width * 0.68, size.height * 0.16,
        size.width * 0.72, size.height * 0.20,
      );
    canvas.drawPath(thumbHighlight, detailPaint);

    // Highlight on knuckles / back of hand
    final knuckleHighlight = Path()
      ..moveTo(size.width * 0.35, size.height * 0.38)
      ..cubicTo(
        size.width * 0.50, size.height * 0.42,
        size.width * 0.60, size.height * 0.48,
        size.width * 0.65, size.height * 0.55,
      );
    canvas.drawPath(knuckleHighlight, detailPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
