import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payment_gateaway_app/controller/dashboard_controller.dart';
import 'package:payment_gateaway_app/pages/home_page.dart';
import 'package:payment_gateaway_app/pages/order_page.dart';
import 'package:payment_gateaway_app/pages/profile_page.dart';

class DashboardWidePage extends StatelessWidget {
  DashboardWidePage({super.key});

  final controller = Get.find<DashboardController>();

  final List<Widget> pages =  [
    HomePage(),
    OrderPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: controller.currentIndex.value,
            onDestinationSelected: controller.changeIndex,
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.list_alt),
                label: Text('List Product'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.shopify),
                label: Text('Shop'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.person),
                label: Text('Profile'),
              ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(
            child: pages[controller.currentIndex.value],
          ),
        ],
      ),
    ));
  }
}
