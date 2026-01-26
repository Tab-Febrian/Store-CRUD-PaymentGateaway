import 'package:get/get.dart';
import 'package:payment_gateaway_app/models/product_model.dart';

class CartController extends GetxController {
  RxList<ProductModel> cartItems = <ProductModel>[].obs;

  void addToCart(ProductModel product) {
    cartItems.add(product);
    Get.snackbar('Berhasil', '${product.name} ditambahkan ke order');
  }

  void removeFromCart(ProductModel product) {
    cartItems.remove(product);
  }

  void clearCart() {
    cartItems.clear();
  }

  int get totalPrice =>
      cartItems.fold(0, (sum, item) => sum + item.price);
}
