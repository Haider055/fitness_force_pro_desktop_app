import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/models/Attendance.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class AttendanceRecordController extends GetxController {
  final idFieldController = TextEditingController().obs;
  final dateController = TextEditingController().obs;

  Future<List<Attendance>> getStudentAttendance(
    String month,
    String year,
  ) async {
    List<Attendance> list = [];
    String gymId = Commons.subscriber.id;
    try {
      final response = await http.get(
        Uri.parse(
          '${Commons.host}/Test/getAttendanceByMonth.php?id=${idFieldController.value.text}&month=$month&year=$year&gymId=$gymId',
        ),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (json.decode(response.body)['message'] ==
            "DATA FETCHED SUCCESSFULLY") {
          Iterable l = json.decode(response.body)["data"];
          list = List<Attendance>.from(
            l.map((model) => Attendance.fromJson(model)),
          );
        }
        return list;
      } else if (response.statusCode == 404) {
        // Get.snackbar("Failed", "No Records Found");
        return list;
      } else {
        Get.snackbar("Failed", "Oops!, Something went wrong");
        return list;
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<Attendance>> getAttendanceByDate(String date) async {
    List<Attendance> list = [];
    String gymId = Commons.subscriber.id;
    try {
      final response = await http.get(
        Uri.parse(
          '${Commons.host}/Test/getAttendanceByDate.php?date=$date&gymId=$gymId',
        ),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['message'] == "DATA FETCHED SUCCESSFULLY") {
          Iterable l = json.decode(response.body)["data"];
          list = List<Attendance>.from(
            l.map((model) => Attendance.fromJson(model)),
          );
        }
        return list;
      } else if (response.statusCode == 404) {
        Get.snackbar("No Records Found", "", backgroundColor: Colors.red,colorText: Colors.white);
        return list;
      } else {
        Get.snackbar("Failed", "Oops!, Something went wrong", backgroundColor: Colors.red,colorText: Colors.white);
        return list;
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}
