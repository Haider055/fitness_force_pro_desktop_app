import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/models/Pending.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:fitness_force_desktop_app/models/StudentFee.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class CheckFeeRecordsController extends GetxController {
  final searchController = TextEditingController().obs;

  Future<List<StudentFee>> fetchFeeRecords(String id, String name) async {
    try {
      String gymId = Commons.subscriber.id;
      List<StudentFee> list = [];
      final response = await http.get(
        Uri.parse(
          "${Commons.host}/Test/getStudentFeeRecords.php?id=$id&gymId=$gymId",
        ),
        headers: {"Content-Type": "application/json"},
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['message'] == "DATA FETCHED SUCCESSFULLY") {
          Iterable l = json.decode(response.body)["data"];
          list = List<StudentFee>.from(
            l.map((model) => StudentFee.fromJson(model)),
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
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<Pending>> fetchPendingDuesFeeRecords() async {
    try {
      List<Pending> list = [];
      String gymId = Commons.subscriber.id;
      final response = await http.get(
        Uri.parse(
          "${Commons.host}/Test/getPendingDuesFeeRecords.php?gymId=$gymId",
        ),
        headers: {"Content-Type": "application/json"},
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['message'] == "DATA FETCHED SUCCESSFULLY") {
          Iterable l = json.decode(response.body)["data"];
          list = List<Pending>.from(l.map((model) => Pending.fromJson(model)));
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
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<Pending>> getClearPendingDuesRecords() async {
    try {
      List<Pending> list = [];
      String gymId = Commons.subscriber.id;
      final response = await http.get(
        Uri.parse(
          "${Commons.host}/Test/getClearPendingDuesRecords.php?gymId=$gymId",
        ),
        headers: {"Content-Type": "application/json"},
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['message'] == "DATA FETCHED SUCCESSFULLY") {
          Iterable l = json.decode(response.body)["data"];
          list = List<Pending>.from(l.map((model) => Pending.fromJson(model)));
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
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<bool> clearPendingDueRecord(
    String id,
    String studentId,
    String regarding,
    String amount,
    String studentname,
    String adminName,
  ) async {
    try {
      String gymId = Commons.subscriber.id;
      final response = await http.get(
        Uri.parse(
          "${Commons.host}/Test/updatePendingFee.php?id=$id&studentId=$studentId&amount=$amount&name=$studentname&admin=$adminName&regarding=$regarding&gymId=$gymId",
        ),
        headers: {"Content-Type": "application/json"},
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['message'] == "Data Updated Successfully") {
          Get.snackbar(
            "Amount has been Cleared.",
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
      } else if (response.statusCode == 404) {
        Get.snackbar(
          "Error",
          "Something went wrong!",
          colorText: Colors.white,
          backgroundColor: Colors.red,
        );
        return false;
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
      throw Exception(e);
    }
  }

  Future<bool> deleteAllPendingDueRecord() async {
    try {
      String gymId = Commons.subscriber.id;
      String admin = Commons.admin.name!;
      final response = await http.get(
        Uri.parse(
          "${Commons.host}/Test/deleteAllPendingRecord.php?gymId=$gymId&admin=$admin",
        ),
        headers: {"Content-Type": "application/json"},
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['message'] == "All pending records deleted successfully") {
          Get.snackbar(
            "All Records has been deleted.",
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
      } else if (response.statusCode == 404) {
        Get.snackbar(
          "Error",
          "Something went wrong!",
          colorText: Colors.white,
          backgroundColor: Colors.red,
        );
        return false;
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
      throw Exception(e);
    }
  }

  Future<bool> deletePendingDueRecord(
    String id,
    String studentId,
    String regarding,
    String amount,
    String studentname,
    String adminName,
  ) async {
    try {
      String gymId = Commons.subscriber.id;
      final response = await http.get(
        Uri.parse(
          "${Commons.host}/Test/deletePendingFee.php?id=$id&studentId=$studentId&amount=$amount&name=$studentname&admin=$adminName&regarding=$regarding&gymId=$gymId",
        ),
        headers: {"Content-Type": "application/json"},
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['message'] == "Data Updated Successfully") {
          Get.snackbar(
            "Records has been deleted.",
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
      } else if (response.statusCode == 404) {
        Get.snackbar(
          "Error",
          "Something went wrong!",
          colorText: Colors.white,
          backgroundColor: Colors.red,
        );
        return false;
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
      throw Exception(e);
    }
  }

  Future<List<Student>> getTodayFeePayingStudents(String date) async {
    try {
      List<Student> list = [];
      String gymId = Commons.subscriber.id;
      final response = await http.get(
        Uri.parse(
          "${Commons.host}/Test/getTodayFeePayingStudents.php?date=$date&gymId=$gymId",
        ),
        headers: {"Content-Type": "application/json"},
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['message'] == "DATA FETCHED SUCCESSFULLY") {
          Iterable l = json.decode(response.body)["data"];
          list = List<Student>.from(l.map((model) => Student.fromJson(model)));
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
    } catch (e) {
      throw Exception(e);
    }
  }
}
