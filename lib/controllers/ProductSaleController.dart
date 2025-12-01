import 'dart:convert';

import 'package:fitness_force_desktop_app/models/SaleRecord.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/models/Expence.dart';
import 'package:fitness_force_desktop_app/views/widgets/MyButton.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:resource_portable/resource.dart';
import 'package:printing/printing.dart';
import 'package:http/http.dart' as http;

class ProductSaleController extends GetxController {
  final nameFieldController = TextEditingController().obs;
  final productSellingAmountFieldController = TextEditingController().obs;
  final purchaseAmountController = TextEditingController().obs;
  final profitFieldController = TextEditingController().obs;
  final quantityFieldController = TextEditingController().obs;
  final totalBillFieldController = TextEditingController().obs;
  final dateFieldController = TextEditingController().obs;
  final adminFieldController = TextEditingController().obs;
  final searchController = TextEditingController().obs;

  Future<String> addProductSale(
    BuildContext context,
    String inventoryId,
    String name,
    String purchaseAmount,
    String sellingAmount,
    String totalAmount,
    String quantity,
    String profit,
    String month,
    String year,
    String date,
    String admin,
  ) async {
    try {
      String gymId = Commons.subscriber.id;

      final uri = Uri.parse('${Commons.host}/Test/addProductSale.php').replace(
        queryParameters: {
          'inventoryId': inventoryId,
          'name': name,
          'purchase_price': purchaseAmount,
          'selling_price': sellingAmount,
          'profit': profit,
          'quantity': quantity,
          'total_bill': totalAmount,
          'month': month,
          'year': year,
          'date': date,
          'admin_name': admin,
          'gymId': gymId,
        },
      );

      final response = await http.get(
        uri,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
      );
      // print(response.body);
      Commons.hideProgressDialog();

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        if (jsonData['message'] == "Sale Successfully Added") {
          showSubmittedDialog(
            context,
            jsonData['saleId'].toString(),
            name,
            sellingAmount,
            totalAmount,
            quantity,
            date,
            admin,
          );

          nameFieldController.value.text = "";
          productSellingAmountFieldController.value.text = "";
          profitFieldController.value.text = "";
          totalBillFieldController.value.text = "";
          quantityFieldController.value.text = "";

          return "done";
        } else {
          Commons.showCommonDialog(context, "Failed", jsonData['message']);
          return "failed";
        }
      } else {
        return "failed";
      }
    } catch (e) {
      Commons.showCommonDialog(context, "Error", e.toString());
      return "failed";
    }
  }

  Future<String> deleteSale(BuildContext context, String id) async {
    try {
      String date = Commons.getCurrentDate();
      String gymId = Commons.subscriber.id;

      final response = await http.get(
        Uri.parse('${Commons.host}/Test/deleteSale.php?id=$id&gymId=$gymId'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
      );
      Commons.hideProgressDialog();

      Map<String, dynamic> jsonData = json.decode(response.body);

      if (response.statusCode == 200) {
        // If the server did return a 200 CREATED response,
        // then parse the JSON.

        if (jsonData['message'] == "SALE DELETED SUCCESSFULLY") {
          return "done";
        } else {
          return "failed";
        }
      } else {
        // If the server did not return a 200 CREATED response,
        // then throw an exception.
        return "failed";
      }

      // Future<Student> createAlbum(String title) async {
      // }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<SaleRecord>> fetchSaleRecords(
    String month,
    String year,
    BuildContext context,
  ) async {
    try {
      String gymId = Commons.subscriber.id;

      final response = await http.get(
        Uri.parse(
          "${Commons.host}/Test/getSalesByMonth.php?month=$month&year=$year&gymId=$gymId",
        ),
        headers: {"Content-Type": "application/json"},
      );

      if (response.statusCode != 200) {
        return [];
      }

      final jsonData = json.decode(response.body);

      if (jsonData["status"] == 200 &&
          jsonData["message"] == "DATA FETCHED SUCCESSFULLY") {
        List dataList = jsonData["data"];

        return dataList.map((item) => SaleRecord.fromJson(item)).toList();
      } else {
        Commons.showCommonDialog(context, "Error", "Something went wrong");
        return [];
      }
    } catch (e) {
      throw Exception("Failed to fetch sale records: $e");
    }
  }

  void showSubmittedDialog(
    BuildContext context,
    String orderId,
    String name,
    String sellingAmount,
    String totalAmount,
    String quantity,
    String date,
    String admin,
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
                    "Product Sale Added",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 20),

                  _infoCard("Order Id", orderId),
                  _infoCard("Product Name", name),
                  _infoCard("Item Price", "Rs $sellingAmount"),
                  _infoCard("Quantity", quantity),
                  _infoCard("Date", date),
                  _infoCard("Admin", admin),
                  _infoCard("Total Price", "Rs $totalAmount"),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 140,
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(MyColors.themeColor),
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
                            printSaleSlip(
                              orderId,
                              name,
                              sellingAmount,
                              totalAmount,
                              quantity,
                              date,
                              admin,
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

  Future<void> printSaleSlip(
    String id,
    String name,
    String sellingAmount,
    String totalAmount,
    String quantity,
    String date,
    String admin,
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
                'Sales Slip',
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
              _detailRow("Order ID", id),
              _detailRow("Product Name", name),
              _detailRow("Product Price", "Rs. $sellingAmount"),
              _detailRow("Quantity", quantity),
              _detailRow("Date", date),
              _detailRow("Admin", admin),

              pw.SizedBox(height: 6),

              _dashedLine(),
              pw.SizedBox(height: 2),
              pw.Padding(
                padding: const pw.EdgeInsets.symmetric(vertical: 4),
                child: pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text("Total", style: const pw.TextStyle(fontSize: 14)),
                    pw.Text(
                      "Rs. $totalAmount",
                      style: pw.TextStyle(
                        fontSize: 14,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              pw.SizedBox(height: 2),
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
                "Reciept Printed by Fitness Force PRO",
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
          pw.Padding(
            padding: pw.EdgeInsets.only(left: 3, right: 3),
            child: pw.Container(
              child: pw.Text(
                value,
                softWrap: true,
                maxLines: 3,
                overflow: pw.TextOverflow.visible,
                style: pw.TextStyle(
                  fontSize: 10,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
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
