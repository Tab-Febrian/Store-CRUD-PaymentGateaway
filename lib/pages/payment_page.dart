import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payment_gateaway_app/controller/order_controller.dart';
import 'package:payment_gateaway_app/utils/app_colors.dart';
import 'package:payment_gateaway_app/utils/app_text_style.dart';
import 'midtrans_page.dart';

class PaymentPage extends StatelessWidget {
  PaymentPage({super.key});

  final OrderController orderC = Get.find<OrderController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Detail Pembayaran', style: AppTextStyle.headingMedium),
        backgroundColor: AppColors.card,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: orderC.orders.length,
              itemBuilder: (context, index) {
                final product = orderC.orders[index];
                return Card(
                  color: AppColors.card,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: AppColors.border),
                  ),
                  child: ListTile(
                    title: Text(product.name,
                        style: AppTextStyle.bodyLarge),
                    subtitle: Text(
                      'Rp ${product.price}',
                      style: AppTextStyle.bodyMedium.copyWith(
                        color: AppColors.success,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          /// TOTAL + BUTTON
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: AppColors.card,
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Total Pembayaran',
                  style: AppTextStyle.bodyMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  'Rp ${orderC.totalPrice}',
                  style: AppTextStyle.headingMedium,
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {
                    Get.to(() => MidtransPage(), arguments: {
                      'grossAmount': orderC.totalPrice,
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: Text(
                    'Lanjutkan Pembayaran',
                    style: AppTextStyle.button,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
