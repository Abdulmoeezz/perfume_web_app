import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/perfume.dart';
import '../theme/app_theme.dart';
import '../widgets/hero_banner.dart';
import '../widgets/category_cards.dart';
import '../widgets/products_section.dart';
import '../widgets/footer_widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _cartCount = 0;
  PerfumeCategory _selectedCategory = PerfumeCategory.all;
  final _scrollController = ScrollController();
  final _productsKey = GlobalKey();

  void _scrollToProducts() {
    final ctx = _productsKey.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width > 900;

    return Scaffold(
      appBar: _ScentaraAppBar(
        cartCount: _cartCount,
        isDesktop: isDesktop,
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            // Hero banner carousel
            HeroBannerCarousel(onShopNow: _scrollToProducts),

            // Promo strip
            const PromoStrip(),

            // Category cards
            CategoryCardsSection(
              onCategoryTap: (cat) {
                setState(() => _selectedCategory = cat);
                _scrollToProducts();
              },
            ),

            // Products section
            Container(
              key: _productsKey,
              child: ProductsSection(
                initialCategory: _selectedCategory,
                onCartUpdate: () => setState(() => _cartCount++),
              ),
            ),

            // Newsletter
            const NewsletterSection(),

            // Footer
            const FooterSection(),
          ],
        ),
      ),
    );
  }
}

class _ScentaraAppBar extends StatelessWidget implements PreferredSizeWidget {
  final int cartCount;
  final bool isDesktop;

  const _ScentaraAppBar({
    required this.cartCount,
    required this.isDesktop,
  });

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        'Scentara',
        style: GoogleFonts.cormorantGaramond(
          fontSize: 26,
          fontWeight: FontWeight.w500,
          color: AppColors.dark,
          letterSpacing: 1,
        ),
      ),
      centerTitle: false,
      actions: [
        if (isDesktop) ...[
          _NavLink('Collections'),
          _NavLink('Men'),
          _NavLink('Women'),
          _NavLink('Unisex'),
          _NavLink('Gifts'),
          const SizedBox(width: 8),
        ],
        // Search
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.search_outlined, color: AppColors.mid),
          tooltip: 'Search',
        ),
        // Cart
        Stack(
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.shopping_bag_outlined, color: AppColors.mid),
              tooltip: 'Cart',
            ),
            if (cartCount > 0)
              Positioned(
                top: 6,
                right: 6,
                child: Container(
                  width: 17,
                  height: 17,
                  decoration: const BoxDecoration(
                    color: AppColors.gold,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '$cartCount',
                      style: GoogleFonts.jost(
                        fontSize: 10,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        if (!isDesktop)
          IconButton(
            onPressed: () => _showMobileMenu(context),
            icon: const Icon(Icons.menu, color: AppColors.dark),
          ),
        const SizedBox(width: 8),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: AppColors.beige2),
      ),
    );
  }

  void _showMobileMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Scentara',
              style: GoogleFonts.cormorantGaramond(
                fontSize: 22, color: AppColors.dark, fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 20),
            for (final item in ['Collections', 'Men', 'Women', 'Unisex', 'Gifts'])
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  item.toUpperCase(),
                  style: GoogleFonts.jost(
                    fontSize: 13,
                    letterSpacing: 1.5,
                    color: AppColors.dark,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                trailing: const Icon(Icons.arrow_forward_ios,
                    size: 14, color: AppColors.sand),
                onTap: () => Navigator.pop(context),
              ),
          ],
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  final String label;
  const _NavLink(this.label);

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: TextButton(
        onPressed: () {},
        child: Text(
          widget.label.toUpperCase(),
          style: GoogleFonts.jost(
            fontSize: 11,
            letterSpacing: 1.3,
            color: _hovered ? AppColors.gold : AppColors.mid,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
