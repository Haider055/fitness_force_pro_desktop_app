import 'dart:convert';
import 'package:fitness_force_desktop_app/Others/DBFunctions.dart';
import 'package:fitness_force_desktop_app/models/Admin.dart';
import 'package:fitness_force_desktop_app/models/MonthlyFee.dart';
import 'package:fitness_force_desktop_app/models/Subscriber.dart';
import 'package:fitness_force_desktop_app/views/screens/AdminLoginScreen.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/views/screens/MainScreen.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class Adminlogincontroller extends GetxController {
  final idFieldController = TextEditingController().obs;
  final userNameFieldController = TextEditingController().obs;
  final passFieldController = TextEditingController().obs;

  Future<String> adminLoginFunc() async {
    String userName = "";
    String pass = "";
    userName = userNameFieldController.value.text.toString();
    pass = passFieldController.value.text.toString();
    String gymId = Dbfunctions.getAllSubscribers().first.id;
    try {
      final response = await http.get(
        Uri.parse(
          "${Commons.host}/Test/adminLogin.php?username=$userName&password=$pass&gymId=$gymId",
        ),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );
      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        // If the server did return a 200 CREATED response,
        // then parse the JSON.

        if (jsonData.keys.contains('data')) {
          List<dynamic> data = jsonData['data'];
          Admin? admin = Admin.fromJson(data.first);
          if (admin != null) {
            Dbfunctions.addOrUpdateAdmins(admin);
            Commons.subscriber = Dbfunctions.getAllSubscribers().first;
            Commons.admin = admin;
            Commons.monthlyFee = Dbfunctions.getAllMonthlyFee().first;
          }
          Get.snackbar(
            "Login Successfully",
            "",
            colorText: Colors.white,
            backgroundColor: Colors.green,
          );
        } else {
          Get.snackbar(
            "Something went wrong",
            "",
            colorText: Colors.white,
            backgroundColor: Colors.red,
          );
          return "";
        }
        userNameFieldController.value.text = "";
        passFieldController.value.text = "";
        if (Dbfunctions.getAllAdmins().length > 0) {
          Get.to(const MainScreen());
        } else {
          Get.snackbar(
            "Data not saved",
            "",
            colorText: Colors.white,
            backgroundColor: Colors.green,
          );
        }
        return "Login Successfully";
      } else {
        // If the server did not return a 200 CREATED response,
        // then throw an exception.
        Get.snackbar(
          "Wrong Username OR Password",
          "",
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

  Future<String> fitnessForceLoginFunc() async {
    String userName = "";
    String pass = "";
    String id = "";
    userName = userNameFieldController.value.text.toString();
    pass = passFieldController.value.text.toString();
    id = idFieldController.value.text.toString();
    try {
      final response = await http.get(
        Uri.parse(
          "${Commons.host}/Test/fitnessForceLogin.php?username=$userName&password=$pass&gymId=$id",
        ),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );
      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        // If the server did return a 200 CREATED response,
        // then parse the JSON.

        if (jsonData.keys.contains('data')) {
          List<dynamic> data = jsonData['data'];
          Subscriber? subscriber = Subscriber.fromJson(data.first);
          if (subscriber != null) {
            Dbfunctions.addOrUpdateSubscriber(subscriber);
            await getGymFeeInfo(id);
          }
        } else {
          Get.snackbar(
            "Something went wrong",
            "",
            colorText: Colors.white,
            backgroundColor: Colors.red,
          );
          return "";
        }
        return "";
      } else {
        // If the server did not return a 200 CREATED response,
        // then throw an exception.
        Get.snackbar(
          "Wrong Username OR Password",
          "",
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

  Future<String> getGymFeeInfo(String id) async {
    try {
      final response = await http.get(
        Uri.parse("${Commons.host}/Test/getGymFeeInfo.php?gymId=$id"),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );
      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        // If the server did return a 200 CREATED response,
        // then parse the JSON.

        if (jsonData.keys.contains('data')) {
          List<dynamic> data = jsonData['data'];
          MonthlyFee? monthlyFee = MonthlyFee.fromJson(data.first);
          if (monthlyFee != null) {
            Dbfunctions.addOrUpdateMonthlyFee(monthlyFee);
          }
          userNameFieldController.value.text = "";
          passFieldController.value.text = "";
          idFieldController.value.text = "";
          if (Dbfunctions.getAllSubscribers().length > 0 &&
              Dbfunctions.getAllMonthlyFee().length > 0) {
            Get.snackbar(
              "Login Successfully",
              "",
              colorText: Colors.white,
              backgroundColor: Colors.green,
            );
            Get.to(const AdminLoginScreen());
          } else {
            Get.snackbar(
              "Data not saved",
              "",
              colorText: Colors.white,
              backgroundColor: Colors.red,
            );
          }
          return "Login Successfully";
        } else {
          Get.snackbar(
            "Something went wrong",
            "",
            colorText: Colors.white,
            backgroundColor: Colors.red,
          );
          return "";
        }
      } else {
        // If the server did not return a 200 CREATED response,
        // then throw an exception.
        Get.snackbar(
          "Something went wrong",
          "",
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
}
