import 'package:flutter/material.dart';
import '../core/colors.dart';

class SendForm extends StatefulWidget {
  final String sellerName;
  final String price;

  const SendForm({
    super.key,
    required this.sellerName,
    required this.price,
  });

  @override
  State<SendForm> createState() => _SendFormState();
}

class _SendFormState extends State<SendForm> {
  final TextEditingController walletController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  @override
  void dispose() {
    walletController.dispose();
    amountController.dispose();
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Получатель',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          _inputField(
            controller: walletController,
            hint: 'Адрес кошелька',
          ),
          const SizedBox(height: 18),
          const Text(
            'Сумма',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          _inputField(
            controller: amountController,
            hint: 'Введите сумму',
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 18),
          const Text(
            'Сообщение',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          _inputField(
            controller: messageController,
            hint: 'Необязательно',
            maxLines: 3,
          ),
          const SizedBox(height: 18),
          Text(
            'Продавец: ${widget.sellerName}',
            style: const TextStyle(color: AppColors.grey),
          ),
          const SizedBox(height: 6),
          Text(
            'Цена: ${widget.price}',
            style: const TextStyle(
              color: AppColors.blue,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                if (walletController.text.trim().isEmpty ||
                    amountController.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Заполните адрес кошелька и сумму'),
                    ),
                  );
                  return;
                }

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Данные формы заполнены'),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.blue,
                foregroundColor: AppColors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                elevation: 0,
              ),
              child: const Text('Отправить'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: AppColors.background,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}