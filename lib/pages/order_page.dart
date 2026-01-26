import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../payment/payment_page.dart';

class OrderPage extends StatelessWidget {
  const OrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Order Page"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Ini Order",
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Get.to(() => PaymentPage());
              },
              child: Text("Bayar Sekarang"),
            ),
          ],
        ),
      ),
    );
  }
}
