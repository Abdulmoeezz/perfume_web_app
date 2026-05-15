import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data/perfume_data.dart';
import '../models/perfume.dart';
import '../theme/app_theme.dart';
import 'product_card.dart';

class ProductsSection extends StatefulWidget {
  final PerfumeCategory initialCategory;
  final VoidCallback onCartUpdate;

  const ProductsSection({
    super.key,
    this.initialCategory = PerfumeCategory.all,
    required this.onCartUpdate,
  });

  @override
  State<ProductsSection> createState() => _ProductsSectionState();
}

class _ProductsSectionState extends State<ProductsSection> {
  late PerfumeCategory _category;
  SortOption _sort = SortOption.popularity;

  @override
  void initState() {
    super.initState();
    _category = widget.initialCategory;
  }

  List<Perfume> get _filteredProducts {
    var list = PerfumeData.products.where((p) {
      return _category == PerfumeCategory.all || p.category == _category;
    }).toList();

    switch (_sort) {
      case SortOption.popularity:
        list.sort((a, b) => b.popularity.compareTo(a.popularity));
        break;
      case SortOption.newest:
        list.sort((a, b) => a.newestRank.compareTo(b.newestRank));
        break;
      case SortOption.priceLow:
        list.sort((a, b) => a.price.compareTo(b.price));
        break;
      case SortOption.priceHigh:
        list.sort((a, b) => b.price.compareTo(a.price));
        break;
      case SortOption.rating:
        list.sort((a, b) => b.rating.compareTo(a.rating));
        break;
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width > 900;
    final isMobile = width < 600;
    final padding = EdgeInsets.symmetric(horizontal: isDesktop ? 40 : 16);

    int crossAxisCount;
    double childAspectRatio;
    if (isDesktop) {
      crossAxisCount = 4;
      childAspectRatio = 0.62;
    } else if (isMobile) {
      crossAxisCount = 2;
      childAspectRatio = 0.58;
    } else {
      crossAxisCount = 3;
      childAspectRatio = 0.6;
    }

    return Container(
      color: AppColors.beige,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: padding.copyWith(top: 40, bottom: 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'BESTSELLERS',
                      style: GoogleFonts.jost(
                        fontSize: 11, letterSpacing: 2.2, color: AppColors.gold,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Popular Perfumes',
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: isDesktop ? 36 : 26,
                        fontWeight: FontWeight.w400,
                        color: AppColors.dark,
                      ),
                    ),
                  ],
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'View All →',
                    style: GoogleFonts.jost(
                      fontSize: 12,
                      color: AppColors.gold,
                      letterSpacing: 1,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.sand,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Sort bar
          Padding(
            padding: padding.copyWith(top: 20, bottom: 0),
            child: _SortBar(
              current: _sort,
              onChanged: (s) => setState(() => _sort = s),
            ),
          ),

          // Category tabs
          Padding(
            padding: padding,
            child: _CategoryTabs(
              current: _category,
              onChanged: (c) => setState(() => _category = c),
            ),
          ),

          const SizedBox(height: 4),

          // Product grid
          Padding(
            padding: padding.copyWith(bottom: 40),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: childAspectRatio,
              ),
              itemCount: _filteredProducts.length,
              itemBuilder: (context, index) {
                final product = _filteredProducts[index];
                return ProductCard(
                  perfume: product,
                  onAddToCart: () {
                    widget.onCartUpdate();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '${product.name} added to cart',
                          style: GoogleFonts.jost(fontSize: 13),
                        ),
                        backgroundColor: AppColors.dark,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        duration: const Duration(seconds: 2),
                        margin: const EdgeInsets.all(16),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SortBar extends StatelessWidget {
  final SortOption current;
  final ValueChanged<SortOption> onChanged;

  const _SortBar({required this.current, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final options = [
      (SortOption.popularity, 'Popularity'),
      (SortOption.newest, 'Newest'),
      (SortOption.priceLow, 'Price: Low–High'),
      (SortOption.priceHigh, 'Price: High–Low'),
      (SortOption.rating, 'Top Rated'),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          Text(
            'SORT:',
            style: GoogleFonts.jost(
              fontSize: 11, letterSpacing: 1.5, color: AppColors.mid,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 10),
          ...options.map((opt) {
            final isActive = opt.$1 == current;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: GestureDetector(
                onTap: () => onChanged(opt.$1),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: isActive ? AppColors.dark : AppColors.white,
                    borderRadius: BorderRadius.circular(100),
                    border: Border.all(
                      color: isActive ? AppColors.dark : AppColors.beige2,
                    ),
                  ),
                  child: Text(
                    opt.$2,
                    style: GoogleFonts.jost(
                      fontSize: 12,
                      color: isActive ? Colors.white : AppColors.mid,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _CategoryTabs extends StatelessWidget {
  final PerfumeCategory current;
  final ValueChanged<PerfumeCategory> onChanged;

  const _CategoryTabs({required this.current, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final tabs = [
      (PerfumeCategory.all, 'All'),
      (PerfumeCategory.men, 'Men'),
      (PerfumeCategory.women, 'Women'),
      (PerfumeCategory.unisex, 'Unisex'),
    ];

    return Container(
      margin: const EdgeInsets.only(top: 16),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.beige2)),
      ),
      child: Row(
        children: tabs.map((tab) {
          final isActive = tab.$1 == current;
          return GestureDetector(
            onTap: () => onChanged(tab.$1),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: isActive ? AppColors.gold : Colors.transparent,
                    width: 2,
                  ),
                ),
              ),
              child: Text(
                tab.$2.toUpperCase(),
                style: GoogleFonts.jost(
                  fontSize: 12,
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w500,
                  color: isActive ? AppColors.dark : AppColors.mid,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
