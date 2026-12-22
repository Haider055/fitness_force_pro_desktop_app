import 'dart:convert';

import 'package:fitness_force_desktop_app/Others/DBFunctions.dart';
import 'package:fitness_force_desktop_app/models/AssignedServiceFee.dart';
import 'package:fitness_force_desktop_app/models/ExtraService.dart';
import 'package:fitness_force_desktop_app/models/ExtraServiceStudent.dart';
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

class AssignServiceController extends GetxController {
  String adminName = "";
  final searchController = TextEditingController().obs;
  final serviceFieldController = TextEditingController().obs;

  Future<String> assignExtraServiceToStudent(
    BuildContext context,
    Student student,
    ExtraService service,
  ) async {
    try {
      String gymId = Commons.subscriber.id;

      String lastFeeDate = Commons.getCurrentDate();
      DateTime now = DateTime.now();
      DateTime comingDate = DateTime(now.year, now.month + 1, now.day);
      String comingFeeDate =
          "${comingDate.day} ${_monthName(comingDate.month)}, ${comingDate.year}";
      String month = _monthName(now.month);
      String year = now.year.toString();

      final response = await http.get(
        Uri.parse(
          '${Commons.host}/Test/assignExtraServiceToStudent.php?gymId=$gymId&student_id=${student.localId}&name=${student.name}&father_name=${student.fatherName}&month=$month&year=$year&service_name=${service.name}&fee=${service.monthlyFee}&last_fee_date=$lastFeeDate&coming_fee_date=$comingFeeDate&image_url=${student.imageUrl}&takenBy=${Commons.admin.name}',
        ),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );

      Commons.hideProgressDialog();
      print(response.body.toString());

      final jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['message'] == 'Service assigned successfully') {
          showFeeSubmittedDialog(
            context,
            service.name!,
            jsonData['fee_id'].toString(),
            student.localId!,
            student.name!,
            student.fatherName!,
            service.monthlyFee!,
            month,
            year,
            lastFeeDate,
          );

          return "success";
        } else if (jsonData['message'] == 'Service Already Assigned') {
          Commons.showCommonDialog(
            context,
            "Already Assigned",
            "${service.name} is already assigned to this student",
          );
          return "already_assigned";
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
      Commons.hideProgressDialog();
      print(e.toString());
      Commons.showCommonDialog(context, "Error", e.toString());
      return "failed";
    }
  }

  Future<List<ExtraServiceStudent>> fetchAssignedExtraServices() async {
    try {
      String gymId = Commons.subscriber.id;

      final response = await http.get(
        Uri.parse(
          '${Commons.host}/Test/getAssignedExtraServices.php?gymId=$gymId',
        ),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );

      if (response.statusCode != 200) return [];

      final jsonData = json.decode(response.body);

      if (jsonData['status'] == 200) {
        List dataList = jsonData['data'];
        return dataList
            .map((item) => ExtraServiceStudent.fromJson(item))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      throw Exception("Failed to fetch assigned services: $e");
    }
  }
  Future<List<ExtraServiceStudent>> fetchAssignedExtraServicesOfMember(String id) async {
    try {
      String gymId = Commons.subscriber.id;

      final response = await http.get(
        Uri.parse(
          '${Commons.host}/Test/getAssignedExtraServicesOfMember.php?gymId=$gymId&id=$id',
        ),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );

      if (response.statusCode != 200) return [];

      final jsonData = json.decode(response.body);

      if (jsonData['status'] == 200) {
        List dataList = jsonData['data'];
        return dataList
            .map((item) => ExtraServiceStudent.fromJson(item))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      throw Exception("Failed to fetch assigned services: $e");
    }
  }

  Future<String> deleteService(BuildContext context, String id) async {
    try {
      print(id);
      String gymId = Commons.subscriber.id;

      final uri = Uri.parse(
        '${Commons.host}/Test/deleteMembersServiceRecord.php',
      ).replace(queryParameters: {'id': id, 'gymId': gymId});

      final response = await http.get(
        uri,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );
      Commons.hideProgressDialog();

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['message'] == "deleted successfully") {
          Commons.showCommonDialog(
            Get.context!,
            "Member Removed",
            "Member has removed from service",
          );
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
                  _infoCard("Service", service),
                  _infoCard("Fee ID", recordId),
                  _infoCard("Member ID", id),
                  _infoCard("Member Name", name),
                  _infoCard("Father Name", fName),
                  _infoCard("Month", "$month $year"),
                  _infoCard("Amount", fee),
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
                              service,
                              id,
                              name,
                              fName,
                              fee,
                              month,
                              year,
                              date,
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

  String _monthName(int month) {
    const months = [
      '',
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return months[month];
  }

  Future<void> printFeeSlip(
    String service,
    String id,
    String name,
    String fName,
    String fee,
    String month,
    String year,
    String date,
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
                '$service Fee Slip',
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
