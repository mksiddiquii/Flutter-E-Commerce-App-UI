import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/category_chip.dart';
import '../widgets/vet_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cardWhite,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---- Greeting header ----
              const Text(
                'Hi Kamran',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'Good Morning!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(height: 20),

              // ---- Join community banner ----
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: AspectRatio(
                  aspectRatio: 2.05,
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: AppColors.primaryOrange,
                      image: DecorationImage(
                        image: AssetImage('assets/images/cat_banner.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(18, 16, 8, 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            const Text(
                              'Join The\nCommunity',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                height: 1.25,
                              ),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: AppColors.primaryOrange,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              child: const Text(
                                'Join Now',
                                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 10,
                        right: 10,
                        child: Container(
                          width: 20,
                          height: 20,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.close, size: 12, color: AppColors.primaryOrange),
                        ),
                      ),
                    ],
                  ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // ---- Category section ----
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'Category',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.navy),
                  ),
                  Text(
                    'See All',
                    style: TextStyle(fontSize: 12, color: AppColors.primaryOrange, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  CategoryChip(imagePath: 'assets/images/vet.png', label: 'Vet'),
                  CategoryChip(imagePath: 'assets/images/grooming.png', label: 'Grooming'),
                  CategoryChip(imagePath: 'assets/images/food.png', label: 'Foods'),
                  CategoryChip(imagePath: 'assets/images/play.png', label: 'Playing'),
                ],
              ),
              const SizedBox(height: 26),

              // ---- Nearby veterinary section ----
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'Nearby Veterinary',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.navy),
                  ),
                  Text(
                    'See All',
                    style: TextStyle(fontSize: 12, color: AppColors.primaryOrange, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const VetCard(
                name: 'DR.M ALI KHAN',
                specialty: 'Veterinary Dental',
                price: 'Rs 75.000',
                distance: '1.5 km',
                avatarImagePath: 'assets/images/doctor1.png',
              ),
              const VetCard(
                name: 'DR. SHAISTA A BHATTI',
                specialty: 'Veterinary Dental',
                price: 'Rs 105.000',
                distance: '1.9 km',
                avatarImagePath: 'assets/images/doctor2.png',
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.navBarCream,
          borderRadius: BorderRadius.circular(26),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.home_rounded, color: AppColors.primaryOrange, size: 35),
                const SizedBox(height: 3),
                Container(
                  width: 4,
                  height: 4,
                  decoration: const BoxDecoration(
                    color: AppColors.primaryOrange,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
            const Icon(Icons.chat_bubble_outline_rounded, color: AppColors.navIconMuted, size: 30),
            Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: AppColors.primaryOrange,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.shopping_bag_rounded, color: Colors.white, size: 20),
            ),
            const Icon(Icons.notifications_none_rounded, color: AppColors.navIconMuted, size: 35),
            const Icon(Icons.person_outline_rounded, color: AppColors.navIconMuted, size: 35),
          ],
        ),
      ),
    );
  }
}
