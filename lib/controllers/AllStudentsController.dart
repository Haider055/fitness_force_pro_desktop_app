import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AllStudentsController extends GetxController {
  final idFieldController = TextEditingController().obs;
  final nameFieldController = TextEditingController().obs;
  final fatherNameFieldController = TextEditingController().obs;
  final phoneFieldController = TextEditingController().obs;
  final ageFieldController = TextEditingController().obs;
  final cnicFieldController = TextEditingController().obs;
  final weightFieldController = TextEditingController().obs;
  final packageFieldController = TextEditingController().obs;
  final feeFieldController = TextEditingController().obs;
  final firstTimeFeeFieldController = TextEditingController().obs;

  Future<List<Student>> getAllStudentsList() async {
    List<Student> list = [];
    String gymId = Commons.subscriber.id;

    final response = await http.get(
      Uri.parse("${Commons.host}/Test/getAllStudents.php?gymId=$gymId"),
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
  }

  Future<bool> deleteStudentPlease(String id, String image) async {
    try {
      String gymId = Commons.subscriber.id;
      final data = await http.get(
        Uri.parse(
          '${Commons.host}/Test/deleteStudent.php?id=$id&image=$image&gymId=$gymId',
        ),
        headers: {"Content-Type": "application/json"},
      );
      if (data.statusCode == 200) {
        Get.snackbar(
          "Member Deleted Successfully",
          "All data, fee and attendance records are deleted!",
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

  Future<String> editStudentData(Student student, File imageFile) async {
    try {
      print("object");
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('${Commons.host}/Test/editStudent.php'),
      );

      // Add text fields
      request.fields.addAll({
        'id': student.id!,
        'name': student.name!,
        'fathername': student.fatherName!,
        'phone': student.phone!,
        'cnic': student.cnic!,
        'weight': student.weight!,
        'age': student.age!,
        'package': student.package!,
        'fee': student.fee!,
        'feeFirstTime': student.admissionFee!,
      });

      request.files.add(
        await http.MultipartFile.fromPath('image', imageFile.path),
      );

      final response = await request.send();

      if (response.statusCode == 200) {
        Get.snackbar(
          "Member Updated Successfully",
          "",
          colorText: Colors.white,
          backgroundColor: Colors.green,
        );

        return "Member Updated Successfully";
      } else {
        Get.snackbar(
          "Failed",
          "Oops!, Something went wrong",
          colorText: Colors.white,
          backgroundColor: Colors.red,
        );
        return "failed";
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}
