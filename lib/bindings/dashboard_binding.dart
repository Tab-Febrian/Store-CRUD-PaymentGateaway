import 'package:get/get.dart';
import 'package:payment_gateaway_app/controller/dashboard_controller.dart';
import 'package:payment_gateaway_app/payment/payment_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(DashboardController(), permanent: true);
    Get.put(PaymentController(), permanent: true);
  }
}
