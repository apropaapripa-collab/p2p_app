import 'package:flutter/material.dart';
import '../core/colors.dart';
import '../components/header.dart';
import '../components/send_form.dart';

class SendPage extends StatelessWidget {
  final String sellerName;
  final String price;

  const SendPage({
    super.key,
    required this.sellerName,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Header(),
            Expanded(
              child: SingleChildScrollView(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 700),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.arrow_back),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Отправить',
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: AppColors.dark,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Перевод продавцу $sellerName',
                            style: const TextStyle(
                              fontSize: 15,
                              color: AppColors.grey,
                            ),
                          ),
                          const SizedBox(height: 20),
                          SendForm(
                            sellerName: sellerName,
                            price: price,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}