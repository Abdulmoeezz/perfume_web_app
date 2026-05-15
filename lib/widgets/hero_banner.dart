import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/perfume_data.dart';
import '../theme/app_theme.dart';

class HeroBannerCarousel extends StatefulWidget {
  final VoidCallback onShopNow;
  const HeroBannerCarousel({super.key, required this.onShopNow});

  @override
  State<HeroBannerCarousel> createState() => _HeroBannerCarouselState();
}

class _HeroBannerCarouselState extends State<HeroBannerCarousel> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      final next = (_currentIndex + 1) % PerfumeData.banners.length;
      _pageController.animateToPage(
        next,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;
    final bannerHeight = isDesktop ? 520.0 : 380.0;

    return Column(
      children: [
        SizedBox(
          height: bannerHeight,
          child: PageView.builder(
            controller: _pageController,
            itemCount: PerfumeData.banners.length,
            onPageChanged: (i) => setState(() => _currentIndex = i),
            itemBuilder: (context, index) {
              final banner = PerfumeData.banners[index];
              final isDark = banner['bgColor'] == 0xFF2C2416;
              return _BannerSlide(
                banner: banner,
                isDark: isDark,
                onShopNow: widget.onShopNow,
                isDesktop: isDesktop,
              );
            },
          ),
        ),
        const SizedBox(height: 14),
        // Dot indicators
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(PerfumeData.banners.length, (i) {
            return GestureDetector(
              onTap: () => _pageController.animateToPage(
                i,
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeInOut,
              ),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: _currentIndex == i ? 22 : 7,
                height: 7,
                decoration: BoxDecoration(
                  color: _currentIndex == i ? AppColors.gold : AppColors.sand,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

class _BannerSlide extends StatelessWidget {
  final Map<String, dynamic> banner;
  final bool isDark;
  final VoidCallback onShopNow;
  final bool isDesktop;

  const _BannerSlide({
    required this.banner,
    required this.isDark,
    required this.onShopNow,
    required this.isDesktop,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = Color(banner['bgColor'] as int);
    final accentColor = Color(banner['accentColor'] as int);
    final textColor = isDark ? Colors.white : AppColors.dark;
    final subColor = isDark ? Colors.white70 : AppColors.mid;

    return Container(
      width: double.infinity,
      color: bgColor,
      child: Stack(
        children: [
          // Dot pattern
          Positioned.fill(
            child: CustomPaint(painter: _DotPatternPainter(isDark: isDark)),
          ),
          // Decorative circle
          Positioned(
            right: isDesktop ? -60 : -120,
            top: 0,
            bottom: 0,
            child: Center(
              child: Container(
                width: isDesktop ? 500 : 350,
                height: isDesktop ? 500 : 350,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: accentColor.withOpacity(0.15),
                ),
              ),
            ),
          ),
          // Content
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isDesktop ? 60 : 24,
              vertical: 40,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tag pill
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    border: Border.all(color: accentColor.withOpacity(0.5)),
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: Text(
                    banner['tag'] as String,
                    style: GoogleFonts.jost(
                      fontSize: 11,
                      letterSpacing: 2,
                      color: accentColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Headline
                Text(
                  banner['title'] as String,
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: isDesktop ? 52 : 36,
                    fontWeight: FontWeight.w300,
                    color: textColor,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 14),
                // Subtitle
                Text(
                  banner['subtitle'] as String,
                  style: GoogleFonts.jost(
                    fontSize: 14,
                    color: subColor,
                    height: 1.7,
                  ),
                ),
                const SizedBox(height: 28),
                // Buttons
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: onShopNow,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDark ? accentColor : AppColors.dark,
                      ),
                      child: const Text('SHOP NOW'),
                    ),
                    const SizedBox(width: 12),
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: textColor,
                        side: BorderSide(color: accentColor.withOpacity(0.6)),
                      ),
                      child: const Text('EXPLORE'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DotPatternPainter extends CustomPainter {
  final bool isDark;
  _DotPatternPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = (isDark ? Colors.white : Colors.black).withOpacity(0.04)
      ..style = PaintingStyle.fill;
    const spacing = 28.0;
    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 1.2, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DotPatternPainter old) => old.isDark != isDark;
}