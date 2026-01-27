import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payment_gateaway_app/controller/order_controller.dart';
import 'package:payment_gateaway_app/utils/app_colors.dart';
import 'package:payment_gateaway_app/utils/app_text_style.dart';
import 'payment_page.dart';

class OrderPage extends StatelessWidget {
  OrderPage({super.key});

  final OrderController controller = Get.find<OrderController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Order', style: AppTextStyle.headingMedium),
        backgroundColor: AppColors.card,
        elevation: 0,
      ),
      body: Column(
        children: [
          /// LIST ORDER
          Expanded(
            child: Obx(() {
              if (controller.orders.isEmpty) {
                return Center(
                  child: Text(
                    'Belum ada pesanan',
                    style: AppTextStyle.bodyMedium,
                  ),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: controller.orders.length,
                itemBuilder: (context, index) {
                  final product = controller.orders[index];

                  return Card(
                    color: AppColors.card,
                    elevation: 1.5,
                    margin:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: const BorderSide(color: AppColors.border),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          /// IMAGE
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: AppColors.primaryLight,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: product.imageUrl != null
                                ? Image.network(
                                    product.imageUrl!,
                                    fit: BoxFit.cover,
                                  )
                                : const Icon(
                                    Icons.inventory_2_outlined,
                                    color: AppColors.primary,
                                  ),
                          ),

                          const SizedBox(width: 12),

                          /// INFO
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product.name,
                                  style: AppTextStyle.bodyLarge.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Rp ${product.price}',
                                  style: AppTextStyle.bodyMedium.copyWith(
                                    color: AppColors.success,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          /// DELETE
                          IconButton(
                            icon: const Icon(
                              Icons.delete,
                              color: AppColors.error,
                            ),
                            onPressed: () =>
                                controller.removeFromOrder(product),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),

          /// BOTTOM SUMMARY (KAYAK HOME PAGE)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: AppColors.card,
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total',
                      style: AppTextStyle.bodyMedium,
                    ),
                    Obx(
                      () => Text(
                        'Rp ${controller.totalPrice}',
                        style: AppTextStyle.bodyLarge.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                onPressed: controller.orders.isEmpty
                    ? null
                    : () {
                        Get.to(
                          () => PaymentPage(),
                          arguments: {
                            'orders': controller.orders,
                            'total': controller.totalPrice,
                          },
                        );
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  disabledBackgroundColor: AppColors.border,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: Text(
                  'Bayar',
                  style: AppTextStyle.button,
                ),
              ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
