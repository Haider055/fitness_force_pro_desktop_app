import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/models/Notify.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class NotificationscCntroller extends GetxController {
  Future<List<Notify>> getAllNotfiLicationsst() async {
    List<Notify> list = [];
    String gymId = Commons.subscriber.id;

    final response = await http.get(
      Uri.parse("${Commons.host}/Test/getNotifications.php?gymId=$gymId"),
      headers: {"Content-Type": "application/json"},
    );

    Map<String, dynamic> jsonData = json.decode(response.body);

    if (response.statusCode == 200) {
      if (jsonData['message'] == "DATA FETCHED SUCCESSFULLY") {
        Iterable l = json.decode(response.body)["data"];
        list = List<Notify>.from(l.map((model) => Notify.fromJson(model)));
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
  }

  Future<bool> clearAllNotification() async {
    try {
      final data = await http.get(
        Uri.parse('${Commons.host}/Test/clearAllNotifications.php'),
        headers: {"Content-Type": "application/json"},
      );
      if (data.statusCode == 200) {
        Get.snackbar(
          "Notifications Clear",
          "",
          colorText: Colors.white,
          backgroundColor: Colors.green,
        );
        return true;
      } else {
        Get.snackbar(
          "Error",
          "Something went wrong!",
          colorText: Colors.white,
          backgroundColor: Colors.red,
        );
        return false;
      }
    } catch (e) {
      e.printError();
    }
    return false;
  }
}
