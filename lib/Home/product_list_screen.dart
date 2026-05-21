import 'package:abhishekviskotest/Home/product_detailscreen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth/login_screen.dart';
import '../controllers/homeController/product_controller.dart';
import '../controllers/login_controller.dart';

class ProcutListScreen extends StatelessWidget {
  const ProcutListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductController controller = Get.put(ProductController());
    final LoginController _loginController = Get.put(LoginController());

    return Scaffold(
      appBar: AppBar(
        title:  Text("Product List"),
        centerTitle: true,
        actions: [
          GestureDetector(
              onTap: (){
                _loginController.signOut();
                Get.offAll(LoginScreen());
              },
              child: Icon(Icons.exit_to_app_sharp))
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.productList.isEmpty) {
          return const Center(child: Text("No Products Found"));
        }

        return ListView.builder(
          itemCount: controller.productList.length,
          itemBuilder: (context, index) {
            var product = controller.productList[index];
            return GestureDetector(
              onTap: () {
                Get.to(() => ProductDetailScreen(productId: product['id']));
              },
              child: Card(
                margin: EdgeInsets.all(8.0),
                child: ListTile(
                  leading: Image.network(
                    product['image'] ?? '',
                    width: 50,
                    height: 50,
                    errorBuilder: (context, error, stackTrace) => Icon(Icons.broken_image_outlined),
                  ),
                  title: Text(
                    product['title'] ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text("₹${product['price']}"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      Text("${product['rating']?['rate'] ?? 0.0}"),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}