import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/models/Admin.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class AllAdminsController extends GetxController {
  Future<List<Admin>> fetchAdmins() async {
    List<Admin> list = [];
    String gymId = Commons.subscriber.id;
    try {
      final response = await http.get(
        Uri.parse("${Commons.host}/Test/getAllAdmins.php?gymId=$gymId"),
        headers: {"Content-Type": "application/json"},
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData["message"] == "DATA FETCHED SUCCESSFULLY") {
          Iterable l = jsonData["data"];
          list = List<Admin>.from(l.map((model) => Admin.fromJson(model)));
          return list;
        }
      } else {
        Get.snackbar(
          "Something went wrong, Failed to load admins",
          "",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        throw Exception("Failed to load admins");
      }
    } catch (e) {
      e.printError();
    }
    return list;
  }

  Future<String> deleteAdminPlease(String username) async {
    try {
      String gymId = Commons.subscriber.id;
      final data = await http.get(
        Uri.parse(
          "${Commons.host}/Test/deleteAdmin.php?username=$username&gymId=$gymId",
        ),
        headers: {"Content-Type": "application/json"},
      );
      Commons.hideProgressDialog();
      if (data.statusCode == 200) {
        if (json.decode(data.body)['message'] == "DATA DELTED SUCCESSFULLY") {
          return "ok";
        }
        return "failed";
      } else {
        return "failed";
      }
    } catch (e) {
      e.printError();
    }
    return "failed";
  }
}
