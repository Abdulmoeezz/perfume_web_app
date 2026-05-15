import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

// ─── PROMO STRIP ────────────────────────────────────────────────────────────

class PromoStrip extends StatelessWidget {
  const PromoStrip({super.key});

  static const _items = [
    ('🚚', 'Free Shipping', 'On orders over \$75'),
    ('✦', 'Luxury Packaging', 'Gift-ready every time'),
    ('↩', 'Easy Returns', '30-day hassle-free'),
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    if (isMobile) {
      return Column(
        children: _items
            .map((item) => _PromoItem(icon: item.$1, title: item.$2, sub: item.$3))
            .toList(),
      );
    }

    return IntrinsicHeight(
      child: Row(
        children: _items
            .expand((item) => [
                  Expanded(child: _PromoItem(icon: item.$1, title: item.$2, sub: item.$3)),
                  if (item != _items.last)
                    const VerticalDivider(width: 1, color: AppColors.beige2),
                ])
            .toList(),
      ),
    );
  }
}

class _PromoItem extends StatelessWidget {
  final String icon, title, sub;
  const _PromoItem({required this.icon, required this.title, required this.sub});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.beige2),
          bottom: BorderSide(color: AppColors.beige2),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(icon, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.jost(
                  fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.dark,
                ),
              ),
              Text(
                sub,
                style: GoogleFonts.jost(fontSize: 11, color: AppColors.mid),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─── NEWSLETTER ─────────────────────────────────────────────────────────────

class NewsletterSection extends StatefulWidget {
  const NewsletterSection({super.key});

  @override
  State<NewsletterSection> createState() => _NewsletterSectionState();
}

class _NewsletterSectionState extends State<NewsletterSection> {
  final _controller = TextEditingController();

  void _subscribe() {
    final email = _controller.text.trim();
    if (email.isNotEmpty && email.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Subscribed! Welcome to Scentara ✦',
              style: GoogleFonts.jost(fontSize: 13)),
          backgroundColor: AppColors.gold,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          margin: const EdgeInsets.all(16),
        ),
      );
      _controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Container(
      color: AppColors.dark,
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 60 : 24,
        vertical: isDesktop ? 64 : 44,
      ),
      child: Column(
        children: [
          Text(
            'STAY IN THE LOOP',
            style: GoogleFonts.jost(
              fontSize: 11, letterSpacing: 2.4, color: AppColors.sand,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'The Art of Fragrance,\nDelivered to You',
            textAlign: TextAlign.center,
            style: GoogleFonts.cormorantGaramond(
              fontSize: isDesktop ? 36 : 28,
              fontWeight: FontWeight.w300,
              color: Colors.white,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Subscribe for exclusive launches, fragrance guides,\nand members-only offers.',
            textAlign: TextAlign.center,
            style: GoogleFonts.jost(
              fontSize: 14, color: Colors.white60, height: 1.7,
            ),
          ),
          const SizedBox(height: 28),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: isMobile
                ? Column(
                    children: [
                      _EmailInput(controller: _controller),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: _SubscribeButton(onTap: _subscribe),
                      ),
                    ],
                  )
                : Row(
                    children: [
                      Expanded(child: _EmailInput(controller: _controller)),
                      _SubscribeButton(onTap: _subscribe),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _EmailInput extends StatelessWidget {
  final TextEditingController controller;
  const _EmailInput({required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.emailAddress,
      style: GoogleFonts.jost(fontSize: 14, color: Colors.white),
      decoration: InputDecoration(
        hintText: 'Your email address',
        hintStyle: GoogleFonts.jost(color: Colors.white38, fontSize: 14),
        filled: true,
        fillColor: Colors.white.withOpacity(0.06),
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: const BorderRadius.horizontal(left: Radius.circular(2)),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.15)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.horizontal(left: Radius.circular(2)),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.15)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.horizontal(left: Radius.circular(2)),
          borderSide: const BorderSide(color: AppColors.sand),
        ),
      ),
    );
  }
}

class _SubscribeButton extends StatelessWidget {
  final VoidCallback onTap;
  const _SubscribeButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        decoration: const BoxDecoration(
          color: AppColors.gold,
          borderRadius: BorderRadius.horizontal(right: Radius.circular(2)),
        ),
        child: Text(
          'SUBSCRIBE',
          style: GoogleFonts.jost(
            fontSize: 12, letterSpacing: 1.5,
            color: Colors.white, fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

// ─── FOOTER ─────────────────────────────────────────────────────────────────

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  static const _columns = [
    ('Shop', ['Men\'s Perfumes', 'Women\'s Perfumes', 'Unisex Perfumes', 'Gift Sets', 'New Arrivals']),
    ('Help', ['Fragrance Guide', 'Shipping Policy', 'Returns', 'Track Order', 'FAQ']),
    ('Company', ['About Us', 'Sustainability', 'Press', 'Careers', 'Contact']),
  ];

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Container(
      color: AppColors.beige,
      padding: EdgeInsets.fromLTRB(
        isDesktop ? 40 : 16, 40, isDesktop ? 40 : 16, 20,
      ),
      child: Column(
        children: [
          isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _BrandCol(),
                    const SizedBox(height: 24),
                    ..._columns.map((col) => Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: _FooterCol(title: col.$1, links: col.$2),
                        )),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 2, child: _BrandCol()),
                    ..._columns.map((col) => Expanded(
                          child: _FooterCol(title: col.$1, links: col.$2),
                        )),
                  ],
                ),
          const SizedBox(height: 24),
          const Divider(color: AppColors.beige2),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '© 2025 Scentara. All rights reserved.',
                style: GoogleFonts.jost(fontSize: 11, color: AppColors.sand),
              ),
              Text(
                'Privacy · Terms · Cookies',
                style: GoogleFonts.jost(fontSize: 11, color: AppColors.sand),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BrandCol extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Scentara',
          style: GoogleFonts.cormorantGaramond(
            fontSize: 24, fontWeight: FontWeight.w500, color: AppColors.dark,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Curating the world\'s finest fragrances since 2018.\nEvery bottle tells a story worth wearing.',
          style: GoogleFonts.jost(fontSize: 12, color: AppColors.mid, height: 1.7),
        ),
      ],
    );
  }
}

class _FooterCol extends StatelessWidget {
  final String title;
  final List<String> links;
  const _FooterCol({required this.title, required this.links});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.toUpperCase(),
          style: GoogleFonts.jost(
            fontSize: 11, letterSpacing: 1.8,
            color: AppColors.dark, fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 12),
        ...links.map((link) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GestureDetector(
                onTap: () {},
                child: Text(
                  link,
                  style: GoogleFonts.jost(fontSize: 13, color: AppColors.mid),
                ),
              ),
            )),
      ],
    );
  }
}
