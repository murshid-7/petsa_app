enum TransactionStatus {
  waitingForPayment,
  shipped,
  delivered,
}

class Transaction {
  final String id;
  final String productName;
  final int quantity;
  final String size;
  final String variant;
  final double totalAmount;
  final TransactionStatus status;
  final String imageUrl;
  final String category;
  final int? rating;

  Transaction({
    required this.id,
    required this.productName,
    required this.quantity,
    required this.size,
    required this.variant,
    required this.totalAmount,
    required this.status,
    required this.imageUrl,
    required this.category,
    this.rating,
  });

  String get statusText {
    switch (status) {
      case TransactionStatus.waitingForPayment:
        return 'Waiting for Payment';
      case TransactionStatus.shipped:
        return 'Shipped';
      case TransactionStatus.delivered:
        return 'Delivered';
    }
  }

  String get actionButtonText {
    switch (status) {
      case TransactionStatus.waitingForPayment:
        return 'Pay Now';
      case TransactionStatus.shipped:
        return 'Track';
      case TransactionStatus.delivered:
        return 'Give a Rating';
    }
  }
}

// Sample data
final sampleTransactions = [
  Transaction(
    id: '1',
    productName: 'Royal Canin Medium Adult Dry Dog Food',
    quantity: 2,
    size: '5kg',
    variant: 'Beef',
    totalAmount: 101.97,
    status: TransactionStatus.waitingForPayment,
    imageUrl: 'https://images.unsplash.com/photo-1574158622682-e40e69881006?w=400&h=400&fit=crop',
    category: 'Pet Supplies',
  ),
  Transaction(
    id: '2',
    productName: 'Royal Canin Medium Adult Dry Dog Food',
    quantity: 2,
    size: '5kg',
    variant: 'Beef',
    totalAmount: 101.97,
    status: TransactionStatus.shipped,
    imageUrl: 'https://images.unsplash.com/photo-1574158622682-e40e69881006?w=400&h=400&fit=crop',
    category: 'Pet Supplies',
  ),
  Transaction(
    id: '3',
    productName: 'Pedigree Adult Complete Nutrition Dry...',
    quantity: 2,
    size: '5kg',
    variant: 'Beef',
    totalAmount: 101.97,
    status: TransactionStatus.delivered,
    imageUrl: 'https://images.unsplash.com/photo-1583337130417-3346a1be7dee?w=400&h=400&fit=crop',
    category: 'Pet Supplies',
    rating: 5,
  ),
];
