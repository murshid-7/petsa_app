class ServiceModel {
  final String id;
  final String name;
  final String type; // 'daycare', 'consultation', 'appointment'
  final String address;
  final double distance;
  final double rating;
  final int reviewCount;
  final String priceRange;
  final String hours;
  final List<String> images;
  final String description;
  final List<String> features;
  final List<ServicePackage> packages;
  final List<Review> reviews;
  final double latitude;
  final double longitude;

  ServiceModel({
    required this.id,
    required this.name,
    required this.type,
    required this.address,
    required this.distance,
    required this.rating,
    required this.reviewCount,
    required this.priceRange,
    required this.hours,
    required this.images,
    required this.description,
    required this.features,
    required this.packages,
    required this.reviews,
    required this.latitude,
    required this.longitude,
  });
}

class ServicePackage {
  final String id;
  final String name;
  final String description;
  final double price;
  final String duration;
  final List<String> features;

  ServicePackage({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.duration,
    required this.features,
  });
}

class Review {
  final String id;
  final String userName;
  final String userImage;
  final double rating;
  final String comment;
  final DateTime date;

  Review({
    required this.id,
    required this.userName,
    required this.userImage,
    required this.rating,
    required this.comment,
    required this.date,
  });
}

// Sample data
final sampleDaycareServices = [
  ServiceModel(
    id: 'dc1',
    name: 'Happy Tails Pet Care',
    type: 'daycare',
    address: '321 Riverside Dr, Palm Beach Gardens, FL 33410, Amerika Serikat',
    distance: 0.75,
    rating: 5.0,
    reviewCount: 2400,
    priceRange: '\$50-\$75',
    hours: 'Mon-Fri: 7:00 AM - 7:00 PM',
    images: [
      'https://images.unsplash.com/photo-1601758228041-f3b2795255f1?w=800&h=600&fit=crop',
      'https://images.unsplash.com/photo-1574158622682-e40e69881006?w=800&h=600&fit=crop',
    ],
    description: 'Happy Tails Pet Care is a premium pet daycare that provides a fun, safe, and enriching environment for your furry friend. With spacious outdoor play areas and experienced staff, we ensure your pet has the best care possible.',
    features: [
      'Supervised Playtime',
      'Large Outdoor Area',
      'Climate-Controlled Rooms',
      'Feeding & Medication Support',
      'Live Webcam Access',
    ],
    packages: [
      ServicePackage(
        id: 'basic',
        name: 'Basic Playtime Package',
        description: 'A fun and safe daycare experience with supervised group play, access to indoor & outdoor areas, fresh water & snack breaks, and a cozy nap space.',
        price: 25,
        duration: 'Per Day',
        features: ['Supervised Group Play', 'Indoor & Outdoor Access', 'Fresh Water & Snacks', 'Nap Space'],
      ),
      ServicePackage(
        id: 'premium',
        name: 'Premium Comfort Package',
        description: 'Enhanced care with everything in Basic Playtime, plus personalized feeding, live webcam access, and extra one-on-one cuddle time.',
        price: 50,
        duration: 'Per Day',
        features: ['All Basic Features', 'Personalized Feeding', 'Live Webcam Access', 'One-on-One Time'],
      ),
      ServicePackage(
        id: 'vip',
        name: 'VIP Ultimate Care Package',
        description: 'The best for your pet with everything in Premium Comfort, plus a grooming session, agility training, daily photo updates, and free pet taxi within 5 miles.',
        price: 75,
        duration: 'Per Day',
        features: ['All Premium Features', 'Grooming Session', 'Agility Training', 'Daily Photos', 'Free Pet Taxi'],
      ),
    ],
    reviews: [
      Review(
        id: 'r1',
        userName: 'Jessica R',
        userImage: 'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=100&h=100&fit=crop',
        rating: 5.0,
        comment: 'I\'ve been feeding my 3-year-old German Shepherd this food for over a year, and the difference is incredible. His coat is shinier, and he\'s full of energy during our long walks. The kibble size is perfect for his teeth, and he absolutely loves the taste!',
        date: DateTime.now().subtract(const Duration(days: 120)),
      ),
    ],
    latitude: -7.2575,
    longitude: 112.7521,
  ),
];

final sampleConsultationServices = [
  ServiceModel(
    id: 'cs1',
    name: 'Dr. Sarah Johnson',
    type: 'consultation',
    address: 'Virtual Consultation Available',
    distance: 0.0,
    rating: 4.9,
    reviewCount: 856,
    priceRange: '\$40-\$80',
    hours: 'Mon-Sat: 9:00 AM - 6:00 PM',
    images: [
      'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=800&h=600&fit=crop',
    ],
    description: 'Dr. Sarah Johnson is a certified veterinarian with over 10 years of experience in pet nutrition and weight management. She provides personalized consultation services to help your pet live a healthier life.',
    features: [
      'Pet Nutrition Specialist',
      'Weight Management Expert',
      'Virtual Consultations',
      'Follow-up Support',
      'Personalized Diet Plans',
    ],
    packages: [
      ServicePackage(
        id: 'basic_consult',
        name: 'Basic Consultation',
        description: '30-minute consultation covering general health assessment and basic recommendations.',
        price: 40,
        duration: '30 minutes',
        features: ['Health Assessment', 'Basic Recommendations', 'Q&A Session'],
      ),
      ServicePackage(
        id: 'premium_consult',
        name: 'Premium Consultation',
        description: '60-minute comprehensive consultation with detailed nutrition plan and follow-up support.',
        price: 80,
        duration: '60 minutes',
        features: ['Comprehensive Assessment', 'Detailed Nutrition Plan', 'Follow-up Support', 'Diet Recommendations'],
      ),
    ],
    reviews: [
      Review(
        id: 'r2',
        userName: 'Michael T',
        userImage: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100&h=100&fit=crop',
        rating: 5.0,
        comment: 'Dr. Johnson helped my overweight cat lose 3 pounds safely. Her nutrition plan was easy to follow and very effective!',
        date: DateTime.now().subtract(const Duration(days: 45)),
      ),
    ],
    latitude: -7.2575,
    longitude: 112.7521,
  ),
];
