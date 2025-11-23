import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/views/screens/AdminLoginScreen.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class SuperAdminSignupController extends GetxController {
  final nameFieldController = TextEditingController().obs;
  final usernameFieldController = TextEditingController().obs;
  final passwordFieldController = TextEditingController().obs;
  final confirmPasswordFieldController = TextEditingController().obs;

  Future<String> pleaseMakeSuperAdmin() async {
    try {
      final response = await http.get(
        Uri.parse(
          '${Commons.host}/Test/addSubAdmin.php?name=${nameFieldController.value.text}&type=Super-Admin&username=${usernameFieldController.value.text}&password=${passwordFieldController.value.text}',
        ),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        // If the server did return a 200 CREATED response,
        // then parse the JSON.

        if (jsonData['message'] == "Admin Successfully added") {
          Get.snackbar(
            "Super-Admin Successfully Registered!",
            "You can now login as Super-Admin",
            colorText: Colors.white,
          );
          setFirstTimeConditiontoNo();
          Get.to(
            const AdminLoginScreen(),
            transition: Transition.rightToLeft, // Left-to-right animation
            duration: const Duration(
              milliseconds: 500,
            ), // Optional: animation duration
          );
          nameFieldController.value.text = "";
          usernameFieldController.value.text = "";
          passwordFieldController.value.text = "";
          confirmPasswordFieldController.value.text = "";
          return "Successfully";
        }
      } else {
        Get.snackbar("Something went wrong", "", colorText: Colors.white);
        return "Something went wrong";
      }
    } catch (e) {
      throw Exception(e);
    }
    Get.snackbar("Something went wrong", "", colorText: Colors.white);
    return "Something went wrong";
  }

  void setFirstTimeConditiontoNo() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      prefs.setString('isFirstTime', "no");
    } catch (e) {
      e.printError();
    }
  }
}
