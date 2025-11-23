import 'dart:convert';

import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/models/DashBoardData.dart';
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
        if (jsonData != null) {
          dashboardData = DashboardData.fromJson(jsonData);
          return dashboardData;
        } else {
          return dashboardData;
        }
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
}
