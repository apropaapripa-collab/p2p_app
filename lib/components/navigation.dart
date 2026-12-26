import 'package:flutter/material.dart';
import '../core/colors.dart';

class BottomNavigation extends StatelessWidget {
  const BottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(
          top: BorderSide(color: AppColors.border),
        ),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Icon(Icons.home_outlined, color: AppColors.blue, size: 26),
          Icon(Icons.swap_horiz, color: AppColors.grey, size: 26),
          Icon(Icons.person_outline, color: AppColors.grey, size: 26),
        ],
      ),
    );
  }
}