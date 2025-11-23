import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:fitness_force_desktop_app/views/widgets/MyButton.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class UpdateSuperAdminPasswordController extends GetxController {
  final previousUsernameFieldController = TextEditingController().obs;
  final previousPasswordController = TextEditingController().obs;
  final newUsernameFieldController = TextEditingController().obs;
  final newPasswordFieldController = TextEditingController().obs;

  final updateDateFieldController = TextEditingController().obs;
  final updateIdFieldController = TextEditingController().obs;

  Future<String> updateData(BuildContext context) async {
    try {
      String gymId = Commons.subscriber.id;
      final response = await http.get(
        Uri.parse(
          '${Commons.host}/Test/updateSuperAdminLogin.php?oldUsername=${previousUsernameFieldController.value.text}&oldPassword=${previousPasswordController.value.text}&newUsername=${newUsernameFieldController.value.text}&newpassword=${newPasswordFieldController.value.text}&gymId=$gymId',
        ),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        // If the server did return a 200 CREATED response,
        // then parse the JSON.
        if (jsonData['message'] == "Incorrect Username and Password") {
          showWrongUsernameDialog(context);
          return "";
        }

        if (jsonData['message'] == "data Updated Successfully") {
          showPaswordDialog(
            context,
            newUsernameFieldController.value.text,
            newPasswordFieldController.value.text,
          );
          previousUsernameFieldController.value.text = "";
          previousPasswordController.value.text = "";
          newUsernameFieldController.value.text = "";
          newPasswordFieldController.value.text = "";

          return "Data Updated";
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

  void showWrongUsernameDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          backgroundColor: Colors.white,
          child: Container(
            width: 400,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Wrong Username Password",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Please enter correct old Username and Password to update",
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Cancel Button
                      SizedBox(
                        width: 110,
                        height: 40,
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context, false),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFFE0E0E0)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            backgroundColor: Color(MyColors.themeColor),
                          ),
                          child: const Text(
                            "Ok",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void showPaswordDialog(
    BuildContext context,
    String username,
    String password,
  ) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        child: SizedBox(
          width: 550,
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
                    "Username Password has been updated",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),

                  const SizedBox(height: 20),

                  // Form Fields (Read-Only Style)
                  _infoCard("Username", username),
                  _infoCard("Password", password),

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
