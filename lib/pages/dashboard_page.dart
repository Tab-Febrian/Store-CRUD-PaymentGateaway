import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payment_gateaway_app/controller/dashboard_controller.dart';
import 'package:payment_gateaway_app/payment/payment_controller.dart';
import 'package:payment_gateaway_app/pages/home_page.dart';
import 'package:payment_gateaway_app/pages/order_page.dart';
import 'package:payment_gateaway_app/pages/profile_page.dart';

class DashboardPage extends StatelessWidget {
  DashboardPage({super.key});

  final dashboardController = Get.find<DashboardController>();
  final paymentController = Get.find<PaymentController>();

  final List<Widget> pages = [
    HomePage(),
    OrderPage(),
    ProfilePage()
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
      body: Column(
        children: [
          // ===== STATUS PEMBAYARAN =====
          Obx(() {
            if (paymentController.paymentStatus.isEmpty) {
              return const SizedBox.shrink();
            }

            return Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: paymentController.paymentStatusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: paymentController.paymentStatusColor,
                ),
              ),
              child: Text(
                paymentController.paymentStatusLabel,
                style: TextStyle(
                  color: paymentController.paymentStatusColor,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            );
          }),

          Expanded(
            child: pages[dashboardController.currentIndex.value],
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: dashboardController.currentIndex.value,
        onTap: dashboardController.changeIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: "List Product",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopify),
            label: "Shop",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    ));
  }
}
