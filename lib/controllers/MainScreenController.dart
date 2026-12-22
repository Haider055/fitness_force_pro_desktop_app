import 'dart:convert';

import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/models/DashBoardData.dart';
import 'package:fitness_force_desktop_app/models/Notify.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class MainScreenController extends GetxController {
  Future<DashboardData?> runDashBoardApi() async {
    String date = Commons.getCurrentDate();
    String id = Commons.subscriber.id;
    DashboardData? dashboardData;
    try {
      final response = await http.get(
        Uri.parse('${Commons.host}/Test/dashboardApi.php?date=$date&gymId=$id'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        // If the server did return a 200 CREATED response,
        // then parse the JSON.
        dashboardData = DashboardData.fromJson(jsonData);
        return dashboardData;
      } else {
        return dashboardData;
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<String> getNotificationsCount() async {
    try {
      String gymId = Commons.subscriber.id;
      final response = await http.get(
        Uri.parse(
          '${Commons.host}/Test/getNotificationsCount.php?gymId=$gymId',
        ),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );

      print(response.body);
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);

        // Safely extract "count" if present
        if (jsonData.containsKey("count") && jsonData["count"] != null) {
          return jsonData["count"]
              .toString(); // Just in case it's not already a String
        } else {
          return "0";
        }
      }

      // Default fallback: return empty string
      return "0";
    } catch (e) {
      print("Error in getNotificationsCount: $e");
      return "0";
    }
  }

  Future<Notify?> getLastNotification() async {
    try {
      String gymId = Commons.subscriber.id;
      Notify notify = Notify();
      final response = await http.get(
        Uri.parse('${Commons.host}/Test/getLastNotification.php?gymId=$gymId'),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );

      print(response.body);
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);

        // Safely extract "count" if present
        if (jsonData.containsKey("data") && jsonData["data"] != null) {
          notify = Notify.fromJson(jsonData["data"]);
          return notify;
        } else {
          return null; // Return a default Notify instance
        }
      }
      return notify; // Return a default Notify instance if status code is not 200
    } catch (e) {
      print("Error in getLastNotification: $e");
    }
    return null; // Return a default Notify instance
  }

  Future<Student?> getStudentById(String studentId) async {
    try {
      String gymId = Commons.subscriber.id;
      Student student = Student();
      final response = await http.get(
        Uri.parse(
          '${Commons.host}/Test/getStudentById.php?gymId=$gymId&studentId=$studentId',
        ),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );

      print(response.body);
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);

        if (jsonData.containsKey("data") && jsonData["data"] != null) {
          Iterable l = jsonData["data"];
          student = List<Student>.from(
            l.map((model) => Student.fromJson(model)),
          )[0];
          return student;
        } else {
          return null; // Return a default Student instance
        }
      }
      return null;
    } catch (e) {
      print("Error in getStudentById: $e");
    }
    return null;
  }
}
