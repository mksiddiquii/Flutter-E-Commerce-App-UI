import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// A single "Nearby Veterinary" list row.
/// Avatar uses the real doctor illustration PNG (doctor1.png / doctor2.png).
class VetCard extends StatelessWidget {
  const VetCard({
    super.key,
    required this.name,
    required this.specialty,
    required this.price,
    required this.distance,
    required this.avatarImagePath,
  });

  final String name;
  final String specialty;
  final String price;
  final String distance;
  final String avatarImagePath;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipOval(
            child: Image.asset(
              avatarImagePath,
              width: 52,
              height: 52,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 14, color: AppColors.navy)),
                const SizedBox(height: 2),
                Text(specialty,
                    style: const TextStyle(fontSize: 12, color: AppColors.grey)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(price,
                        style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.navy)),
                    const SizedBox(width: 10),
                    const Icon(Icons.location_on, size: 12, color: AppColors.grey),
                    const SizedBox(width: 2),
                    Text(distance, style: const TextStyle(fontSize: 12, color: AppColors.grey)),
                  ],
                )
              ],
            ),
          ),
          ClipOval(
            child: Image.asset(
              'assets/images/arrow.png',
              width: 32,
              height: 32,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
