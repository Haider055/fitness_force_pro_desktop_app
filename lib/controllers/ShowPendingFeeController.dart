import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/models/StudentByFeeRecord.dart';
import 'package:fitness_force_desktop_app/models/StudentFee.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ShowPendingFeeController extends GetxController {
  final searchController = TextEditingController().obs;

  Future<List<StudentFee>> getPaidFeeByMonth(String month, String year) async {
    List<StudentFee> recordsList = [];
    try {
      String gymId = Commons.subscriber.id;
      final response = await http.get(
        Uri.parse(
          '${Commons.host}/Test/getFeeRecordByMonth.php?month=$month&year=$year&gymId=$gymId',
        ),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      if (response.statusCode == 200) {
        Iterable l = json.decode(response.body)["data"];
        recordsList = List<StudentFee>.from(
          l.map((model) => StudentFee.fromJson(model)),
        );

        return recordsList;
      } else if (response.statusCode == 404) {
        // Get.snackbar("No Records Found", "", colorText: Colors.white);
        return recordsList;
      } else {
        Get.snackbar(
          "Failed",
          "Oops!, Something went wrong",
          colorText: Colors.white,
        );
        return recordsList;
      }
    } catch (e) {
      throw Exception(e);
    }
    return recordsList;
  }

  Future<List<StudentByFeeRecord>> getAllStudentsByFeeRecordsList() async {
    List<StudentByFeeRecord> list = [];
    String gymId = Commons.subscriber.id;

    final response = await http.get(
      Uri.parse("${Commons.host}/Test/getAllStudents.php?gymId=$gymId"),
      headers: {"Content-Type": "application/json"},
    );

    Map<String, dynamic> jsonData = json.decode(response.body);

    if (response.statusCode == 200) {
      if (jsonData['message'] == "DATA FETCHED SUCCESSFULLY") {
        Iterable l = json.decode(response.body)["data"];
        list = List<StudentByFeeRecord>.from(
          l.map((model) => StudentByFeeRecord.fromJson(model)),
        );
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
}
