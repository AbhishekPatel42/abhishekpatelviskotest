import 'package:get/get.dart';

class cardController extends GetxController {
  var isLoading = false.obs;
  var productList = <dynamic>[].obs;
  var cartItems = <dynamic>[].obs;

  double get totalPrice {
    return cartItems.fold(0.0, (sum, item) {
      var price = item['price'];
      if (price is num) {
        return sum + price.toDouble();
      } else if (price is String) {
        return sum + (double.tryParse(price) ?? 0.0);
      }
      return sum;
    });
  }

  void addToCart(dynamic product) {
    if (!cartItems.any((item) => item['id'] == product['id'])) {
      cartItems.add(product);
      Get.snackbar(
        "Success",
        "${product['title']} Added to cart",
        snackPosition: SnackPosition.BOTTOM,
      );
    } else {
      Get.snackbar(
        "Notice",
        "Product already in cart!",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void removeFromCart(dynamic product) {
    cartItems.removeWhere((item) => item['id'] == product['id']);
  }
}