import 'dart:convert';
import 'package:fitness_force_desktop_app/Others/DBFunctions.dart';
import 'package:fitness_force_desktop_app/models/MonthlyFee.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ResetFeeController extends GetxController {
  final standardFeeFieldController = TextEditingController().obs;
  final premiumFeeFieldController = TextEditingController().obs;
  final admissionFeeFieldController = TextEditingController().obs;

  Future<void> pleaseResetFee(BuildContext context) async {
    try {
      String gymId = Commons.subscriber.id;

      final response = await http.get(
        Uri.parse(
          '${Commons.host}/Test/updateGymFee.php?&standardFee=${standardFeeFieldController.value.text}&premiumFee=${premiumFeeFieldController.value.text}&admissionFee=${admissionFeeFieldController.value.text}&gymId=$gymId',
        ),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        // If the server did return a 200 CREATED response,
        // then parse the JSON.

        if (jsonData['message'] == "Fee Successfully updated" ||
            jsonData['message'] == "Fee Successfully added") {
          MonthlyFee fee = Commons.monthlyFee;
          fee.standardFeeAmount = standardFeeFieldController.value.text;
          fee.specialTrainingAmount = premiumFeeFieldController.value.text;
          fee.admissionFeeAmount = admissionFeeFieldController.value.text;
          Dbfunctions.addOrUpdateMonthlyFee(fee);
          showFeeSubmittedDialog(
            context,
            fee.standardFeeAmount!,
            fee.specialTrainingAmount!,
            fee.admissionFeeAmount!,
          );
        } else {
          Get.snackbar(
            "Something went wrong",
            "",
            colorText: Colors.white,
            backgroundColor: Colors.red,
          );
        }
      } else {
        Get.snackbar(
          "Something went wrong",
          "",
          colorText: Colors.white,
          backgroundColor: Colors.red,
        );
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  void showFeeSubmittedDialog(
    BuildContext context,
    String standardFee,
    String premiumFee,
    String admissionFee,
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
                    "Fee Info Updated",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),

                  const SizedBox(height: 20),

                  // Form Fields (Read-Only Style)
                  _infoCard("Standard Fee", standardFee),
                  _infoCard("Special Training Fee", premiumFee),
                  _infoCard("Admission Fee", admissionFee),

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
