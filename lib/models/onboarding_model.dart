class OnboardingModel {
  final String title;
  final String description;
  final String image;

  OnboardingModel({
    required this.title,
    required this.description,
    required this.image,
  });
}

List<OnboardingModel> onboardingPages = [
  OnboardingModel(
    title: "Your Pet's Care, Simplified",
    description:
        "Everything you need to track routines, schedule vet visits, shop personalized products, all in one app designed for your busy life and your pet's happiness.",
    image: 'https://images.unsplash.com/photo-1574158622682-e40e69881006?w=800&h=600&fit=crop',
  ),
  OnboardingModel(
    title: "Smarter Care for Your Pet",
    description:
        "Personalized recommendations, automated reminders, and real-time daycare monitoring to keep your pet healthy and happy, effortlessly.",
    image: 'https://images.unsplash.com/photo-1583337130417-3346a1be7dee?w=800&h=600&fit=crop',
  ),
  OnboardingModel(
    title: "Connect with Pet Experts",
    description:
        "Get professional advice from veterinarians, book appointments, and access premium pet care services whenever you need them.",
    image: 'https://images.unsplash.com/photo-1601758228041-f3b2795255f1?w=800&h=600&fit=crop',
  ),
];
