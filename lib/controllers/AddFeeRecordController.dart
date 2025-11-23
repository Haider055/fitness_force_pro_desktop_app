import 'dart:convert';

import 'package:fitness_force_desktop_app/Others/DBFunctions.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:fitness_force_desktop_app/views/widgets/MyButton.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;

class AddFeeRecordController extends GetxController {
  final updateIdFieldController = TextEditingController().obs;
  final updateDateFieldController = TextEditingController().obs;

  final idFieldController = TextEditingController().obs;
  final nameFieldController = TextEditingController().obs;
  final fatherNameFieldController = TextEditingController().obs;
  final feeFieldController = TextEditingController().obs;
  final remainingFieldController = TextEditingController().obs;
  final monhtFieldController = TextEditingController().obs;
  final yearFieldController = TextEditingController().obs;
  final dateFieldController = TextEditingController().obs;
  final takenByFieldController = TextEditingController().obs;
  final searchController = TextEditingController().obs;

  String standardFee = "";
  String admFee = "";
  String premiumFee = "";
  String adminName = "";

  void setValueToFeeForm(Student student) {
    idFieldController.value.text = student.localId!;
    nameFieldController.value.text = student.name!;
    fatherNameFieldController.value.text = student.fatherName!;
    remainingFieldController.value.text = "0";
    if (student.package == "Standard Package") {
      feeFieldController.value.text = standardFee;
    }
    if (student.package! == "Special Training Package") {
      feeFieldController.value.text = premiumFee;
    }
  }

  Future<void> setAdminName() async {
    adminName = Commons.admin.name!;
    takenByFieldController.value.text = adminName;
  }

  Future<void> getsSaveData() async {
    standardFee = Commons.monthlyFee.standardFeeAmount!;
    premiumFee = Commons.monthlyFee.specialTrainingAmount!;
    admFee = Commons.monthlyFee.admissionFeeAmount!;
    dateFieldController.value.text = Commons.getCurrentDate();
    searchController.value.text = "";
  }

  Future<String> addStudentFee(
    BuildContext context,
    String id,
    String name,
    String fName,
    String fee,
    String month,
    String year,
    String date,
    String image,
    String remaining,
  ) async {
    try {
      String gymId = Commons.subscriber.id;
      final response = await http.get(
        Uri.parse(
          '${Commons.host}/Test/addFee.php?id=$id&name=$name&fathername=$fName&month=$month&year=$year&amount=$fee&date=$date&image=$image&remaining=$remaining&takenBy=${takenByFieldController.value.text}&gymId=$gymId',
        ),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        print(response.body);
        // If the server did return a 200 CREATED response,
        // then parse the JSON.

        if (jsonData['message'] == "Fee Already Paid") {
          Get.snackbar(
            "Fee Already Paid",
            "",
            colorText: Colors.white,
            backgroundColor: Colors.red,
          );
          return "Fee Already Paid";
        } else if (jsonData['message'] == "Fee Successfully added") {
          // Get.snackbar(
          //   "Fee Submitted Successfully",
          //   "",
          //   colorText: Colors.white,
          //   backgroundColor: Colors.green,
          // );

          showFeeSubmittedDialog(
            context,
            id,
            name,
            fName,
            fee,
            month,
            year,
            date,
            remaining,
          );
          Future.delayed(Duration(milliseconds: 200), () {
            idFieldController.value.text = "";
            nameFieldController.value.text = "";
            fatherNameFieldController.value.text = "";
            feeFieldController.value.text = "";
            remainingFieldController.value.text = "";
            monhtFieldController.value.text = "";
            yearFieldController.value.text = "";
          });

          return "Fee Submitted Successfully";
        } else {
          Get.snackbar(
            "Error",
            "",
            colorText: Colors.white,
            backgroundColor: Colors.red,
          );
          return "error";
        }
      } else {
        // If the server did not return a 200 CREATED response,
        // then throw an exception.
        Get.snackbar("Failed", "Oops!, Something went wrong");
        return "failed";
      }

      // Future<Student> createAlbum(String title) async {
      // }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<bool> pleseUpdateUpcomingFeeDate() async {
    try {
      String res = "";
      final response = await http.get(
        Uri.parse(
          'https://grey-spoonbill-449720.hostingersite.com/Test/updateUpComingFeeDate.php?id=${updateIdFieldController.value.text}&date=${updateDateFieldController.value.text}',
        ),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        // If the server did return a 200 CREATED response,
        // then parse the JSON.

        if (jsonData['message'] == "Data Updated successfully") {
          Get.snackbar(
            "Date Updated successfully",
            "",
            colorText: Colors.white,
            backgroundColor: Colors.green,
          );
          updateIdFieldController.value.text = "";
          updateDateFieldController.value.text = "";
          return true;
        } else {
          return false;
        }
      } else if (response.statusCode == 404) {
        Get.snackbar(
          "Member not found",
          "",
          colorText: Colors.white,
          backgroundColor: Colors.red,
        );
        return false;
      } else {
        Get.snackbar(
          "Something went wrong",
          "",
          colorText: Colors.white,
          backgroundColor: Colors.red,
        );
        return false;
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  void showFeeSubmittedDialog(
    BuildContext context,
    String id,
    String name,
    String fName,
    String fee,
    String month,
    String year,
    String date,
    String remaining,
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
                  SizedBox(height: 10),
                  const Text(
                    "Fee Submitted",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),

                  const SizedBox(height: 20),

                  // Form Fields (Read-Only Style)
                  _infoCard("ID", id),
                  _infoCard("Member Name", name),
                  _infoCard("Father Name", fName),
                  _infoCard("Month", month),
                  _infoCard("Year", year),
                  _infoCard("Amount", fee),
                  _infoCard("Remaining", remaining),
                  _infoCard("Submitted at", date),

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
