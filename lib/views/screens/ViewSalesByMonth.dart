import 'package:fitness_force_desktop_app/controllers/ProductSaleController.dart';
import 'package:fitness_force_desktop_app/models/SaleRecord.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW600.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class ViewSalesByMonth extends StatefulWidget {
  const ViewSalesByMonth({super.key});

  @override
  State<ViewSalesByMonth> createState() => _ViewSalesByMonthState();
}

class _ViewSalesByMonthState extends State<ViewSalesByMonth> {
  final ProductSaleController controller = Get.put(ProductSaleController());
  List<SaleRecord> records = [];
  RxBool isLoading = false.obs;
  int total = 0;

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
  String totalSales = "";
  String totalProfit = "";

  @override
  void initState() {
    super.initState();
  }

  Future<void> _getTotalExpence() async {
    if (records.isEmpty) {
      totalSales = "Total Sales : Rs 0";
    }
    int total = 0;
    for (int i = 0; i < records.length; i++) {
      total += int.parse(records.elementAt(i).sellingPrice);
    }
    int totalProf = 0;
    for (int i = 0; i < records.length; i++) {
      totalProf += int.parse(records.elementAt(i).profit);
    }
    String res = NumberFormat(
      '#,##0',
    ).format(int.tryParse(total.toString() ?? '0') ?? "0");
    totalSales = "Total Sales : Rs $res";
    String res1 = NumberFormat(
      '#,##0',
    ).format(int.tryParse(totalProf.toString() ?? '0') ?? "0");
    totalProfit = "Total Profit : Rs $res1";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: Column(
        children: [
          Expanded(
            flex: 9,
            child: Padding(
              padding: const EdgeInsets.all(6.0),
              child: Card(
                elevation: 0,
                color: Colors.white,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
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
                                            borderRadius: BorderRadius.circular(
                                              6,
                                            ),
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
                                  const SizedBox(width: 16),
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
                                            borderRadius: BorderRadius.circular(
                                              6,
                                            ),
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
                                ],
                              ),
                              const SizedBox(width: 22),
                              Column(
                                children: [
                                  const HeadingTextW500(
                                    text: "",
                                    centerAlign: false,
                                    size: 14,
                                    color: MyColors.white,
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      if (yearDropDownvalue != "Year" &&
                                          monthDropdownvalue != "Month") {
                                        getRecords();
                                      } else {
                                        Commons.showCommonDialog(
                                          context,
                                          "Select month and year",
                                          "Please select month and year",
                                        );
                                      }
                                    },
                                    style: TextButton.styleFrom(
                                      backgroundColor: const Color(
                                        MyColors.themeColor,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                      ),
                                    ),
                                    child: const Text(
                                      "Show",
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        color: Color(MyColors.white),
                                        fontSize: 14.0,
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
                    const Padding(
                      padding: EdgeInsets.only(top: 16.0),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: Center(
                              child: HeadingTextW500(
                                text: "No.",
                                centerAlign: false,
                                size: 14,
                                color: MyColors.grayColor2,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Center(
                              child: HeadingTextW500(
                                text: "Product Name",
                                centerAlign: false,
                                size: 14,
                                color: MyColors.grayColor2,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Center(
                              child: HeadingTextW500(
                                text: "Selling Price",
                                centerAlign: true,
                                size: 14,
                                color: MyColors.grayColor2,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Center(
                              child: HeadingTextW500(
                                text: "Total Price",
                                centerAlign: true,
                                size: 14,
                                color: MyColors.grayColor2,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Center(
                              child: HeadingTextW500(
                                text: "Profit",
                                centerAlign: true,
                                size: 14,
                                color: MyColors.grayColor2,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Center(
                              child: HeadingTextW500(
                                text: "Quantity",
                                centerAlign: true,
                                size: 14,
                                color: MyColors.grayColor2,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Center(
                              child: HeadingTextW500(
                                text: "Date",
                                centerAlign: true,
                                size: 14,
                                color: MyColors.grayColor2,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Center(
                              child: HeadingTextW500(
                                text: "",
                                centerAlign: true,
                                size: 14,
                                color: MyColors.grayColor2,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Obx(() {
                      return isLoading.value
                          ? const Expanded(
                              child: Center(
                                child: CircularProgressIndicator(
                                  color: Color(MyColors.themeColor),
                                ),
                              ),
                            )
                          : Expanded(
                              child: records.isEmpty
                                  ? const Center(
                                      child: Text("No Records Found!"),
                                    )
                                  : Padding(
                                      padding: const EdgeInsets.only(top: 12.0),
                                      child: buildPosts(records),
                                    ),
                            );
                    }),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Center(
              child: SizedBox(
                width: MediaQuery.of(context).size.width / 2,
                height: 55,
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(6),
                    side: BorderSide(
                      color: const Color(MyColors.themeColor).withOpacity(0.7),
                    ),
                  ),
                  color: Colors.white,
                  elevation: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Center(
                        child: HeadingTextW500(
                          text: totalSales,
                          centerAlign: false,
                          size: 17.5,
                          color: MyColors.themeColor,
                        ),
                      ),
                      Center(
                        child: HeadingTextW500(
                          text: totalProfit,
                          centerAlign: false,
                          size: 17.5,
                          color: MyColors.themeColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildPosts(List<SaleRecord> results) {
    // ListView Builder to show data in a list
    return ListView.builder(
      itemCount: results.length,
      // key: ValueKey(filteredStudents.length),
      itemBuilder: (context, index) {
        final expence = results[index];
        return Container(
          color: index % 2 == 0
              ? const Color(MyColors.appbackgroundColor)
              : const Color(MyColors.white),
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Center(
                    child: Text(
                      "${index + 1}",
                      style: const TextStyle(
                        color: Colors.black,
                        fontFamily: 'Poppins',
                        fontSize: 15.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Center(
                    child: Text(
                      maxLines: 3,
                      expence.name,
                      style: const TextStyle(
                        color: Colors.black,
                        fontFamily: 'Poppins',
                        fontSize: 15.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Text(
                      "Rs ${expence.sellingPrice}",
                      style: const TextStyle(
                        color: Colors.black,
                        fontFamily: 'Poppins',
                        fontSize: 15.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: HeadingTextW500(
                      text: "Rs. ${expence.totalBill}",
                      centerAlign: true,
                      size: 15,
                      color: MyColors.black,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Text(
                      "Rs ${expence.profit}",
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        color: Colors.black,
                        fontSize: 15.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Text(
                      expence.quantity,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 15.0,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Text(
                      expence.date,
                      style: const TextStyle(
                        color: Colors.black,
                        fontFamily: 'Poppins',
                        fontSize: 15.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: PopupMenuButton<String>(
                    icon: const Icon(Icons.more_vert, color: Colors.black),
                    onSelected: (value) async {
                      if (value == "view_slip") {
                        showSlipDialog(
                          context,
                          expence.id,
                          expence.name,
                          expence.sellingPrice,
                          expence.totalBill,
                          expence.quantity,
                          expence.date,
                          expence.adminName,
                        );
                      } else {
                        showDeleteDialog(context, expence);
                      }
                    },
                    itemBuilder: (BuildContext context) =>
                        <PopupMenuEntry<String>>[
                          const PopupMenuItem<String>(
                            value: 'delete',
                            child: Row(
                              children: [
                                Icon(
                                  Icons.delete,
                                  color: Color(MyColors.themeColor),
                                ),
                                SizedBox(width: 8),
                                Text("Delete"),
                              ],
                            ),
                          ),
                          const PopupMenuItem<String>(
                            value: 'view_slip',
                            child: Row(
                              children: [
                                Icon(
                                  Icons.print,
                                  color: Color(MyColors.themeColor),
                                ),
                                SizedBox(width: 8),
                                Text("View Slip"),
                              ],
                            ),
                          ),
                        ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> showDeleteDialog(BuildContext context, SaleRecord sale) async {
    return showDialog(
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
                    "Delete Sale Record?",
                    style: TextStyle(
                      fontSize: 20,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Are you sure you want to delete this Record of Sale ${sale.name}?",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 15,
                      color: Colors.black87,
                    ),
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
                            backgroundColor: Colors.white,
                          ),
                          child: const Text(
                            "Cancel",
                            style: TextStyle(
                              color: Colors.black87,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Delete Button
                      SizedBox(
                        width: 110,
                        height: 40,
                        child: ElevatedButton(
                          onPressed: () async {
                            Get.back();
                            int index = records.indexWhere(
                              (Expence) => Expence.id == sale.id,
                            );
                            Commons.showProgressDialog(context);
                            var res = await controller.deleteSale(
                              context,
                              sale.id,
                            );
                            if (res == "done") {
                              records.removeAt(index);
                              _getTotalExpence();
                              setState(() {});
                              // Future.delayed(Duration(milliseconds: 1000), () {
                              //   Commons.showCommonDialog(
                              //     context,
                              //     "Expence Deleted",
                              //     "The Expence has been Deleted Sucessfully from Records.",
                              //   );
                              // });
                            } else {
                              // Future.delayed(Duration(milliseconds: 1000), () {
                              //   Commons.showCommonDialog(
                              //     context,
                              //     "Failed",
                              //     "Oops!, Something went wrong.",
                              //   );
                              // });
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(
                              MyColors.themeColor,
                            ), // purple color
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            "Delete",
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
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

  void getRecords() async {
    try {
      isLoading.value = true;
      records = await controller.fetchSaleRecords(
        monthDropdownvalue,
        yearDropDownvalue,
        context,
      );
      _getTotalExpence();
      isLoading.value = false;
      setState(() {});
    } catch (e) {
      throw Exception(e);
    }
  }

  //------------

  void showSlipDialog(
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
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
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
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 16,
                              color: Colors.white,
                            ),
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
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 16,
                              color: Colors.white,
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
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 15,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
