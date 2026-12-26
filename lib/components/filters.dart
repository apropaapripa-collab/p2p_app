import 'package:flutter/material.dart';
import '../core/colors.dart';

class Filters extends StatelessWidget {
  const Filters({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Способ оплаты',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: AppColors.dark,
          ),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _FilterItem(title: 'Все способы', selected: true),
              _FilterItem(title: 'Сбербанк'),
              _FilterItem(title: 'Т-Банк'),
              _FilterItem(title: 'Альфа-Банк'),
            ],
          ),
        ),
      ],
    );
  }
}

class _FilterItem extends StatelessWidget {
  final String title;
  final bool selected;

  const _FilterItem({
    required this.title,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 11,
      ),
      decoration: BoxDecoration(
        color: selected ? AppColors.blue : AppColors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          color: selected ? AppColors.white : AppColors.dark,
        ),
      ),
    );
  }
}