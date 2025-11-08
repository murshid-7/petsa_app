import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../widgets/progress_indicator_widget.dart';
import 'pet_details_screen.dart';

class PetCategoryScreen extends StatefulWidget {
  final String petType;

  const PetCategoryScreen({
    super.key,
    required this.petType,
  });

  @override
  State<PetCategoryScreen> createState() => _PetCategoryScreenState();
}

class _PetCategoryScreenState extends State<PetCategoryScreen> {
  String? selectedCategory;

  // Different categories based on pet type
  Map<String, List<String>> categoriesByType = {
    'Dog': [
      'Chihuahua',
      'Pomeranian',
      'Pug',
      'French Bulldog',
      'Border Collie',
      'Beagle',
      'Australian Shepherd',
      'Labrador Retriever',
      'Golden Retriever',
      'German Shepherd',
      'Rottweiler',
      'Siberian Husky',
      'Akita',
      'Doberman Pinscher',
      'Bloodhound',
      'Papillon',
      'Japanese Chin',
    ],
    'Cat': [
      'Persian',
      'Siamese',
      'Maine Coon',
      'Ragdoll',
      'British Shorthair',
      'Scottish Fold',
      'Sphynx',
      'Bengal',
    ],
    'Bird': [
      'Parrot',
      'Canary',
      'Budgie',
      'Cockatiel',
      'Lovebird',
      'Finch',
    ],
    'Rabbits': [
      'Holland Lop',
      'Netherland Dwarf',
      'Flemish Giant',
      'Mini Rex',
      'Lionhead',
    ],
    'Fish': [
      'Goldfish',
      'Betta',
      'Guppy',
      'Angelfish',
      'Tetra',
    ],
    'Hamster': [
      'Syrian',
      'Dwarf',
      'Roborovski',
      'Chinese',
    ],
    'Reptiles': [
      'Gecko',
      'Iguana',
      'Bearded Dragon',
      'Turtle',
      'Snake',
    ],
    'Chicken': [
      'Rhode Island Red',
      'Leghorn',
      'Plymouth Rock',
      'Orpington',
    ],
  };

  @override
  Widget build(BuildContext context) {
    final categories = categoriesByType[widget.petType] ?? [];

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Pet Category',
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
              currentStep: 2,
            ),
          ),
          // Categories List
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24),
              child: Wrap(
                spacing: 12,
                runSpacing: 12,
                children: categories.map((category) {
                  final isSelected = selectedCategory == category;
                  
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.background
                            : AppColors.background,
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.border,
                          width: isSelected ? 2 : 1,
                        ),
                      ),
                      child: Text(
                        category,
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.textPrimary,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
      // Next Button
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(24.0),
        child: ElevatedButton(
          onPressed: selectedCategory != null
              ? () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PetDetailsScreen(
                        petType: widget.petType,
                        petCategory: selectedCategory!,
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
