import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/models/StudentFee.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class MonthlyCollectedFeeController extends GetxController {
  final dateController = TextEditingController().obs;

  Future<List<StudentFee>> getMonthlyCollectedFee(
    String month,
    String year,
  ) async {
    List<StudentFee> list = [];
    String gymId = Commons.subscriber.id;
    try {
      final response = await http.get(
        Uri.parse(
          "${Commons.host}/Test/getMonthlyCollectedFeeRecords.php?month=$month&year=$year&gymId=$gymId",
        ),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      if (response.statusCode == 200) {
        // If the server did return a 200 CREATED response,
        // then parse the JSON.
        Iterable l = json.decode(response.body)["data"];
        list = List<StudentFee>.from(
          l.map((model) => StudentFee.fromJson(model)),
        );
        return list;
      } else {
        return list;
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}
