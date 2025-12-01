import 'dart:ffi';

import 'package:fitness_force_desktop_app/controllers/ProductSaleController.dart';
import 'package:fitness_force_desktop_app/models/SaleRecord.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW600.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW700.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/controllers/CheckFeeRecordsController.dart';
import 'package:fitness_force_desktop_app/controllers/ExpensesController.dart';
import 'package:fitness_force_desktop_app/controllers/MonthlyCollectedFeeController.dart';
import 'package:fitness_force_desktop_app/controllers/ShowPendingFeeController.dart';
import 'package:fitness_force_desktop_app/models/Expence.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:fitness_force_desktop_app/models/StudentByFeeRecord.dart';
import 'package:fitness_force_desktop_app/models/StudentFee.dart';
import 'package:fitness_force_desktop_app/views/screens/AllStudents.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:outline_pie_chart/outline_pie_chart.dart';
import 'package:pdf/pdf.dart';
import 'dart:convert';
import 'package:pie_chart_3d/pie_chart_3d.dart';
import 'package:photo_viewer/photo_viewer.dart';
import 'package:intl/intl.dart';
import 'dart:typed_data';
import 'package:esc_pos_dart/esc_pos_dart.dart';
import 'package:resource_portable/resource.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class ProfitLossScreen extends StatefulWidget {
  const ProfitLossScreen({super.key});

  @override
  State<ProfitLossScreen> createState() => _ProfitLossScreenState();
}

class _ProfitLossScreenState extends State<ProfitLossScreen> {
  final ExpensesController controller = Get.put(ExpensesController());
  final MonthlyCollectedFeeController feeController = Get.put(
    MonthlyCollectedFeeController(),
  );
  final ProductSaleController salesController = Get.put(
    ProductSaleController(),
  );
  Future<List<StudentByFeeRecord>> filteredStudents = Future(() => []);
  Future<List<StudentByFeeRecord>> studentsFuture = Future(() => []);
  TextEditingController searchController = TextEditingController();
  // List<StudentByFeeRecord> filteredStudents = [];
  List<Expence> expenceRecords = [];
  List<StudentFee> feeRecords = [];
  List<SaleRecord> saleRecords = [];
  bool isLoading = false;
  bool isLoadingData = false;
  bool isFirstTime = true;
  String totalExpences = "0";
  String totalCollectedFee = "0";
  String totalCollectedIncome = "0";
  String profit = "0";
  String sales = "0";
  String salesProfit = "0";
  double expencePercentage = 0.0;
  double feePercentage = 0.0;
  double profitPercentage = 0.0;
  double salesPercentage = 0.0;
  String reportText = "";

