import 'dart:convert';

import 'package:fitness_force_desktop_app/models/Inventory.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class InventoryController extends GetxController {
  final nameFieldController = TextEditingController().obs;
  final purchaseAmountFieldController = TextEditingController().obs;
  final sellingAmountFieldController = TextEditingController().obs;
  final quantityFieldController = TextEditingController().obs;
  final dateFieldController = TextEditingController().obs;

  Future<String> addInventoryItem(
    BuildContext context,
    String name,
    String purchasePrice,
    String sellingPrice,
    String quantity,
    String addedDate,
  ) async {
    try {
      String gymId = Commons.subscriber.id;

      final uri = Uri.parse('${Commons.host}/Test/addInventoryItem.php')
          .replace(
            queryParameters: {
              'gymId': gymId,
              'name': name,
              'purchase_price': purchasePrice,
              'selling_price': sellingPrice,
              'quantity': quantity,
              'added_date': addedDate,
            },
          );

      final response = await http.get(
        uri,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );
      Commons.hideProgressDialog();

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['message'] == "Inventory item added successfully") {
          // Clear fields if needed
          nameFieldController.value.text = "";
          purchaseAmountFieldController.value.text = "";
          sellingAmountFieldController.value.text = "";
          quantityFieldController.value.text = "";
          showSubmittedDialog(
            context,
            name,
            purchasePrice,
            sellingPrice,
            quantity,
            addedDate,
          );
          return "success";
        } else {
          Commons.showCommonDialog(
            context,
            "Failed",
            jsonData['message'] ?? "Something went wrong",
          );
          return "failed";
        }
      } else {
        Commons.showCommonDialog(context, "Failed", "Server error");
        return "failed";
      }
    } catch (e) {
      Commons.showCommonDialog(context, "Error", e.toString());
      return "failed";
    }
  }

  Future<String> deleteInventory(BuildContext context, String id) async {
    try {
      String date = Commons.getCurrentDate();
      String gymId = Commons.subscriber.id;

      final response = await http.get(
        Uri.parse(
          '${Commons.host}/Test/deleteInventory.php?id=$id&gymId=$gymId',
        ),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );
      Commons.hideProgressDialog();

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        // If the server did return a 200 CREATED response,
        // then parse the JSON.

        if (jsonData['message'] == "Inventory item deleted") {
          return "done";
        } else {
          return "failed";
        }
      } else {
        // If the server did not return a 200 CREATED response,
        // then throw an exception.
        return "failed";
      }

      // Future<Student> createAlbum(String title) async {
      // }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<Inventory>> fetchInventoryRecords() async {
    try {
      String gymId = Commons.subscriber.id;

      final response = await http.get(
        Uri.parse("${Commons.host}/Test/getInventory.php?gymId=$gymId"),
        headers: {"Content-Type": "application/json"},
      );

      if (response.statusCode != 200) {
        return [];
      }

      final jsonData = json.decode(response.body);

      if (jsonData["status"] == 200 &&
          jsonData["message"] == "DATA FETCHED SUCCESSFULLY") {
        List dataList = jsonData["data"];

        return dataList.map((item) => Inventory.fromJson(item)).toList();
      } else {
        return [];
      }
    } catch (e) {
      throw Exception("Failed to fetch Inventory records: $e");
    }
  }

  Future<String> updateInventoryItem(
    BuildContext context,
    String id,
    String name,
    String purchasePrice,
    String sellingPrice,
    String quantity,
    String addedDate,
  ) async {
    try {
      String gymId = Commons.subscriber.id;

      final uri = Uri.parse('${Commons.host}/Test/updateInventory.php').replace(
        queryParameters: {
          'id': id,
          'gymId': gymId,
          'name': name,
          'purchase_price': purchasePrice,
          'selling_price': sellingPrice,
          'quantity': quantity,
          'added_date': addedDate,
        },
      );

      final response = await http.get(
        uri,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      Get.back();
      if (response.statusCode == 200) {
        if (jsonData['message'] == "Inventory item updated successfully") {
          Commons.showCommonDialog(
            context,
            "Updated",
            "Inventory item updated successfully",
          );
          return "success";
        } else {
          Commons.showCommonDialog(
            context,
            "Failed",
            jsonData['message'] ?? "Something went wrong",
          );
          return "failed";
        }
      } else {
        Get.snackbar(
          "Failed",
          "Server error",
          colorText: Colors.white,
          backgroundColor: Colors.red,
        );
        return "failed";
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        colorText: Colors.white,
        backgroundColor: Colors.red,
      );
      return "failed";
    }
  }

  void showSubmittedDialog(
    BuildContext context,
    String name,
    String purchasePrice,
    String sellingPrice,
    String quantity,
    String addedDate,
  ) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        child: SizedBox(
          width: 450,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    "lib/assets/icons/main_icon.svg",
                    width: 100,
                    height: 20,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 10),

                  const Text(
                    "Inventory Added",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 25),

                  _infoCard("Item Name", name),
                  _infoCard("Purchase Price", purchasePrice),
                  _infoCard("Selling Price", sellingPrice),
                  _infoCard("Quantity", quantity),
                  _infoCard("Added Date", addedDate),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: 140,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        "OK",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoCard(String title, String value) {
    return Container(
      width: double.infinity,
      height: 40,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 15, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
