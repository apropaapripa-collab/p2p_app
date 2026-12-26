import 'package:flutter/material.dart';
import 'offer_card.dart';

class Offers extends StatelessWidget {
  const Offers({super.key});

  static const List<Map<String, String>> offers = [
    {
      'price': '0.30 TON',
      'name': 'Alex Morgan',
      'transactions': '2',
      'available': '209.95 USDT',
      'limits': '1 - 50 TON',
    },
    {
      'price': '0.33 TON',
      'name': 'Sasha Grey',
      'transactions': '12',
      'available': '300.00 USDT',
      'limits': '1 - 50 TON',
    },
    {
      'price': '0.31 TON',
      'name': 'Eva Green',
      'transactions': '25',
      'available': '450.00 USDT',
      'limits': '5 - 100 TON',
    },
    {
      'price': '0.32 TON',
      'name': 'Daniel Smith',
      'transactions': '48',
      'available': '700.00 USDT',
      'limits': '10 - 150 TON',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Предложения',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 14),
        ...offers.map(
          (offer) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: OfferCard(
              price: offer['price']!,
              name: offer['name']!,
              transactions: offer['transactions']!,
              available: offer['available']!,
              limits: offer['limits']!,
            ),
          ),
        ),
      ],
    );
  }
}