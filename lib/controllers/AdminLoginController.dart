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

class Adminlogincontroller extends GetxController {
  final idFieldController = TextEditingController().obs;
  final userNameFieldController = TextEditingController().obs;
  final passFieldController = TextEditingController().obs;

  Future<String> adminLoginFunc(BuildContext context) async {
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
      Commons.hideProgressDialog();
      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        // If the server did return a 200 CREATED response,
        // then parse the JSON.

        if (jsonData.keys.contains('data')) {
          List<dynamic> data = jsonData['data'];
          Admin? admin = Admin.fromJson(data.first);
          Dbfunctions.addOrUpdateAdmins(admin);
          Commons.subscriber = Dbfunctions.getAllSubscribers().first;
          Commons.admin = admin;
          Commons.monthlyFee = Dbfunctions.getAllMonthlyFee().first;
        } else {
          Commons.showCommonDialog(context, "Error", "Something went wrong");
          return "";
        }
        userNameFieldController.value.text = "";
        passFieldController.value.text = "";
        if (Dbfunctions.getAllAdmins().isNotEmpty) {
          Get.to(const MainScreen());
        } else {
          Commons.showCommonDialog(context, "Error", "Data not saved");
        }
        return "Login Successfully";
      } else {
        // If the server did not return a 200 CREATED response,
        // then throw an exception.
        Commons.showCommonDialog(
          context,
          "Wrong Username OR Password",
          "The Username or password you entered is wrong",
        );
        return "failed";
      }

      // Future<Student> createAlbum(String title) async {
      // }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<String> fitnessForceLoginFunc(BuildContext context) async {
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
      Commons.hideProgressDialog();
      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        // If the server did return a 200 CREATED response,
        // then parse the JSON.

        if (jsonData.keys.contains('data')) {
          List<dynamic> data = jsonData['data'];
          Subscriber? subscriber = Subscriber.fromJson(data.first);
          Dbfunctions.addOrUpdateSubscriber(subscriber);
          await getGymFeeInfo(id, context);
        } else {
          Commons.showCommonDialog(context, "Error", "Something went wrong");
          return "";
        }
        return "";
      } else {
        // If the server did not return a 200 CREATED response,
        // then throw an exception.
        Commons.showCommonDialog(
          context,
          "Wrong credentials",
          "Something went wrong",
        );
        return "failed";
      }

      // Future<Student> createAlbum(String title) async {
      // }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<String> getGymFeeInfo(String id, BuildContext context) async {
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
          Dbfunctions.addOrUpdateMonthlyFee(monthlyFee);
          userNameFieldController.value.text = "";
          passFieldController.value.text = "";
          idFieldController.value.text = "";
          if (Dbfunctions.getAllSubscribers().isNotEmpty &&
              Dbfunctions.getAllMonthlyFee().isNotEmpty) {
            Get.to(const AdminLoginScreen());
          } else {
            Commons.showCommonDialog(context, "Error", "Data not saved");
          }
          return "Login Successfully";
        } else {
          Commons.showCommonDialog(context, "Error", "Something went wrong");
          return "";
        }
      } else {
        // If the server did not return a 200 CREATED response,
        // then throw an exception.
        Commons.showCommonDialog(context, "Error", "Something went wrong");
        return "failed";
      }

      // Future<Student> createAlbum(String title) async {
      // }
    } catch (e) {
      throw Exception(e);
    }
  }
}
