import 'dart:convert';

import 'package:fitness_force_desktop_app/models/SaleRecord.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/models/Expence.dart';
import 'package:fitness_force_desktop_app/views/widgets/MyButton.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ProductSaleController extends GetxController {
  final nameFieldController = TextEditingController().obs;
  final productAmountFieldController = TextEditingController().obs;
  final profitFieldController = TextEditingController().obs;
  final dateFieldController = TextEditingController().obs;
  final adminFieldController = TextEditingController().obs;

  Future<String> addProductSale(
    BuildContext context,
    String name,
    String amount,
    String profit,
    String month,
    String year,
    String date,
    String admin,
  ) async {
    try {
      String gymId = Commons.subscriber.id;

      final uri = Uri.parse('${Commons.host}/Test/addProductSale.php').replace(
        queryParameters: {
          'name': name,
          'amount': amount,
          'profit': profit,
          'month': month,
          'year': year,
          'date': date,
          'admin_name': admin,
          'gymId': gymId,
        },
      );

      final response = await http.get(
        uri,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['message'] == "Sale Successfully added") {
          showSubmittedDialog(context, name, month, year, amount, date, profit);

          nameFieldController.value.text = "";
          productAmountFieldController.value.text = "";
          profitFieldController.value.text = "";

          return "Sale Submitted Successfully";
        } else {
          Get.snackbar(
            "Failed",
            jsonData['message'] ?? "Something went wrong",
            colorText: Colors.white,
            backgroundColor: Colors.red,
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

  Future<String> deleteSale(BuildContext context, String id) async {
    try {
      String date = Commons.getCurrentDate();
      String gymId = Commons.subscriber.id;

      final response = await http.get(
        Uri.parse('${Commons.host}/Test/deleteSale.php?id=$id&gymId=$gymId'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        // If the server did return a 200 CREATED response,
        // then parse the JSON.

        if (jsonData['message'] == "SALE DELETED SUCCESSFULLY") {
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

  Future<List<SaleRecord>> fetchSaleRecords(String month, String year) async {
    try {
      String gymId = Commons.subscriber.id;

      final response = await http.get(
        Uri.parse(
          "${Commons.host}/Test/getSalesByMonth.php?month=$month&year=$year&gymId=$gymId",
        ),
        headers: {"Content-Type": "application/json"},
      );

      if (response.statusCode != 200) {
        return [];
      }

      final jsonData = json.decode(response.body);

      if (jsonData["status"] == 200 &&
          jsonData["message"] == "DATA FETCHED SUCCESSFULLY") {
        List dataList = jsonData["data"];

        return dataList.map((item) => SaleRecord.fromJson(item)).toList();
      } else {
        return [];
      }
    } catch (e) {
      throw Exception("Failed to fetch sale records: $e");
    }
  }

  void showSubmittedDialog(
    BuildContext context,
    String name,
    String month,
    String year,
    String amount,
    String date,
    String profit, // <-- add this if you want to show profit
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
                    "Product Sale Added",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 20),

                  _infoCard("Product Name", name),
                  _infoCard("Selling Price", amount),
                  _infoCard("Profit", profit), // <-- Added
                  _infoCard("Date", date),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: 140,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(MyColors.themeColor),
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
