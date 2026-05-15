import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/perfume_data.dart';
import '../models/perfume.dart';
import '../theme/app_theme.dart';
import 'perfume_bottle_widget.dart';

class CategoryCardsSection extends StatelessWidget {
  final ValueChanged<PerfumeCategory> onCategoryTap;
  const CategoryCardsSection({super.key, required this.onCategoryTap});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width > 900;
    final isMobile = width < 600;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(
            isDesktop ? 40 : 16, 40, isDesktop ? 40 : 16, 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SHOP BY CATEGORY',
                style: GoogleFonts.jost(
                  fontSize: 11, letterSpacing: 2.2, color: AppColors.gold,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Find Your Match',
                style: GoogleFonts.cormorantGaramond(
                  fontSize: isDesktop ? 36 : 26,
                  fontWeight: FontWeight.w400,
                  color: AppColors.dark,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: isDesktop ? 40 : 16),
          child: isMobile
              ? Column(
                  children: PerfumeData.categories
                      .map((cat) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _CategoryCard(
                              data: cat,
                              height: 200,
                              onTap: () => onCategoryTap(
                                  cat['category'] as PerfumeCategory),
                            ),
                          ))
                      .toList(),
                )
              : Row(
                  children: PerfumeData.categories
                      .map((cat) => Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(right: 12),
                              child: _CategoryCard(
                                data: cat,
                                height: isDesktop ? 400 : 280,
                                onTap: () => onCategoryTap(
                                    cat['category'] as PerfumeCategory),
                              ),
                            ),
                          ))
                      .toList(),
                ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}

class _CategoryCard extends StatefulWidget {
  final Map<String, dynamic> data;
  final double height;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.data,
    required this.height,
    required this.onTap,
  });

  @override
  State<_CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<_CategoryCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final cat = widget.data['category'] as PerfumeCategory;
    final label = widget.data['label'] as String;
    final count = widget.data['count'] as String;
    final bgStart = Color(widget.data['bgStart'] as int);
    final bgEnd = Color(widget.data['bgEnd'] as int);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _hovered ? 1.015 : 1.0,
          duration: const Duration(milliseconds: 250),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: SizedBox(
              height: widget.height,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Gradient background
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [bgStart, bgEnd],
                      ),
                    ),
                  ),
                  // Bottle illustration centered
                  Center(
                    child: Opacity(
                      opacity: 0.35,
                      child: PerfumeBottleWidget(
                        category: cat,
                        productId: 0,
                        width: 70,
                        height: 120,
                      ),
                    ),
                  ),
                  // Bottom gradient overlay
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    height: widget.height * 0.55,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.65),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Text info
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'CATEGORY',
                            style: GoogleFonts.jost(
                              fontSize: 10,
                              letterSpacing: 2,
                              color: Colors.white70,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            label,
                            style: GoogleFonts.cormorantGaramond(
                              fontSize: 20,
                              fontWeight: FontWeight.w400,
                              color: Colors.white,
                              height: 1.15,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            count,
                            style: GoogleFonts.jost(
                              fontSize: 12,
                              color: Colors.white60,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
