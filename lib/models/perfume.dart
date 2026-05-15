enum PerfumeCategory { all, men, women, unisex }

enum SortOption { popularity, newest, priceLow, priceHigh, rating }

class Perfume {
  final int id;
  final String name;
  final String brand;
  final PerfumeCategory category;
  final double price;
  final double? oldPrice;
  final double rating;
  final int reviews;
  final String? badge; // 'new', 'sale', 'bestseller'
  final int popularity;
  final int newestRank;
  final String notes; // fragrance notes description

  const Perfume({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.price,
    this.oldPrice,
    required this.rating,
    required this.reviews,
    this.badge,
    required this.popularity,
    required this.newestRank,
    required this.notes,
  });

  String get categoryLabel {
    switch (category) {
      case PerfumeCategory.men:
        return 'Men';
      case PerfumeCategory.women:
        return 'Women';
      case PerfumeCategory.unisex:
        return 'Unisex';
      default:
        return '';
    }
  }
}
