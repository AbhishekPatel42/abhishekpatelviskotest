import 'dart:convert';
import 'package:abhishekviskotest/componets/base_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ProductController extends GetxController {
  var productList = <dynamic>[].obs;
  var productDetailData = <String, dynamic>{}.obs;
  var isLoading = false.obs;
  var isDetailLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getProductList();
  }

  Future<void> getProductList() async {
    final String url = baseSetings.productlist;
    try {
      isLoading(true);
      var response = await http.get(Uri.parse(url));
      if (response.statusCode == 200 || response.statusCode == 201) {
        print("Abhi:- getProductList response: ${response.body}");
        print("Abhi:- getProductList statusCode: ${response.statusCode}");
        var responseData = jsonDecode(response.body);
        if (responseData is List) {
          productList.assignAll(responseData);
        } else if (responseData is Map) {
          productList.assignAll([responseData]);
        }
      }
    } catch (e) {
      debugPrint("Abhi:- getException for getProductList: $e");
    } finally {
      isLoading(false);
    }
  }

  Future<void> productDetail(dynamic id) async {
    final String url = baseSetings.productlist;
    try {
      isDetailLoading(true);
      productDetailData.clear();
      var response = await http.get(Uri.parse("$url/$id"));

      if (response.statusCode == 200 || response.statusCode == 201) {
        var responseData = jsonDecode(response.body);
        productDetailData.assignAll(responseData);
        print("Abhi:- productDetail response: ${response.body}");
      }
    } catch (e) {
      print("Abhi:- productDetail Exception: $e");
    } finally {
      isDetailLoading(false);
    }
  }
}