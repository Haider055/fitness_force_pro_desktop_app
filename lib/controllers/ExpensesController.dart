import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/models/Expence.dart';
import 'package:fitness_force_desktop_app/views/widgets/MyButton.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ExpensesController extends GetxController {
  final nameFieldController = TextEditingController().obs;
  final amountFieldController = TextEditingController().obs;
  final monhtFieldController = TextEditingController().obs;
  final yearFieldController = TextEditingController().obs;

  Future<String> addExpence(
    BuildContext context,
    String name,
    String amount,
    String month,
    String year,
  ) async {
    try {
      String date = Commons.getCurrentDate();
      String gymId = Commons.subscriber.id;

      final response = await http.get(
        Uri.parse(
          '${Commons.host}/Test/addExpence.php?name=$name&amount=$amount&month=$month&year=$year&date=$date&gymId=$gymId',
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

        if (jsonData['message'] == "Expence Successfully added") {
          showSubmittedDialog(context, name, month, year, amount, date);
          nameFieldController.value.text = "";
          amountFieldController.value.text = "";
          monhtFieldController.value.text = "";
          yearFieldController.value.text = "";

          return "Fee Submitted Successfully";
        } else {
          Get.snackbar(
            "Failed",
            "Oops!, Something went wrong",
            colorText: Colors.white,
            backgroundColor: Colors.red,
          );
          return "failed";
        }
      } else {
        // If the server did not return a 200 CREATED response,
        // then throw an exception.
        Get.snackbar(
          "Failed",
          "Oops!, Something went wrong",
          colorText: Colors.white,
          backgroundColor: Colors.red,
        );
        return "failed";
      }

      // Future<Student> createAlbum(String title) async {
      // }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<String> deleteExpence(BuildContext context, String id) async {
    try {
      String date = Commons.getCurrentDate();
      String gymId = Commons.subscriber.id;

      final response = await http.get(
        Uri.parse('${Commons.host}/Test/deleteExpence.php?id=$id&gymId=$gymId'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );
      Commons.hideProgressDialog();

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        // If the server did return a 200 CREATED response,
        // then parse the JSON.

        if (jsonData['message'] == "DATA DELTED SUCCESSFULLY") {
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

  Future<List<Expence>> fetchExpenceRecords(String month, String year) async {
    try {
      List<Expence> list = [];
      final response = await http.get(
        Uri.parse(
          "${Commons.host}/Test/getExpences.php?month=$month&year=$year",
        ),
        headers: {"Content-Type": "application/json"},
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['message'] == "DATA FETCHED SUCCESSFULLY") {
          Iterable l = json.decode(response.body)["data"];
          list = List<Expence>.from(l.map((model) => Expence.fromJson(model)));
          return list;
        } else {
          return list;
        }
      } else if (response.statusCode == 404) {
        return list;
      } else {
        Get.snackbar(
          "Error",
          "Something went wrong!",
          colorText: Colors.white,
          backgroundColor: Colors.red,
        );
        return list;
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  void showSubmittedDialog(
    BuildContext context,
    String name,
    String month,
    String year,
    String amount,
    String date,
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
                    "Expence Added",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),

                  const SizedBox(height: 20),

                  // Form Fields (Read-Only Style)
                  _infoCard("Expence Name", name),
                  _infoCard("Expence Amount", amount),
                  _infoCard("Date", date),
                  _infoCard("Month", month),
                  _infoCard("Year", year),

                  const SizedBox(height: 10),

                  // OK Button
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
