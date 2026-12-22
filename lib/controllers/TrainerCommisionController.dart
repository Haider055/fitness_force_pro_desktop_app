import 'dart:convert';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/models/StudentFee.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class TrainerCommisionController extends GetxController {
  final dateController = TextEditingController().obs;
  final monthController = TextEditingController().obs;
  final yearController = TextEditingController().obs;

  Future<List<Student>> getTrainerTotalCommision(
    BuildContext context,
    String trainerId,
  ) async {
    try {
      String gymId = Commons.subscriber.id;
      RxList<Student> commissionList = <Student>[].obs;

      final response = await http.get(
        Uri.parse(
          '${Commons.host}/Test/trainerTotalCommision.php?gymId=$gymId&trainerId=$trainerId',
        ),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );

      if (response.body.isEmpty) {
        Commons.showCommonDialog(
          context,
          "Error",
          "Server returned empty response",
        );
        return [];
      }

      final jsonData = json.decode(response.body);

      if (response.statusCode == 200 && jsonData['status'] == 200) {
        Iterable dataList = jsonData['data'];
        commissionList.value = List<Student>.from(
          dataList.map((model) => Student.fromJson(model)),
        );

        return commissionList;
      } else if (jsonData['status'] == 404) {
        commissionList.value = [];
        return [];
      } else {
        Commons.showCommonDialog(
          context,
          "Error",
          jsonData['message'] ?? "Something went wrong",
        );
        return [];
      }
    } catch (e) {
      Commons.showCommonDialog(context, "Error", e.toString());
      return [];
    }
  }

  Future<List<StudentFee>> getTrainerCollectedCommision(
    BuildContext context,
    String trainerId, // ✅ changed from trainerName
    String month,
    String year,
  ) async {
    try {
      String gymId = Commons.subscriber.id;
      RxList<StudentFee> commissionList = <StudentFee>[].obs;

      final response = await http.get(
        Uri.parse(
          '${Commons.host}/Test/trainerCollectedCommision.php?gymId=$gymId&trainerId=$trainerId&month=$month&year=$year',
        ),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );
      Commons.hideProgressDialog();

      if (response.body.isEmpty) {
        Commons.showCommonDialog(
          context,
          "Error",
          "Server returned empty response",
        );
        return [];
      }

      final jsonData = json.decode(response.body);

      if (response.statusCode == 200 && jsonData['status'] == 200) {
        Iterable dataList = jsonData['data'];
        commissionList.value = List<StudentFee>.from(
          dataList.map((model) => StudentFee.fromJson(model)),
        );

        return commissionList;
      } else if (jsonData['status'] == 404) {
        commissionList.value = [];
        return [];
      } else {
        Commons.showCommonDialog(
          context,
          "Error",
          jsonData['message'] ?? "Something went wrong",
        );
        return [];
      }
    } catch (e) {
      Commons.showCommonDialog(context, "Error", e.toString());
      return [];
    }
  }
}
