import 'dart:convert';
import 'package:fitness_force_desktop_app/models/AssignedServiceFee.dart';
import 'package:fitness_force_desktop_app/models/ExtraService.dart';
import 'package:fitness_force_desktop_app/models/ExtraServiceStudent.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ExtraServicesController extends GetxController {
  final nameFieldController = TextEditingController().obs;
  final monthlyFeeFieldController = TextEditingController().obs;

  Future<String> addExtraService(
    BuildContext context,
    String name,
    String monthlyFee, // ✅ added
  ) async {
    try {
      String gymId = Commons.subscriber.id;

      final uri = Uri.parse('${Commons.host}/Test/addExtraService.php').replace(
        queryParameters: {
          'gymId': gymId,
          'name': name,
          'monthly_fee': monthlyFee, // ✅ added
        },
      );

      final response = await http.get(
        uri,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );
      Commons.hideProgressDialog();

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['message'] == "Extra Service added successfully") {
          nameFieldController.value.text = "";
          monthlyFeeFieldController.value.text = ""; // ✅ clear field
          showSubmittedDialog(context, name, monthlyFee); // ✅ pass monthlyFee
          return "success";
        } else {
          Commons.showCommonDialog(
            context,
            "Failed",
            jsonData['message'] ?? "Something went wrong",
          );
          return "failed";
        }
      } else {
        Commons.showCommonDialog(context, "Failed", "Server error");
        return "failed";
      }
    } catch (e) {
      Commons.showCommonDialog(context, "Error", e.toString());
      return "failed";
    }
  }

  Future<String> deleteExtraService(BuildContext context, String id) async {
    try {
      String gymId = Commons.subscriber.id;

      final uri = Uri.parse(
        '${Commons.host}/Test/deleteExtraService.php',
      ).replace(queryParameters: {'id': id, 'gymId': gymId});

      final response = await http.get(
        uri,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );
      Commons.hideProgressDialog();

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['message'] == "Extra Service deleted successfully") {
          return "done";
        } else {
          Commons.showCommonDialog(
            context,
            "Failed",
            jsonData['message'] ?? "Something went wrong",
          );
          return "failed";
        }
      } else {
        Commons.showCommonDialog(context, "Failed", "Server error");
        return "failed";
      }
    } catch (e) {
      Commons.showCommonDialog(context, "Error", e.toString());
      return "failed";
    }
  }

  Future<List<ExtraService>> fetchExtraServices() async {
    try {
      String gymId = Commons.subscriber.id;

      final uri = Uri.parse(
        '${Commons.host}/Test/getExtraServices.php',
      ).replace(queryParameters: {'gymId': gymId});

      final response = await http.get(
        uri,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );

      if (response.statusCode != 200) return [];

      final jsonData = json.decode(response.body);

      if (jsonData['status'] == 200) {
        List dataList = jsonData['data'];
        return dataList.map((item) => ExtraService.fromJson(item)).toList();
      } else {
        return [];
      }
    } catch (e) {
      throw Exception("Failed to fetch Extra Services: $e");
    }
  }

  Future<List<AssignedServiceFee>> getExtraServicesFeeByDate(
    String date,
  ) async {
    try {
      String gymId = Commons.subscriber.id;

      final uri = Uri.parse(
        '${Commons.host}/Test/getExtraServicesFeeByDate.php',
      ).replace(queryParameters: {'gymId': gymId, 'date': date});

      final response = await http.get(
        uri,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );

      if (response.statusCode != 200) return [];

      final jsonData = json.decode(response.body);

      if (jsonData['status'] == 200) {
        List dataList = jsonData['data'];
        return dataList
            .map((item) => AssignedServiceFee.fromJson(item))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      throw Exception("Failed to fetch Extra Services: $e");
    }
  }

  Future<List<AssignedServiceFee>> getExtraServicesFeeByMonth(
    String month,
    String year,
  ) async {
    try {
      String gymId = Commons.subscriber.id;

      final uri =
          Uri.parse(
            '${Commons.host}/Test/getExtraServicesFeeByMonth.php',
          ).replace(
            queryParameters: {'gymId': gymId, 'month': month, 'year': year},
          );

      final response = await http.get(
        uri,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );

      if (response.statusCode != 200) return [];

      final jsonData = json.decode(response.body);

      if (jsonData['status'] == 200) {
        List dataList = jsonData['data'];
        return dataList
            .map((item) => AssignedServiceFee.fromJson(item))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      throw Exception("Failed to fetch Extra Services: $e");
    }
  }

  Future<List<AssignedServiceFee>> getMemberExtraServicesFeeRecords(
    String id,
  ) async {
    try {
      String gymId = Commons.subscriber.id;

      final uri = Uri.parse(
        '${Commons.host}/Test/getMemberExtraServicesFeeRecords.php',
      ).replace(queryParameters: {'gymId': gymId, 'studentId': id});

      final response = await http.get(
        uri,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );
      print(response.body);

      if (response.statusCode != 200) return [];

      final jsonData = json.decode(response.body);

      if (jsonData['status'] == 200) {
        List dataList = jsonData['data'];
        return dataList
            .map((item) => AssignedServiceFee.fromJson(item))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      throw Exception("Failed to fetch Extra Services: $e");
    }
  }

  void showSubmittedDialog(
    BuildContext context,
    String name,
    String monthlyFee,
  ) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        child: SizedBox(
          width: 450,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    "lib/assets/icons/main_icon.svg",
                    width: 100,
                    height: 20,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Extra Service Added",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 25),
                  _infoCard("Service Name", name),
                  _infoCard("Monthly Fee", monthlyFee), // ✅ added
                  const SizedBox(height: 20),
                  SizedBox(
                    width: 140,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        "OK",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoCard(String title, String value) {
    return Container(
      width: double.infinity,
      height: 40,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 15, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
