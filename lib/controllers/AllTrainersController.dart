import 'dart:convert';

import 'package:fitness_force_desktop_app/models/Trainer.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/models/Admin.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class AllTrainersController extends GetxController {
  Future<List<Trainer>> fetchTrainers() async {
    List<Trainer> list = [];
    String gymId = Commons.subscriber.id;
    try {
      final response = await http.get(
        Uri.parse("${Commons.host}/Test/getAllTrainers.php?gymId=$gymId"),
        headers: {"Content-Type": "application/json"},
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData["message"] == "DATA FETCHED SUCCESSFULLY") {
          Iterable l = jsonData["data"];
          if (l.isEmpty) {
            return list;
          }
          list = List<Trainer>.from(l.map((model) => Trainer.fromJson(model)));
          return list;
        }
      } else {
        return list;
      }
      return list;
    } catch (e) {
      throw Exception("Failed to load trainers");
    }
  }

  Future<String> deleteTrainerPlease(String id) async {
    try {
      String gymId = Commons.subscriber.id;
      final data = await http.get(
        Uri.parse("${Commons.host}/Test/deleteTrainer.php?id=$id&gymId=$gymId"),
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
