class DayCare {
  final String id;
  final String name;
  final String address;
  final String city;
  final String state;
  final String zipCode;
  final String country;
  final double priceMin;
  final double priceMax;
  final String priceUnit;
  final String hours;
  final double distance;
  final String distanceUnit;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final String description;
  final List<String> facilities;
  final List<Review> reviews;

  DayCare({
    required this.id,
    required this.name,
    required this.address,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.country,
    required this.priceMin,
    required this.priceMax,
    required this.priceUnit,
    required this.hours,
    required this.distance,
    required this.distanceUnit,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    required this.description,
    required this.facilities,
    required this.reviews,
  });

  String get fullAddress => '$address, $city, $state $zipCode, $country';
  String get priceRange => '\$$priceMin-\$$priceMax $priceUnit';
  String get distanceText => '$distance $distanceUnit';
  String get ratingText => '$rating (${(reviewCount / 1000).toStringAsFixed(1)}k reviews)';
}

class Review {
  final String id;
  final String userName;
  final String userAvatar;
  final double rating;
  final String comment;
  final DateTime date;

  Review({
    required this.id,
    required this.userName,
    required this.userAvatar,
    required this.rating,
    required this.comment,
    required this.date,
  });

  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays > 30) {
      final months = (difference.inDays / 30).floor();
      return '$months month${months > 1 ? 's' : ''} ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
    } else {
      return 'Just now';
    }
  }
}

// Sample data
final sampleDayCare = DayCare(
  id: '1',
  name: 'Happy Tails Pet Care',
  address: '321 Riverside Dr, Palm Beach Gardens',
  city: 'Palm Beach Gardens',
  state: 'FL',
  zipCode: '33410',
  country: 'Amerika Serikat',
  priceMin: 50,
  priceMax: 75,
  priceUnit: 'Per Day',
  hours: 'Mon-Fri: 7:00 AM - 7:00 PM',
  distance: 750,
  distanceUnit: 'm',
  rating: 5.0,
  reviewCount: 2400,
  imageUrl: '🏠',
  description: 'Happy Tails Pet Care is a premium pet daycare that provides a fun, safe, and enriching environment for your furry friend. With spacious outdoor play areas and experienced staff, we ensur...',
  facilities: [
    'Supervised Playtime',
    'Large Outdoor Area',
    'Climate-Controlled Rooms',
    'Feeding & Medication Support',
    'Live Webcam Access',
  ],
  reviews: [
    Review(
      id: '1',
      userName: 'Jessica R',
      userAvatar: '👩',
      rating: 5.0,
      comment: 'I\'ve been feeding my 3-year-old German Shepherd this food for over a year, and the difference is incredible. His coat is shinier, and he\'s full of energy during our long walks. The kibble size is perfect for his teeth, and he absolutely loves the taste!',
      date: DateTime.now().subtract(const Duration(days: 120)),
    ),
  ],
);
