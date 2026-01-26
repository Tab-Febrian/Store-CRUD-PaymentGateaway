import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payment_gateaway_app/Pages/payment_page.dart';
import 'package:payment_gateaway_app/models/product_model.dart';
import 'package:payment_gateaway_app/routes/routes.dart';

class OrderPage extends StatelessWidget {
  const OrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductModel? product = Get.arguments;

    // ⛔ Jika dibuka dari BottomNav
    if (product == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Order')),
        body: const Center(
          child: Text(
            'Belum ada pesanan',
            style: TextStyle(fontSize: 16),
          ),
        ),
      );
    }

    // ✅ Jika dibuka dari tombol Buy
    return Scaffold(
      appBar: AppBar(title: const Text('Order')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(product.name, style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 8),
            Text('Harga: Rp ${product.price}'),
            const SizedBox(height: 8),
            Text('Stock tersedia: ${product.stock}'),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Get.toNamed(
                    AppRoutes.payment,
                    arguments: product,
                  );
                },
                child: const Text('Bayar Sekarang'),
              ),
            )
          ],
        ),
      ),
    );
  }
}
