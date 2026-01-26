import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payment_gateaway_app/controller/dashboard_controller.dart';
import 'package:payment_gateaway_app/pages/home_page.dart';
import 'package:payment_gateaway_app/pages/order_page.dart';
import 'package:payment_gateaway_app/pages/profile_page.dart';

class DashboardMobilePage extends StatelessWidget {
  DashboardMobilePage({super.key});

  final controller = Get.find<DashboardController>();

  final List<Widget> pages = [
    HomePage(),
    OrderPage(),
    ProfilePage()
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
      body: pages[controller.currentIndex.value],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: controller.currentIndex.value,
        onTap: controller.changeIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: "List Product"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopify),
            label: "Shop"
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile"
          ),
        ]
      ),
    ),);
  }
}