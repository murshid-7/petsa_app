import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import 'edit_pet_screen.dart';

class PetInformationScreen extends StatelessWidget {
  const PetInformationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Pet Information',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildPetCard(
            context,
            name: 'Puffy D Luffy',
            breed: 'German Shepherd',
            emoji: '🐕',
            backgroundColor: const Color(0xFFFF6B6B),
          ),
          const SizedBox(height: 16),
          _buildPetCard(
            context,
            name: 'Onty',
            breed: 'Maine Coon',
            emoji: '🐱',
            backgroundColor: const Color(0xFFFFA726),
          ),
          const SizedBox(height: 16),
          _buildPetCard(
            context,
            name: 'Michael',
            breed: 'Chameleons',
            emoji: '🦎',
            backgroundColor: const Color(0xFF66BB6A),
          ),
        ],
      ),
    );
  }

  Widget _buildPetCard(
    BuildContext context, {
    required String name,
    required String breed,
    required String emoji,
    required Color backgroundColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: backgroundColor,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                emoji,
                style: const TextStyle(fontSize: 28),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  breed,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          PopupMenuButton(
            icon: const Icon(Icons.more_horiz, color: AppColors.textSecondary),
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'edit',
                child: const Text('Edit'),
                onTap: () {
                  Future.delayed(Duration.zero, () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EditPetScreen(
                          petName: name,
                          petBreed: breed,
                          petEmoji: emoji,
                          backgroundColor: backgroundColor,
                        ),
                      ),
                    );
                  });
                },
              ),
              const PopupMenuItem(
                value: 'delete',
                child: Text('Delete', style: TextStyle(color: AppColors.error)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
