class CartItem {
  final String id;
  final String productName;
  final String size;
  final String variant;
  final double price;
  final double originalPrice;
  final String imageUrl;
  int quantity;

  CartItem({
    required this.id,
    required this.productName,
    required this.size,
    required this.variant,
    required this.price,
    required this.originalPrice,
    required this.imageUrl,
    this.quantity = 1,
  });

  double get totalPrice => price * quantity;
}

// Sample cart data
final sampleCartItems = [
  CartItem(
    id: '1',
    productName: 'Royal Canin Medium Adult Dry Dog Food',
    size: '5kg',
    variant: 'Beef',
    price: 45.99,
    originalPrice: 60.00,
    imageUrl: '🦴',
    quantity: 2,
  ),
  CartItem(
    id: '2',
    productName: 'Pedigree Adult Complete Nutrition Dry Dog Food, Chi...',
    size: '5kg',
    variant: 'Beef',
    price: 39.99,
    originalPrice: 54.00,
    imageUrl: '🦴',
    quantity: 1,
  ),
];
