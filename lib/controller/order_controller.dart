import 'package:get/get.dart';
import '../models/product_model.dart';

class OrderController extends GetxController {
  final RxList<ProductModel> orders = <ProductModel>[].obs;

  void addToOrder(ProductModel product) {
    orders.add(product);
  }

  void removeFromOrder(ProductModel product) {
    orders.remove(product);
  }

  int get totalPrice =>
      orders.fold(0, (sum, item) => sum + item.price);
}
