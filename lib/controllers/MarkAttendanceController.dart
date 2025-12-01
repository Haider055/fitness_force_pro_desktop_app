import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:fitness_force_desktop_app/views/screens/AddFeeRecord.dart';
import 'package:fitness_force_desktop_app/views/screens/UpdateComingFeeDate.dart';
import 'package:fitness_force_desktop_app/views/widgets/MyButton.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;

class MarkAttendanceController extends GetxController {
  final idFieldController = TextEditingController().obs;

  Future<String> markStudentAttendance(BuildContext context, String id) async {
    try {
      DateTime now = DateTime.now();
      String month = DateFormat.MMMM().format(now);
      String year = now.year.toString();
      String date = Commons.getCurrentDate();
      String time = Commons.getCurrentTime();
      String timeHuman = Commons.getCurrentTimeHumanRead();
      String upcomingFeeDate = await pleseGetUpcomingFeeDate(id, context);
      print("-----");
      print(upcomingFeeDate);

      if (upcomingFeeDate == "") {
        Commons.hideProgressDialog();
        return "";
      }
      String gymId = Commons.subscriber.id;

      final response = await http.get(
        Uri.parse(
          '${Commons.host}/Test/markStudentAttendance.php?id=$id&month=$month&year=$year&date=$date&time=$time&comingFeeDate=$upcomingFeeDate&gymId=$gymId',
        ),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );
      Commons.hideProgressDialog();

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        // If the server did return a 200 CREATED response,
        // then parse the JSON.

        if (jsonData['message'] == "Your Fee is not PAID") {
          idFieldController.value.text = "";
          showLateFeeDialog(context);
        } else if (jsonData['message'] == "Attendance Already Marked") {
          showAlreadyFeeDialog(context);
          return "Attendance is Already Marked";
        } else if (jsonData['message'] == "Attendance Marked Successfully") {
          idFieldController.value.text = "";
          showMarkAttendanceDialog(context, id, month, year, date);
          return "Attendance Marked Successfully";
        } else {
          Commons.showCommonDialog(
            context,
            "Error",
            jsonData['message'].toString(),
          );
          return "Something went wrong";
        }
      } else if (response.statusCode == 404) {
        Commons.showCommonDialog(
          context,
          "Member not found",
          "Member not found with this ID",
        );
        return "Member not found";
      } else {
        Commons.showCommonDialog(context, "Error", "Something went wrong");
        return "Something went wrong";
      }
    } catch (e) {
      throw Exception(e);
    }
    return "failed";
  }

  Future<String> pleseGetUpcomingFeeDate(
    String id,
    BuildContext context,
  ) async {
    try {
      String res = "";
      String gymId = Commons.subscriber.id;
      final response = await http.get(
        Uri.parse(
          'https://grey-spoonbill-449720.hostingersite.com/Test/getUpComingFeeDate.php?id=$id&gymId=$gymId',
        ),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        // If the server did return a 200 CREATED response,
        // then parse the JSON.

        if (jsonData['message'] == "Data fetched successfully") {
          Map<String, dynamic> jsonFee = jsonData['data'];
          res = jsonFee['coming_fee_date'];
          return res;
        } else {
          Commons.hideProgressDialog();
          return res;
        }
      } else if (response.statusCode == 404) {
        Commons.hideProgressDialog();
        Commons.showCommonDialog(
          context,
          "Member not found",
          "Member not found with this ID",
        );
        return res;
      } else {
        Commons.hideProgressDialog();
        Commons.showCommonDialog(context, "Error", "Something went wrong");
        return res;
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  static getCurrentDate() {
    String date = "";
    try {
      DateTime dateToday = DateTime.now();
      date = dateToday.toString().substring(0, 10);
      DateTime parsedDate = DateFormat("yyyy-MM-dd").parse(date);
      date = DateFormat("dd-MM-yyyy").format(parsedDate);
      date ??= "";
    } catch (e) {
      e.toString();
    }
    return date;
  }

  void showMarkAttendanceDialog(
    BuildContext context,
    String id,
    String month,
    String year,
    String date,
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
                    "Attendance Marked",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),

                  const SizedBox(height: 20),

                  // Form Fields (Read-Only Style)
                  _infoCard("ID", id),
                  _infoCard("Month", month),
                  _infoCard("Year", year),
                  _infoCard("Date", date),

                  const SizedBox(height: 10),

                  // OK Button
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

  void showLateFeeDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          backgroundColor: Colors.white,
          child: SizedBox(
            width: 400,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Fee is Not Paid",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "Atendance cannot be marked becaue fee is not paid on time.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Cancel Button
                      SizedBox(
                        width: 110,
                        height: 40,
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context, false),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFFE0E0E0)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            backgroundColor: const Color(MyColors.themeColor),
                          ),
                          child: const Text(
                            "Ok",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void showAlreadyFeeDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          backgroundColor: Colors.white,
          child: SizedBox(
            width: 400,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Attendance Already Marked",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "The attendance has already been marked.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15, color: Colors.black87),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Cancel Button
                      SizedBox(
                        width: 110,
                        height: 40,
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context, false),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFFE0E0E0)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            backgroundColor: const Color(MyColors.themeColor),
                          ),
                          child: const Text(
                            "Ok",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
