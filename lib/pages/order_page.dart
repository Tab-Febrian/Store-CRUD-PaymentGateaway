import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../payment/payment_controller.dart';
import '../payment/payment_webview.dart';

class OrderPage extends StatelessWidget {
  OrderPage({super.key});

  final paymentController = Get.find<PaymentController>();

  final List<Map<String, dynamic>> products = [
    {"name": "Jersey Timnas", "price": 100000},
    {"name": "Tiket Pertandingan", "price": 50000},
  ];

  int get totalPrice =>
      products.fold(0, (sum, item) => sum + item['price'] as int);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Order Summary')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            //List
            Expanded(
              child: ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      title: Text(product['name']),
                      trailing: Text(
                        "Rp ${product['price']}",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  );
                },
              ),
            ),

            //Total
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Total Pembayaran",
                    style: TextStyle(fontSize: 16),
                  ),
                  Text(
                    "Rp $totalPrice",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            //Bayar
            Obx(() {
              if (paymentController.isLoading.value) {
                return const CircularProgressIndicator();
              }

              return SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    final success = await paymentController
                        .startPayment(totalPrice);

                    if (success) {
                      Get.to(() => PaymentWebView(
                            url: paymentController.snapUrl.value,
                          ));
                    }
                  },
                  child: const Text("Bayar Sekarang"),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
