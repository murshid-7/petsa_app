import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../widgets/progress_indicator_widget.dart';
import 'pet_category_screen.dart';

class PetTypeScreen extends StatefulWidget {
  const PetTypeScreen({super.key});

  @override
  State<PetTypeScreen> createState() => _PetTypeScreenState();
}

class _PetTypeScreenState extends State<PetTypeScreen> {
  String? selectedPetType;

  final List<Map<String, dynamic>> petTypes = [
    {'name': 'Dog', 'icon': '🐕', 'color': const Color(0xFFE57373)},
    {'name': 'Cat', 'icon': '🐱', 'color': const Color(0xFFFDD835)},
    {'name': 'Bird', 'icon': '🦉', 'color': const Color(0xFFEC407A)},
    {'name': 'Rabbits', 'icon': '🐰', 'color': const Color(0xFFFDD835)},
    {'name': 'Fish', 'icon': '🐠', 'color': const Color(0xFF42A5F5)},
    {'name': 'Hamster', 'icon': '🐹', 'color': const Color(0xFF9575CD)},
    {'name': 'Reptiles', 'icon': '🦎', 'color': const Color(0xFF81C784)},
    {'name': 'Chicken', 'icon': '🐔', 'color': const Color(0xFF4FC3F7)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        title: Text(
          'Pet Type',
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Progress Indicator
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
            child: StepProgressIndicator(
              totalSteps: 3,
              currentStep: 1,
            ),
          ),
          // Pet Type Grid
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: GridView.builder(
                padding: const EdgeInsets.only(top: 24, bottom: 100),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 24,
                  childAspectRatio: 0.75,
                ),
                itemCount: petTypes.length,
                itemBuilder: (context, index) {
                  final petType = petTypes[index];
                  final isSelected = selectedPetType == petType['name'];
                  
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedPetType = petType['name'];
                      });
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Container(
                            constraints: const BoxConstraints(
                              maxWidth: 80,
                              maxHeight: 80,
                            ),
                            width: double.infinity,
                            height: double.infinity,
                          decoration: BoxDecoration(
                            color: petType['color'],
                            shape: BoxShape.circle,
                            border: isSelected
                                ? Border.all(
                                    color: AppColors.primary,
                                    width: 3,
                                  )
                                : null,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                            child: Center(
                              child: Text(
                                petType['icon'],
                                style: const TextStyle(fontSize: 40),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Flexible(
                          child: Text(
                            petType['name'],
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      // Next Button
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(24.0),
        child: ElevatedButton(
          onPressed: selectedPetType != null
              ? () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PetCategoryScreen(
                        petType: selectedPetType!,
                      ),
                    ),
                  );
                }
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.buttonPrimary,
            foregroundColor: AppColors.buttonText,
            padding: const EdgeInsets.symmetric(vertical: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            elevation: 0,
            disabledBackgroundColor: AppColors.border,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Next',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