  String monthDropdownvalue = 'Month';
  var monthDropDitems = [
    'January',
    'Febuary',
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

  String yearDropDownvalue = 'Year';
  var yearDropDitems = [
    '2025',
    '2026',
    '2027',
    '2028',
    '2029',
    '2030',
    '2031',
    '2032',
    '2033',
    '2034',
    '2035',
    '2036',
    '2037',
    '2038',
    '2039',
    '2040',
    '2041',
    '2042',
    '2043',
    '2044',
    '2045',
    '2046',
    '2047',
    '2048',
    '2049',
    '2050',
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(10),
          ),
          color: const Color(MyColors.white),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              isLoading
                  ? const SizedBox()
                  : Column(
                      children: [
                        const SizedBox(height: 12.0),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Column(
                              children: [
                                const HeadingTextW500(
                                  text: "Select Month",
                                  centerAlign: false,
                                  size: 13,
                                  color: MyColors.black,
                                ),
                                const SizedBox(height: 5),
                                GestureDetector(
                                  onTap: () {
                                    showMonthBottomSheet();
                                  },
                                  child: Container(
                                    width: 200,
                                    decoration: BoxDecoration(
                                      color: const Color(
                                        MyColors.calenderGrayColor,
                                      ),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    height: 36,
                                    child: Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          SvgPicture.asset(
                                            "lib/assets/icons/overview_icon.svg",
                                            width: 22,
                                            height: 22,
                                          ),
                                          HeadingTextW500(
                                            text: monthDropdownvalue,
                                            centerAlign: false,
                                            size: 14,
                                            color: MyColors.white,
                                          ),
                                          const Icon(
                                            Icons.arrow_drop_down,
                                            color: Colors.white,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(width: 20.0),
                            Column(
                              children: [
                                const HeadingTextW500(
                                  text: "Select Year",
                                  centerAlign: false,
                                  size: 13,
                                  color: MyColors.black,
                                ),
                                const SizedBox(height: 5),
                                GestureDetector(
                                  onTap: () {
                                    showYearBottomSheet();
                                  },
                                  child: Container(
                                    width: 140,
                                    decoration: BoxDecoration(
                                      color: const Color(
                                        MyColors.calenderGrayColor,
                                      ),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    height: 36,
                                    child: Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          SvgPicture.asset(
                                            "lib/assets/icons/overview_icon.svg",
                                            width: 22,
                                            height: 22,
                                          ),
                                          HeadingTextW500(
                                            text: yearDropDownvalue,
                                            centerAlign: false,
                                            size: 14,
                                            color: MyColors.white,
                                          ),
                                          const Icon(
                                            Icons.arrow_drop_down,
                                            color: Colors.white,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 20.0),
                            Column(
                              children: [
                                const HeadingTextW500(
                                  text: "",
                                  centerAlign: false,
                                  size: 16,
                                  color: MyColors.white,
                                ),
                                ElevatedButton(
                                  onPressed: () async {
                                    if (monthDropdownvalue == "Month" ||
                                        yearDropDownvalue == "Year") {
                                      Get.snackbar(
                                        "Please select month and year",
                                        "",
                                        colorText: Colors.white,
                                        backgroundColor: Colors.red,
                                      );
                                      return;
                                    }
                                    if (mounted) {
                                      setState(() {
                                        totalExpences = "0";
                                        totalCollectedFee = "0";
                                        totalCollectedIncome = "0";
                                        isFirstTime = false;
                                        isLoadingData = true;
                                      });
                                    }
                                    reportText =
                                        "Report: $monthDropdownvalue $yearDropDownvalue";
                                    expenceRecords = await controller
                                        .fetchExpenceRecords(
                                          monthDropdownvalue,
                                          yearDropDownvalue,
                                        );
                                    feeRecords = await feeController
                                        .getMonthlyCollectedFee(
                                          monthDropdownvalue,
                                          yearDropDownvalue,
                                        );
                                    saleRecords = await salesController
                                        .fetchSaleRecords(
                                          monthDropdownvalue,
                                          yearDropDownvalue,
                                          context,
                                        );
                                    int totalExpenceInt = 0;
                                    for (
                                      var i = 0;
                                      i < expenceRecords.length;
                                      i++
                                    ) {
                                      if (expenceRecords.elementAt(i).amount !=
                                          null) {
                                        totalExpenceInt =
                                            int.parse(
                                              expenceRecords
                                                  .elementAt(i)
                                                  .amount!,
                                            ) +
                                            totalExpenceInt;
                                      }
                                    }
                                    int totalSalesInt = 0;
                                    int totalSalesProfitInt = 0;
                                    for (
                                      var i = 0;
                                      i < saleRecords.length;
                                      i++
                                    ) {
                                      totalSalesInt =
                                          int.parse(
                                            saleRecords
                                                .elementAt(i)
                                                .sellingPrice!,
                                          ) +
                                          totalSalesInt;
                                      totalSalesProfitInt =
                                          int.parse(
                                            saleRecords.elementAt(i).profit!,
                                          ) +
                                          totalSalesProfitInt;
                                    }
                                    int totalCollectedFeeInt = 0;
                                    for (
                                      var i = 0;
                                      i < feeRecords.length;
                                      i++
                                    ) {
                                      if (feeRecords.elementAt(i).amount !=
                                          null) {
                                        totalCollectedFeeInt =
                                            int.parse(
                                              feeRecords.elementAt(i).amount!,
                                            ) +
                                            totalCollectedFeeInt;
                                      }
                                    }
                                    // add the fee and sales

                                    int profitInt = 0;
                                    profitInt =
                                        totalCollectedFeeInt +
                                        totalSalesProfitInt -
                                        totalExpenceInt;
                                    totalCollectedFee = totalCollectedFeeInt
                                        .toString();
                                    totalCollectedFeeInt =
                                        totalCollectedFeeInt + totalSalesInt;
                                    profit = NumberFormat('#,##0').format(
                                      int.tryParse(
                                            profitInt.toString() ?? '0',
                                          ) ??
                                          "0",
                                    );
                                    totalCollectedIncome = NumberFormat('#,##0')
                                        .format(
                                          int.tryParse(
                                                totalCollectedFeeInt
                                                        .toString() ??
                                                    '0',
                                              ) ??
                                              "0",
                                        );
                                    totalExpences = NumberFormat('#,##0')
                                        .format(
                                          int.tryParse(
                                                totalExpenceInt.toString() ??
                                                    '0',
                                              ) ??
                                              "0",
                                        );
                                    sales = NumberFormat('#,##0').format(
                                      int.tryParse(
                                            totalSalesInt.toString() ?? '0',
                                          ) ??
                                          "0",
                                    );
                                    salesProfit = NumberFormat('#,##0').format(
                                      int.tryParse(
                                            totalSalesProfitInt.toString() ??
                                                '0',
                                          ) ??
                                          "0",
                                    );

                                    feePercentage = 100.0;
                                    feePercentage = feePercentage
                                        .round()
                                        .toDouble();
                                    profitPercentage =
                                        (profitInt / (totalCollectedFeeInt)) *
                                        100;
                                    profitPercentage = profitPercentage
                                        .round()
                                        .toDouble();
                                    salesPercentage =
                                        (totalSalesInt /
                                            (totalCollectedFeeInt)) *
                                        100;
                                    salesPercentage = salesPercentage
                                        .round()
                                        .toDouble();
                                    expencePercentage =
                                        (totalExpenceInt /
                                            (totalCollectedFeeInt)) *
                                        100;
                                    expencePercentage = expencePercentage
                                        .round()
                                        .toDouble();

                                    if (mounted) {
                                      setState(() {
                                        isLoadingData = false;
                                      });
                                    }
                                  },
                                  style: ButtonStyle(
                                    elevation: const WidgetStatePropertyAll(0),
                                    shape: WidgetStatePropertyAll(
                                      RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                    ),
                                    backgroundColor:
                                        WidgetStateProperty.all<Color>(
                                          const Color(MyColors.themeColor),
                                        ),
                                  ),
                                  child: const Text(
                                    "Show",
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 4.0),
                        reportText == ""
                            ? const SizedBox()
                            : Align(
                                alignment: Alignment.topLeft,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 16.0),
                                  child: HeadingTextW700(
                                    text: reportText,
                                    color: MyColors.themeColor,
                                    centerAlign: false,
                                    size: 18,
                                  ),
                                ),
                              ),
                      ],
                    ),
              isLoadingData
                  ? const Expanded(
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.all(16.0),
                          child: CircularProgressIndicator(
                            color: Color(MyColors.themeColor),
                          ),
                        ),
                      ),
                    )
                  : SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.height / 1.6,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Card(
                                color: const Color(0xFF14B8A6).withOpacity(0.3),
                                child: Center(
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      const HeadingTextW700(
                                        text: "Net Income",
                                        centerAlign: false,
                                        size: 23,
                                        color: MyColors.black,
                                      ),
                                      SizedBox(
                                        height: 120,
                                        child: Stack(
                                          children: [
                                            Center(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  const HeadingTextW500(
                                                    text: "Income",
                                                    centerAlign: true,
                                                    size: 20,
                                                    color: MyColors.gray,
                                                  ),
                                                  HeadingTextW700(
                                                    text: "$feePercentage%",
                                                    centerAlign: true,
                                                    size: 18,
                                                    color: MyColors.black,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const Center(
                                              child: SizedBox(
                                                width: 120,
                                                height: 120,
                                                child: CircularProgressIndicator(
                                                  value: 1.0,
                                                  strokeWidth: 10,
                                                  color: Colors
                                                      .white, // Progress color
                                                  valueColor:
                                                      AlwaysStoppedAnimation<
                                                        Color
                                                      >(
                                                        Color.fromARGB(
                                                          255,
                                                          17,
                                                          145,
                                                          130,
                                                        ),
                                                      ),
                                                  backgroundColor: Colors.white,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Column(
                                        children: [
                                          SizedBox(
                                            width: 150,
                                            child: Card(
                                              elevation: 0,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadiusGeometry.circular(
                                                      6,
                                                    ),
                                              ),
                                              color: const Color.fromARGB(
                                                255,
                                                17,
                                                145,
                                                130,
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                  left: 12.0,
                                                  right: 12,
                                                  top: 5,
                                                  bottom: 5,
                                                ),
                                                child: HeadingTextW600(
                                                  text:
                                                      "Fee: Rs $totalCollectedFee",
                                                  centerAlign: true,
                                                  size: 15,
                                                  color: MyColors.white,
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 150,
                                            child: Card(
                                              elevation: 0,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadiusGeometry.circular(
                                                      6,
                                                    ),
                                              ),
                                              color: const Color.fromARGB(
                                                255,
                                                17,
                                                145,
                                                130,
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                  left: 12.0,
                                                  right: 12,
                                                  top: 5,
                                                  bottom: 5,
                                                ),
                                                child: HeadingTextW600(
                                                  text: "Sales: Rs $sales",
                                                  centerAlign: true,
                                                  size: 14,
                                                  color: MyColors.white,
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 150,
                                            child: Card(
                                              elevation: 0,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadiusGeometry.circular(
                                                      6,
                                                    ),
                                              ),
                                              color: const Color.fromARGB(
                                                255,
                                                17,
                                                145,
                                                130,
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                  left: 12.0,
                                                  right: 12,
                                                  top: 5,
                                                  bottom: 5,
                                                ),
                                                child: HeadingTextW600(
                                                  text:
                                                      "Rs $totalCollectedIncome",
                                                  centerAlign: true,
                                                  size: 20,
                                                  color: MyColors.white,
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
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Card(
                                color: const Color.fromARGB(
                                  255,
                                  243,
                                  142,
                                  34,
                                ).withOpacity(0.3),
                                child: Center(
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      const HeadingTextW700(
                                        text: "Sales",
                                        centerAlign: false,
                                        size: 23,
                                        color: MyColors.black,
                                      ),
                                      SizedBox(
                                        height: 120,
                                        child: Stack(
                                          children: [
                                            Center(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  const HeadingTextW500(
                                                    text: "Sales",
                                                    centerAlign: true,
                                                    size: 20,
                                                    color: MyColors.gray,
                                                  ),
                                                  HeadingTextW700(
                                                    text: "$salesPercentage%",
                                                    centerAlign: true,
                                                    size: 18,
                                                    color: MyColors.black,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const Center(
                                              child: SizedBox(
                                                width: 120,
                                                height: 120,
                                                child: CircularProgressIndicator(
                                                  value: 1.0,
                                                  strokeWidth: 10,
                                                  color: Colors
                                                      .white, // Progress color
                                                  valueColor:
                                                      AlwaysStoppedAnimation<
                                                        Color
                                                      >(
                                                        Color.fromARGB(
                                                          255,
                                                          243,
                                                          142,
                                                          34,
                                                        ),
                                                      ),
                                                  backgroundColor: Colors.white,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Column(
                                        children: [
                                          SizedBox(
                                            width: 150,
                                            child: Card(
                                              elevation: 0,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadiusGeometry.circular(
                                                      6,
                                                    ),
                                              ),
                                              color: const Color.fromARGB(
                                                255,
                                                243,
                                                142,
                                                34,
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                  left: 12.0,
                                                  right: 12,
                                                  top: 5,
                                                  bottom: 5,
                                                ),
                                                child: HeadingTextW600(
                                                  text: "Total: Rs $sales",
                                                  centerAlign: true,
                                                  size: 15,
                                                  color: MyColors.white,
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 150,
                                            child: Card(
                                              elevation: 0,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadiusGeometry.circular(
                                                      6,
                                                    ),
                                              ),
                                              color: const Color.fromARGB(
                                                255,
                                                243,
                                                142,
                                                34,
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                  left: 12.0,
                                                  right: 12,
                                                  top: 5,
                                                  bottom: 5,
                                                ),
                                                child: HeadingTextW600(
                                                  text:
                                                      "Profit: Rs $salesProfit",
                                                  centerAlign: true,
                                                  size: 15,
                                                  color: MyColors.white,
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
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Card(
                                color: const Color(0xFF3B82F6).withOpacity(0.3),
                                child: Center(
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      const HeadingTextW700(
                                        text: "Expence",
                                        centerAlign: false,
                                        size: 23,
                                        color: MyColors.black,
                                      ),
                                      SizedBox(
                                        height: 120,
                                        child: Stack(
                                          children: [
                                            Center(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  const HeadingTextW500(
                                                    text: "Expence",
                                                    centerAlign: true,
                                                    size: 20,
                                                    color: MyColors.gray,
                                                  ),
                                                  HeadingTextW700(
                                                    text: "$expencePercentage%",
                                                    centerAlign: true,
                                                    size: 18,
                                                    color: MyColors.black,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Center(
                                              child: SizedBox(
                                                width: 120,
                                                height: 120,
                                                child: CircularProgressIndicator(
                                                  value:
                                                      expencePercentage / 100,
                                                  strokeWidth: 10,
                                                  color: Colors
                                                      .white, // Progress color
                                                  valueColor:
                                                      const AlwaysStoppedAnimation<
                                                        Color
                                                      >(Color(0xFF3B82F6)),
                                                  backgroundColor: Colors.white,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        width: 150,
                                        child: Card(
                                          elevation: 0,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadiusGeometry.circular(
                                                  6,
                                                ),
                                          ),
                                          color: const Color(0xFF3B82F6),
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                              left: 12.0,
                                              right: 12,
                                              top: 5,
                                              bottom: 5,
                                            ),
                                            child: HeadingTextW600(
                                              text: "Rs $totalExpences",
                                              centerAlign: true,
                                              size: 20,
                                              color: MyColors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Card(
                                color: const Color(0xFFFFCC00).withOpacity(0.4),
                                child: Center(
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      const HeadingTextW700(
                                        text: "Net Profit",
                                        centerAlign: false,
                                        size: 23,
                                        color: MyColors.black,
                                      ),
                                      SizedBox(
                                        height: 120,
                                        child: Stack(
                                          children: [
                                            Center(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  const HeadingTextW500(
                                                    text: "Profit",
                                                    centerAlign: true,
                                                    size: 20,
                                                    color: MyColors.gray,
                                                  ),
                                                  HeadingTextW700(
                                                    text: "$profitPercentage%",
                                                    centerAlign: true,
                                                    size: 18,
                                                    color: MyColors.black,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Center(
                                              child: SizedBox(
                                                width: 120,
                                                height: 120,
                                                child: CircularProgressIndicator(
                                                  value: profitPercentage / 100,
                                                  strokeWidth: 10,
                                                  color: Colors
                                                      .white, // Progress color
                                                  valueColor:
                                                      const AlwaysStoppedAnimation<
                                                        Color
                                                      >(Color(0xFFFFCC00)),
                                                  backgroundColor: Colors.white,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        width: 150,
                                        child: Card(
                                          elevation: 0,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadiusGeometry.circular(
                                                  6,
                                                ),
                                          ),
                                          color: const Color(0xFFFFCC00),
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                              left: 12.0,
                                              right: 12,
                                              top: 5,
                                              bottom: 5,
                                            ),
                                            child: HeadingTextW600(
                                              text: "Rs $profit",
                                              centerAlign: true,
                                              size: 20,
                                              color: MyColors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Column(
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: PieChartWidget(
                                    data: [
                                      PieData(
                                        percentage: expencePercentage / 100,
                                        color: const Color(0xFF3B82F6),
                                      ),
                                      PieData(
                                        percentage: profitPercentage / 100,
                                        color: const Color(0xFFFFCC00),
                                      ),
                                      PieData(
                                        percentage: salesPercentage / 100,
                                        color: const Color.fromARGB(
                                          255,
                                          243,
                                          142,
                                          34,
                                        ),
                                      ),
                                    ],
                                    diameter: 238,
                                    enableAnimation: true,
                                    animationDuration: const Duration(
                                      seconds: 2,
                                    ),
                                    strokeWidth: 27,
                                    gap: 2,
                                    isRTL: false,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        const Text(
                                          'Total Monthly \nIncome',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 22,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF757575),
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          'Rs $totalCollectedIncome',
                                          style: const TextStyle(
                                            fontSize: 22,
                                            fontFamily: 'Poppins',
                                            fontWeight: FontWeight.w900,
                                            color: Color(0xFF1C1C1E),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Row(
                                children: [
                                  Container(
                                    width: 20,
                                    height: 20,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: const Color(0xFF3B82F6),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  const HeadingTextW500(
                                    text: "Expence",
                                    centerAlign: false,
                                    size: 14,
                                    color: MyColors.black,
                                  ),
                                  const SizedBox(width: 12),
                                  Container(
                                    width: 20,
                                    height: 20,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: const Color.fromARGB(
                                        255,
                                        243,
                                        142,
                                        34,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  const HeadingTextW500(
                                    text: "Sale",
                                    centerAlign: false,
                                    size: 14,
                                    color: MyColors.black,
                                  ),
                                  const SizedBox(width: 12),
                                  Container(
                                    width: 20,
                                    height: 20,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: const Color(0xFFFFCC00),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  const HeadingTextW500(
                                    text: "Profit",
                                    centerAlign: false,
                                    size: 14,
                                    color: MyColors.black,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildPosts(List<Expence> results) {
    // ListView Builder to show data in a list
    return isFirstTime
        ? const SizedBox()
        : ListView.builder(
            itemCount: results.length,
            // key: ValueKey(filteredStudents.length),
            itemBuilder: (context, index) {
              final expence = results[index];
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 6.0,
                  vertical: 4.0,
                ),
                child: Card(
                  color: const Color(MyColors.themeBlueColor),
                  child: Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: <Widget>[
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      left: 6.0,
                                      right: 6.0,
                                    ),
                                    child: Row(
                                      children: [
                                        Text(
                                          "${(index + 1)}: ",
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 16.0,
                                            fontFamily: 'Poppins',
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        Text(
                                          expence.name!,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 16.0,
                                            fontFamily: 'Poppins',
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          left: 6.0,
                                          right: 6.0,
                                        ),
                                        child: Text(
                                          "Rs ${expence.amount!}",
                                          style: const TextStyle(
                                            fontFamily: 'Poppins',
                                            color: Colors.white,
                                            fontSize: 22.0,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        expence.month != null &&
                                expence.year != null &&
                                expence.date != null
                            ? Padding(
                                padding: const EdgeInsets.only(
                                  left: 6.0,
                                  right: 6.0,
                                ),
                                child: Text(
                                  "Added on: ${expence.month!} ${expence.year!}, ${expence.date!}",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontFamily: 'Poppins',
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              )
                            : const SizedBox(),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
  }

  void showMonthBottomSheet() {
    showModalBottomSheet(
      enableDrag: true,
      scrollControlDisabledMaxHeightRatio: 0.7,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ), // Rounded top
      ),
      backgroundColor: Colors.white,
      builder: (BuildContext context) {
        return SizedBox(
          width: 500,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: Color(MyColors.themeColor),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Container(
                        width: 40,
                        height: 4,
                        color: const Color(MyColors.white),
                      ),
                    ),
                    const Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: 14.0,
                          top: 20,
                          bottom: 20,
                        ),
                        child: HeadingTextW600(
                          text: "Select Month",
                          centerAlign: false,
                          size: 21,
                          color: MyColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: monthDropDitems.length,
                  itemBuilder: (context, index) {
                    final month = monthDropDitems[index];
                    return Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: ListTile(
                        title: HeadingTextW500(
                          text: month,
                          centerAlign: false,
                          size: 18,
                          color: MyColors.black,
                        ),
                        onTap: () {
                          setState(() {
                            monthDropdownvalue = month;
                          });
                          Navigator.pop(context); // Close bottom sheet
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void showYearBottomSheet() {
    showModalBottomSheet(
      enableDrag: true,
      scrollControlDisabledMaxHeightRatio: 0.7,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ), // Rounded top
      ),
      backgroundColor: Colors.white,
      builder: (BuildContext context) {
        return SizedBox(
          width: 500,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: Color(MyColors.themeColor),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Container(
                        width: 40,
                        height: 4,
                        color: const Color(MyColors.white),
                      ),
                    ),
                    const Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: 14.0,
                          top: 20,
                          bottom: 20,
                        ),
                        child: HeadingTextW600(
                          text: "Select Year",
                          centerAlign: false,
                          size: 21,
                          color: MyColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: yearDropDitems.length,
                  itemBuilder: (context, index) {
                    final year = yearDropDitems[index];
                    return Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: ListTile(
                        title: HeadingTextW500(
                          text: year,
                          centerAlign: false,
                          size: 18,
                          color: MyColors.black,
                        ),
                        onTap: () {
                          setState(() {
                            yearDropDownvalue = year;
                          });
                          Navigator.pop(context); // Close bottom sheet
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
