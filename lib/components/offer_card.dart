import 'package:flutter/material.dart';
import '../core/colors.dart';
import '../pages/send.dart';

class OfferCard extends StatelessWidget {
  final String price;
  final String name;
  final String transactions;
  final String available;
  final String limits;

  const OfferCard({
    super.key,
    required this.price,
    required this.name,
    required this.transactions,
    required this.available,
    required this.limits,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 520;

          final details = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _DetailRow(title: 'Доступно:', value: available),
              const SizedBox(height: 8),
              _DetailRow(title: 'Лимиты:', value: limits),
              const SizedBox(height: 8),
              const _DetailRow(
                title: 'Оплата:',
                value: 'Альфа, Т-Банк, Сбербанк',
              ),
            ],
          );

          final button = SizedBox(
            width: compact ? double.infinity : 110,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SendPage(
                      sellerName: name,
                      price: price,
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.blue,
                foregroundColor: AppColors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 13),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text('Купить'),
            ),
          );

          if (compact) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SellerInfo(
                  price: price,
                  name: name,
                  transactions: transactions,
                ),
                const SizedBox(height: 16),
                details,
                const SizedBox(height: 16),
                button,
              ],
            );
          }

          return Row(
            children: [
              Expanded(
                flex: 2,
                child: _SellerInfo(
                  price: price,
                  name: name,
                  transactions: transactions,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(flex: 3, child: details),
              const SizedBox(width: 16),
              button,
            ],
          );
        },
      ),
    );
  }
}

class _SellerInfo extends StatelessWidget {
  final String price;
  final String name;
  final String transactions;

  const _SellerInfo({
    required this.price,
    required this.name,
    required this.transactions,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          price,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.blue,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          name,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppColors.dark,
          ),
        ),
        Text(
          'Сделок: $transactions',
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.grey,
          ),
        ),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String title;
  final String value;

  const _DetailRow({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 5,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.grey,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.dark,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}