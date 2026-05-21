import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/homeController/add_to_card_controller.dart';
import '../controllers/homeController/product_controller.dart';
import 'add_to_card.dart';

class ProductDetailScreen extends StatefulWidget {
  final dynamic productId;
  const ProductDetailScreen({super.key, required this.productId});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final ProductController controller = Get.find<ProductController>();
  final cardController controllercard = Get.put(cardController());

  @override
  void initState() {
    super.initState();
    controller.productDetail(widget.productId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Detail"),
        centerTitle: true,
      ),
      floatingActionButton: Obx(() {
        var data = controller.productDetailData;
        if (data.isEmpty || controller.isDetailLoading.value) {
          return const SizedBox.shrink();
        }

        bool isInCart = controllercard.cartItems.any((item) => item['id'] == data['id']);

        return FloatingActionButton.extended(
          onPressed: () {
            controllercard.addToCart(data);
            Get.to(CartScreen());
          },
          backgroundColor: isInCart ? Colors.green : Colors.blue,
          icon: Icon(
            isInCart ? Icons.shopping_cart : Icons.add_shopping_cart,
            color: Colors.white,
          ),
          label: Text(
            isInCart ? "In Cart" : "Add to Cart",
            style: const TextStyle(color: Colors.white),
          ),
        );
      }),
      body: Obx(() {
        if (controller.isDetailLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        var data = controller.productDetailData;

        if (data.isEmpty) {
          return const Center(child: Text("Detail not found"));
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.network(
                  data['image'] ?? '',
                  height: 250,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 100),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                data['title'] ?? '',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "₹${data['price']}",
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: Colors.green),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.amber.shade100,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 18),
                        const SizedBox(width: 4),
                        Text(
                          "${data['rating']?['rate'] ?? 0.0} (${data['rating']?['count'] ?? 0} reviews)",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              Chip(
                label: Text(
                  (data['category'] ?? '').toString().toUpperCase(),
                  style: const TextStyle(fontSize: 12, color: Colors.white),
                ),
                backgroundColor: Colors.blueGrey,
              ),
              const SizedBox(height: 15),
              const Text(
                "Description",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                data['description'] ?? '',
                style: const TextStyle(fontSize: 15, color: Colors.grey, height: 1.4),
              ),
            ],
          ),
        );
      }),
    );
  }
}