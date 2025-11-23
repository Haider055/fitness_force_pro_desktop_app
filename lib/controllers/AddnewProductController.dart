import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/models/Product.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class AddNewProductController extends GetxController {
  final nameFieldController = TextEditingController().obs;
  final descFieldController = TextEditingController().obs;
  final priceFieldController = TextEditingController().obs;

  Future<bool> addProduct(File imageFile) async {
    try {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('${Commons.host}/Test/addProduct.php'),
      );

      // Add text fields
      request.fields.addAll({
        'name': nameFieldController.value.text,
        'desc': descFieldController.value.text,
        'price': priceFieldController.value.text,
      });

      // Add image
      request.files.add(
        await http.MultipartFile.fromPath('image', imageFile.path),
      );

      final response = await request.send();

      if (response.statusCode == 200) {
        Get.snackbar(
          "Product Added Successfully",
          "",
          colorText: Colors.white,
          backgroundColor: Colors.green,
        );

        nameFieldController.value.text = "";
        descFieldController.value.text = "";
        priceFieldController.value.text = "";
        return true;
      } else {
        Get.snackbar(
          "Error",
          "Failed to Add Product!",
          colorText: Colors.white,
          backgroundColor: Colors.red,
        );
        return false;
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<RxList<Product>> getProducts(int page) async {
    List<Product> list = [];
    try {
      final response = await http.get(
        Uri.parse("${Commons.host}/Test/getProducts.php"),
        headers: {"Content-Type": "application/json"},
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['message'] == "DATA FETCHED SUCCESSFULLY") {
          Iterable l = json.decode(response.body)["data"];
          list = List<Product>.from(l.map((model) => Product.fromJson(model)));
          return list.obs;
        } else {
          Get.snackbar(
            "Error",
            "Something went wrong!",
            colorText: Colors.white,
            backgroundColor: Colors.red,
          );
          return list.obs;
        }
      } else if (response.statusCode == 404) {
        return list.obs;
      } else {
        Get.snackbar(
          "Error",
          "Something went wrong!",
          colorText: Colors.white,
          backgroundColor: Colors.red,
        );
        return list.obs;
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<bool> deleteProduct(String id) async {
    List<Product> list = [];
    try {
      final response = await http.get(
        Uri.parse("${Commons.host}/Test/deleteProduct.php?id=$id"),
        headers: {"Content-Type": "application/json"},
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}
