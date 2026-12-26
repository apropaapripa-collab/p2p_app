import 'package:flutter/material.dart';
import '../core/colors.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 18,
      ),
      color: AppColors.white,
      child: const Row(
        children: [
          Icon(
            Icons.currency_exchange,
            color: AppColors.blue,
            size: 28,
          ),
          SizedBox(width: 10),
          Text(
            'P2P Market',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.dark,
            ),
          ),
          Spacer(),
          Icon(
            Icons.account_circle_outlined,
            size: 28,
            color: AppColors.dark,
          ),
        ],
      ),
    );
  }
}