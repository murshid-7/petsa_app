class Product {
  final String id;
  final String name;
  final String brand;
  final double price;
  final double? originalPrice;
  final int discountPercentage;
  final String imageUrl;
  final String category;
  final double rating;
  final int reviewCount;

  Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    this.originalPrice,
    this.discountPercentage = 0,
    required this.imageUrl,
    required this.category,
    this.rating = 0.0,
    this.reviewCount = 0,
  });

  bool get hasDiscount => discountPercentage > 0;
}

// Sample data
final sampleProducts = [
  Product(
    id: '1',
    name: 'Royal Canin Medium Adult Dry Dog Food',
    brand: 'Royal Canin',
    price: 45.99,
    originalPrice: 62.99,
    discountPercentage: 24,
    imageUrl: '🦴',
    category: 'Food & Treats',
    rating: 4.8,
    reviewCount: 1420,
  ),
  Product(
    id: '2',
    name: 'Pedigree Adult Complete Nutrition',
    brand: 'Pedigree',
    price: 38.99,
    originalPrice: 52.99,
    discountPercentage: 26,
    imageUrl: '🦴',
    category: 'Food & Treats',
    rating: 4.6,
    reviewCount: 980,
  ),
];
