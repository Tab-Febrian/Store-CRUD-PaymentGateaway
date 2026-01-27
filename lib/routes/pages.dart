import 'package:get/route_manager.dart';
import 'package:payment_gateaway_app/Pages/payment_page.dart';
import 'package:payment_gateaway_app/bindings/dashboard_binding.dart';
import 'package:payment_gateaway_app/pages/dashboard_page.dart';
import 'package:payment_gateaway_app/routes/routes.dart';
import 'package:payment_gateaway_app/pages/order_page.dart';
import 'package:payment_gateaway_app/pages/midtrans_page.dart';

class AppPages {
  static final pages = [
    // GetPage(name: AppRoutes.home, page: () => HomePage()),
    GetPage(
      name: AppRoutes.dashboard,
      page: () => DashboardPage(),
      binding: DashboardBinding(),
    ),
    GetPage(name: AppRoutes.order, page: () => OrderPage()),
    GetPage(name: AppRoutes.payment, page: () => PaymentPage()),
    GetPage(name: AppRoutes.midtrans, page: () => MidtransPage()),
  ];
}
