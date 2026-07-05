import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Category icon chip. [imagePath] points at one of the pre-made
/// rounded-square PNGs (vet.png, grooming.png, food.png, play.png) which
/// already include their own background color baked in.
class CategoryChip extends StatelessWidget {
  const CategoryChip({
    super.key,
    required this.imagePath,
    required this.label,
  });

  final String imagePath;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            imagePath,
            width: 56,
            height: 56,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: AppColors.navy, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
