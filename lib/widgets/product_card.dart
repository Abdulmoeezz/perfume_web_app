import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/perfume.dart';
import '../theme/app_theme.dart';
import 'perfume_bottle_widget.dart';

class ProductCard extends StatefulWidget {
  final Perfume perfume;
  final VoidCallback onAddToCart;

  const ProductCard({
    super.key,
    required this.perfume,
    required this.onAddToCart,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard>
    with SingleTickerProviderStateMixin {
  bool _isWishlisted = false;
  bool _isHovered = false;
  late AnimationController _controller;
  late Animation<double> _scaleAnim;

  Color get _bgColor {
    switch (widget.perfume.category) {
      case PerfumeCategory.men:
        return AppColors.menBg;
      case PerfumeCategory.women:
        return AppColors.womenBg;
      default:
        return AppColors.unisexBg;
    }
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _scaleAnim = Tween<double>(begin: 1, end: 1.03).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _buildStars(double rating) {
    final full = rating.floor();
    final half = (rating - full) >= 0.5;
    return '★' * full + (half ? '½' : '');
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() => _isHovered = true);
        _controller.forward();
      },
      onExit: (_) {
        setState(() => _isHovered = false);
        _controller.reverse();
      },
      child: ScaleTransition(
        scale: _scaleAnim,
        child: Card(
          clipBehavior: Clip.hardEdge,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image area
              Expanded(
                flex: 5,
                child: Stack(
                  children: [
                    // Background
                    Container(
                      width: double.infinity,
                      color: _bgColor,
                      child: Center(
                        child: PerfumeBottleWidget(
                          category: widget.perfume.category,
                          productId: widget.perfume.id,
                          width: 70,
                          height: 120,
                        ),
                      ),
                    ),
                    // Badge
                    if (widget.perfume.badge != null)
                      Positioned(
                        top: 10,
                        left: 10,
                        child: _BadgeChip(badge: widget.perfume.badge!),
                      ),
                    // Wishlist
                    Positioned(
                      top: 8,
                      right: 8,
                      child: AnimatedOpacity(
                        opacity: _isHovered || _isWishlisted ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 200),
                        child: GestureDetector(
                          onTap: () =>
                              setState(() => _isWishlisted = !_isWishlisted),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.beige2),
                            ),
                            child: Icon(
                              _isWishlisted
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              size: 16,
                              color: _isWishlisted
                                  ? const Color(0xFFC0625A)
                                  : AppColors.mid,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Info area
              Expanded(
                flex: 4,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.perfume.categoryLabel.toUpperCase(),
                        style: GoogleFonts.jost(
                          fontSize: 10,
                          letterSpacing: 1.6,
                          color: AppColors.sand,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.perfume.name,
                        style: GoogleFonts.cormorantGaramond(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColors.dark,
                        ),
                      ),
                      Text(
                        widget.perfume.brand,
                        style: GoogleFonts.jost(
                          fontSize: 11,
                          color: AppColors.mid,
                        ),
                      ),
                      const SizedBox(height: 4),
                      // Rating
                      Row(
                        children: [
                          Text(
                            _buildStars(widget.perfume.rating),
                            style: const TextStyle(
                              color: AppColors.gold,
                              fontSize: 11,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '(${widget.perfume.reviews})',
                            style: GoogleFonts.jost(
                              fontSize: 10,
                              color: AppColors.sand,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      // Price + Add
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              if (widget.perfume.oldPrice != null) ...[
                                Text(
                                  '\$${widget.perfume.oldPrice!.toStringAsFixed(0)}',
                                  style: GoogleFonts.jost(
                                    fontSize: 11,
                                    color: AppColors.sand,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
                                const SizedBox(width: 4),
                              ],
                              Text(
                                '\$${widget.perfume.price.toStringAsFixed(0)}',
                                style: GoogleFonts.jost(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.dark,
                                ),
                              ),
                            ],
                          ),
                          GestureDetector(
                            onTap: widget.onAddToCart,
                            child: Container(
                              width: 34,
                              height: 34,
                              decoration: const BoxDecoration(
                                color: AppColors.dark,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.add,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BadgeChip extends StatelessWidget {
  final String badge;
  const _BadgeChip({required this.badge});

  @override
  Widget build(BuildContext context) {
    Color bg;
    switch (badge) {
      case 'new':
        bg = AppColors.gold;
        break;
      case 'sale':
        bg = const Color(0xFF8B5C3A);
        break;
      default:
        bg = AppColors.dark;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(2),
      ),
      child: Text(
        badge.toUpperCase(),
        style: GoogleFonts.jost(
          fontSize: 9,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.2,
          color: Colors.white,
        ),
      ),
    );
  }
}
