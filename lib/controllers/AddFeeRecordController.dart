import 'dart:convert';

import 'package:fitness_force_desktop_app/Others/DBFunctions.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:fitness_force_desktop_app/views/widgets/MyButton.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'package:resource_portable/resource.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class AddFeeRecordController extends GetxController {
  final updateIdFieldController = TextEditingController().obs;
  final updateDateFieldController = TextEditingController().obs;

  final idFieldController = TextEditingController().obs;
  final nameFieldController = TextEditingController().obs;
  final fatherNameFieldController = TextEditingController().obs;
  final feeFieldController = TextEditingController().obs;
  final remainingFieldController = TextEditingController().obs;
  final monhtFieldController = TextEditingController().obs;
  final yearFieldController = TextEditingController().obs;
  final dateFieldController = TextEditingController().obs;
  final takenByFieldController = TextEditingController().obs;
  final searchController = TextEditingController().obs;

  String standardFee = "";
  String admFee = "";
  String premiumFee = "";
  String adminName = "";

  void setValueToFeeForm(Student student) {
    idFieldController.value.text = student.localId!;
    nameFieldController.value.text = student.name!;
    fatherNameFieldController.value.text = student.fatherName!;
    remainingFieldController.value.text = "0";
    if (student.package == "Standard Package") {
      feeFieldController.value.text = standardFee;
    }
    if (student.package! == "Special Training Package") {
      feeFieldController.value.text = premiumFee;
    }
  }

  Future<void> setAdminName() async {
    adminName = Commons.admin.name!;
    takenByFieldController.value.text = adminName;
  }

  Future<void> getsSaveData() async {
    standardFee = Commons.monthlyFee.standardFeeAmount!;
    premiumFee = Commons.monthlyFee.specialTrainingAmount!;
    admFee = Commons.monthlyFee.admissionFeeAmount!;
    dateFieldController.value.text = Commons.getCurrentDate();
    searchController.value.text = "";
  }

  Future<String> addStudentFee(
    BuildContext context,
    String id,
    String name,
    String fName,
    String fee,
    String month,
    String year,
    String date,
    String image,
    String remaining,
    String trainerId,
    String trainerName,
    String trainerFee,
  ) async {
    try {
      print("trainerId: $trainerId");
      String gymId = Commons.subscriber.id;
      final response = await http.get(
        Uri.parse(
          '${Commons.host}/Test/addFee.php?id=$id&name=$name&fathername=$fName&month=$month&year=$year&amount=$fee&date=$date&image=$image&remaining=$remaining&takenBy=${takenByFieldController.value.text}&gymId=$gymId&trainer_id=$trainerId&trainer_name=$trainerName&trainer_fee=$trainerFee',
        ),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );
      Commons.hideProgressDialog();
      print("📦 Response: ${response.body}");

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        print(response.body);
        // If the server did return a 200 CREATED response,
        // then parse the JSON.

        if (jsonData['message'] == "Fee Already Paid") {
          Commons.showCommonDialog(
            context,
            "Fee Already Paid",
            "Fee has been Already Paid",
          );
          return "Fee Already Paid";
        } else if (jsonData['message'] == "Fee Successfully added") {
          showFeeSubmittedDialog(
            context,
            "Monthly",
            jsonData['fee_id'].toString(),
            id,
            name,
            fName,
            fee,
            month,
            year,
            date,
            remaining,
          );
          // Future.delayed(const Duration(milliseconds: 200), () {
          //   idFieldController.value.text = "";
          //   nameFieldController.value.text = "";
          //   fatherNameFieldController.value.text = "";
          //   feeFieldController.value.text = "";
          //   remainingFieldController.value.text = "";
          //   monhtFieldController.value.text = "";
          //   yearFieldController.value.text = "";
          // });

          return "Fee Submitted Successfully";
        } else {
          Commons.showCommonDialog(
            context,
            "Error",
            "Oops!, Something went wrong",
          );
          return "error";
        }
      } else {
        // If the server did not return a 200 CREATED response,
        // then throw an exception.
        Commons.showCommonDialog(
          context,
          "Error",
          "Oops!, Something went wrong",
        );
        return "failed";
      }

      // Future<Student> createAlbum(String title) async {
      // }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<String> addServiceFee(
    BuildContext context,
    String serviceName, // ✅ added missing comma
    String studentId, // ✅ renamed from id to studentId for clarity
    String name,
    String fName,
    String fee,
    String month,
    String year,
    String date,
    String image,
    String remaining,
  ) async {
    try {
      String gymId = Commons.subscriber.id;

      final uri = Uri.parse('${Commons.host}/Test/addExtraServiceFee.php')
          .replace(
            queryParameters: {
              'gymId': gymId,
              'student_id': studentId,
              'name': name,
              'father_name': fName,
              'amount': fee,
              'service_name': serviceName,
              'recieve_date': date,
              'month': month,
              'year': year,
              'image_url': image,
              'remaining': remaining,
              'takenBy': Commons.admin.name ?? '',
            },
          );

      final response = await http.get(
        uri,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );
      Commons.hideProgressDialog();

      print("📦 Response: ${response.body}");

      if (response.body.isEmpty) {
        Commons.showCommonDialog(
          context,
          "Error",
          "Server returned empty response",
        );
        return "failed";
      }

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['message'] == "Already Paid") {
          Commons.showCommonDialog(
            context,
            "Already Paid",
            "$serviceName fee has already been paid for $month $year",
          );
          return "already_paid";
        } else if (jsonData['message'] == "Fee Successfully added") {
          showFeeSubmittedDialog(
            context,
            serviceName,
            jsonData['fee_id'].toString(),
            studentId,
            name,
            fName,
            fee,
            month,
            year,
            date,
            remaining,
          );
          // Future.delayed(const Duration(milliseconds: 200), () {
          //   idFieldController.value.text = "";
          //   nameFieldController.value.text = "";
          //   fatherNameFieldController.value.text = "";
          //   feeFieldController.value.text = "";
          //   remainingFieldController.value.text = "";
          //   monhtFieldController.value.text = "";
          //   yearFieldController.value.text = "";
          // });

          return "Fee Submitted Successfully";
        } else {
          Commons.showCommonDialog(
            context,
            "Error",
            jsonData['message'] ?? "Something went wrong",
          );
          return "error";
        }
      } else {
        Commons.showCommonDialog(context, "Error", "Server error");
        return "failed";
      }
    } catch (e) {
      Commons.hideProgressDialog();
      Commons.showCommonDialog(context, "Error", e.toString());
      return "failed";
    }
  }

  Future<bool> pleseUpdateUpcomingFeeDate(BuildContext context) async {
    try {
      String res = "";
      String gymId = Commons.subscriber.id;
      final response = await http.get(
        Uri.parse(
          '${Commons.host}/Test/updateUpComingFeeDate.php?gymId=$gymId&id=${updateIdFieldController.value.text}&date=${updateDateFieldController.value.text}',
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

        if (jsonData['message'] == "Data Updated successfully") {
          Commons.showCommonDialog(
            context,
            "Updated",
            "Coming Fee Date Updated successfully",
          );
          updateIdFieldController.value.text = "";
          updateDateFieldController.value.text = "";
          return true;
        } else {
          Commons.showCommonDialog(context, "Error", "Something went wrong");
          return false;
        }
      } else if (response.statusCode == 404) {
        Commons.showCommonDialog(
          context,
          "Member not found",
          "Member not found with given ID",
        );
        return false;
      } else {
        Commons.showCommonDialog(context, "Error", "Something went wrong");
        return false;
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  void showFeeSubmittedDialog(
    BuildContext context,
    String service,
    String recordId,
    String id,
    String name,
    String fName,
    String fee,
    String month,
    String year,
    String date,
    String remaining,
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
                  Text(
                    "$service Fee Submitted",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),

                  const SizedBox(height: 20),

                  // Form Fields (Read-Only Style)
                  _infoCard("Fee ID", recordId),
                  _infoCard("Member ID", id),
                  _infoCard("Member Name", name),
                  _infoCard("Father Name", fName),
                  _infoCard("Month", "$month $year"),
                  _infoCard("Amount", fee),
                  _infoCard("Pending Amount", remaining),
                  _infoCard("Date", date),
                  _infoCard("Admin", Commons.admin.name!),

                  const SizedBox(height: 10),

                  // OK Button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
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
                      const SizedBox(width: 20),
                      SizedBox(
                        width: 140,
                        child: ElevatedButton(
                          onPressed: () {
                            printFeeSlip(
                              id,
                              name,
                              fName,
                              fee,
                              month,
                              year,
                              date,
                              remaining,
                              adminName,
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.purple,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            "Print",
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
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

  Future<void> printFeeSlip(
    String id,
    String name,
    String fName,
    String fee,
    String month,
    String year,
    String date,
    String remaining,
    String takenBy,
  ) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: const PdfPageFormat(74 * PdfPageFormat.mm, double.infinity),
        margin: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 9),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              // ---- HEADER ----
              pw.Text(
                Commons.subscriber.gymName,
                maxLines: 2,
                style: pw.TextStyle(
                  fontSize: 14,
                  fontWeight: pw.FontWeight.bold,
                ),
                textAlign: pw.TextAlign.center,
              ),

              pw.SizedBox(height: 4),
              pw.Text(
                'Fee Slip',
                maxLines: 2,
                style: pw.TextStyle(
                  fontSize: 11,
                  fontWeight: pw.FontWeight.bold,
                ),
                textAlign: pw.TextAlign.center,
              ),

              pw.SizedBox(height: 10),

              _dashedLine(),

              pw.SizedBox(height: 10),

              // ---- DETAIL ROWS ----
              _detailRow("Member ID", id),
              _detailRow("Member Name", name),
              _detailRow("Father Name", fName),
              _detailRow("Month", "$month $year"),
              _detailRow("Fee Amount", "Rs. $fee"),
              _detailRow("Pending", remaining),
              _detailRow("Date", date),
              _detailRow("Receive By", adminName),

              pw.SizedBox(height: 10),

              _dashedLine(),

              pw.SizedBox(height: 16),

              // ---- FOOTER ----
              pw.Text(
                "Payment Received",
                style: pw.TextStyle(
                  fontSize: 8,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.Text(
                "Contact: ${Commons.subscriber.ownerPhone ?? "N/A"} ",
                style: pw.TextStyle(
                  fontSize: 10,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),

              pw.SizedBox(height: 5),

              pw.Text(
                "Thank you for your payment!",
                style: const pw.TextStyle(fontSize: 8),
                textAlign: pw.TextAlign.center,
              ),
              pw.Text(
                "Reciept Printed by Fitness Force Pro!",
                style: const pw.TextStyle(fontSize: 8),
                textAlign: pw.TextAlign.center,
              ),

              pw.SizedBox(height: 5),

              pw.SizedBox(height: 20),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }

  // ====== Helper widgets ======

  pw.Widget _detailRow(String title, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 4),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(title, style: const pw.TextStyle(fontSize: 10)),
          pw.Text(
            value,
            style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
          ),
        ],
      ),
    );
  }

  pw.Widget _dashedLine() {
    return pw.Container(
      width: double.infinity,
      child: pw.Text(
        '----------------------------------------------',
        textAlign: pw.TextAlign.center,
        style: const pw.TextStyle(fontSize: 12),
      ),
    );
  }
}
