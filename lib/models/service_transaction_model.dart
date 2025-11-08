enum ServiceStatus {
  waitingForPayment,
  ongoing,
  done,
  booked,
}

class ServiceTransaction {
  final String id;
  final String serviceName;
  final String serviceType; // 'daycare', 'consultation', 'appointment'
  final String packageName;
  final double totalAmount;
  final ServiceStatus status;
  final String imageUrl;
  final int? rating;
  final String? doctorName;
  final String? specialization;

  ServiceTransaction({
    required this.id,
    required this.serviceName,
    required this.serviceType,
    required this.packageName,
    required this.totalAmount,
    required this.status,
    required this.imageUrl,
    this.rating,
    this.doctorName,
    this.specialization,
  });

  String get statusText {
    switch (status) {
      case ServiceStatus.waitingForPayment:
        return 'Waiting for Payment';
      case ServiceStatus.ongoing:
        return 'Ongoing';
      case ServiceStatus.done:
        return 'Done';
      case ServiceStatus.booked:
        return 'Already Booked';
    }
  }

  String get actionButtonText {
    switch (status) {
      case ServiceStatus.waitingForPayment:
      //hdfhdfgf dfvfdf jfbhfbdj  ifbfdgfg
        return 'Pay Now';
      case ServiceStatus.ongoing:
        return serviceType == 'consultation' ? 'Rejoin Now' : 'View Updates';
      case ServiceStatus.done:
        return 'Give a Rating';
      case ServiceStatus.booked:
        return 'Download Invoice';
    }
  }
}

// Sample daycare transactions
final sampleDaycareTransactions = [
  ServiceTransaction(
    id: 'dc1',
    serviceName: 'Happy Tails Pet Care',
    serviceType: 'daycare',
    packageName: 'Premium Comfort Package',
    totalAmount: 50,
    status: ServiceStatus.waitingForPayment,
    imageUrl: 'https://images.unsplash.com/photo-1574158622682-e40e69881006?w=400&h=400&fit=crop',
  ),
  ServiceTransaction(
    id: 'dc2',
    serviceName: 'BuddyGo Pet Care',
    serviceType: 'daycare',
    packageName: 'Premium Comfort Package',
    totalAmount: 60,
    status: ServiceStatus.ongoing,
    imageUrl: 'https://images.unsplash.com/photo-1574158622682-e40e69881006?w=400&h=400&fit=crop',
  ),
  ServiceTransaction(
    id: 'dc3',
    serviceName: 'BuddyGo Pet Care',
    serviceType: 'daycare',
    packageName: 'Premium Comfort Package',
    totalAmount: 60,
    status: ServiceStatus.done,
    imageUrl: 'https://images.unsplash.com/photo-1574158622682-e40e69881006?w=400&h=400&fit=crop',
  ),
  ServiceTransaction(
    id: 'dc4',
    serviceName: 'Happy Tails Pet Care',
    serviceType: 'daycare',
    packageName: 'Premium Comfort Package',
    totalAmount: 60,
    status: ServiceStatus.done,
    imageUrl: 'https://images.unsplash.com/photo-1574158622682-e40e69881006?w=400&h=400&fit=crop',
    rating: 5,
  ),
];

// Sample consultation transactions
final sampleConsultationTransactions = [
  ServiceTransaction(
    id: 'cs1',
    serviceName: 'Dr. Sarah Johnson',
    serviceType: 'consultation',
    packageName: 'Pet Nutrition and Weight Management',
    totalAmount: 50,
    status: ServiceStatus.ongoing,
    imageUrl: 'https://images.unsplash.com/photo-1583337130417-3346a1be7dee?w=400&h=400&fit=crop',
    doctorName: 'Dr. Sarah Johnson',
    specialization: 'Pet Nutrition and Weight Management',
  ),
  ServiceTransaction(
    id: 'cs2',
    serviceName: 'Dr. Max Carter',
    serviceType: 'consultation',
    packageName: 'Pet Nutrition and Weight Management',
    totalAmount: 50,
    status: ServiceStatus.done,
    imageUrl: 'https://images.unsplash.com/photo-1574158622682-e40e69881006?w=400&h=400&fit=crop',
    doctorName: 'Dr. Max Carter',
    specialization: 'Pet Nutrition and Weight Management',
    rating: 5,
  ),
  ServiceTransaction(
    id: 'cs3',
    serviceName: 'Dr. Lucas Brown',
    serviceType: 'consultation',
    packageName: 'Pet Nutrition and Weight Management',
    totalAmount: 50,
    status: ServiceStatus.done,
    imageUrl: 'https://images.unsplash.com/photo-1583337130417-3346a1be7dee?w=400&h=400&fit=crop',
    doctorName: 'Dr. Lucas Brown',
    specialization: 'Pet Nutrition and Weight Management',
    rating: 5,
  ),
];

// Sample appointment transactions
final sampleAppointmentTransactions = [
  ServiceTransaction(
    id: 'ap1',
    serviceName: 'Dr. Sarah Johnson',
    serviceType: 'appointment',
    packageName: 'Pet Nutrition and Weight Management',
    totalAmount: 50,
    status: ServiceStatus.waitingForPayment,
    imageUrl: 'https://images.unsplash.com/photo-1583337130417-3346a1be7dee?w=400&h=400&fit=crop',
    doctorName: 'Dr. Sarah Johnson',
    specialization: 'Pet Nutrition and Weight Management',
  ),
  ServiceTransaction(
    id: 'ap2',
    serviceName: 'Dr. James Reynolds, DVM',
    serviceType: 'appointment',
    packageName: 'Pet Nutrition and Weight Management',
    totalAmount: 50,
    status: ServiceStatus.booked,
    imageUrl: 'https://images.unsplash.com/photo-1574158622682-e40e69881006?w=400&h=400&fit=crop',
    doctorName: 'Dr. James Reynolds, DVM',
    specialization: 'Pet Nutrition and Weight Management',
  ),
  ServiceTransaction(
    id: 'ap3',
    serviceName: 'Dr. Lucas Brown, DVM',
    serviceType: 'appointment',
    packageName: 'Pet Nutrition and Weight Management',
    totalAmount: 50,
    status: ServiceStatus.done,
    imageUrl: 'https://images.unsplash.com/photo-1583337130417-3346a1be7dee?w=400&h=400&fit=crop',
    doctorName: 'Dr. Lucas Brown, DVM',
    specialization: 'Pet Nutrition and Weight Management',
  ),
  ServiceTransaction(
    id: 'ap4',
    serviceName: 'Dr. James Reynolds, DVM',
    serviceType: 'appointment',
    packageName: 'Pet Nutrition and Weight Management',
    totalAmount: 50,
    status: ServiceStatus.done,
    imageUrl: 'https://images.unsplash.com/photo-1574158622682-e40e69881006?w=400&h=400&fit=crop',
    doctorName: 'Dr. James Reynolds, DVM',
    specialization: 'Pet Nutrition and Weight Management',
    rating: 5,
  ),
];
