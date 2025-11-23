import 'dart:io';
import 'dart:ui';
import 'package:file_picker/file_picker.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/controllers/AddnewProductController.dart';
import 'package:fitness_force_desktop_app/controllers/ExpensesController.dart';
import 'package:fitness_force_desktop_app/views/screens/AdminLoginScreen.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW600.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/views/screens/MainScreen.dart';
import 'package:fitness_force_desktop_app/views/widgets/MyButton.dart';
import 'package:fitness_force_desktop_app/views/widgets/TextFormField1.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/controllers/AddnewStudentController.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AddExpenceScreen extends StatefulWidget {
  const AddExpenceScreen({super.key});

  @override
  State<AddExpenceScreen> createState() => _AddExpenceScreenState();
}

class _AddExpenceScreenState extends State<AddExpenceScreen> {
  ExpensesController controller = Get.put(ExpensesController());
  bool isLoading = false;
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
    '2024',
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
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(10),
          ),
          child: Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    const SizedBox(height: 20.0),
                    SizedBox(
                      width: 500,
                      child: Textformfield1(
                        labelText: "Expence Name",
                        readOnly: false,
                        fieldController: controller.nameFieldController(),
                      ),
                    ),
                    const SizedBox(height: 20.0),
                    SizedBox(
                      width: 500,
                      child: Textformfield1(
                        labelText: "Expence Amount",
                        readOnly: false,
                        fieldController: controller.amountFieldController(),
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            HeadingTextW500(
                              text: "Select Month",
                              centerAlign: false,
                              size: 13,
                              color: MyColors.black,
                            ),
                            SizedBox(height: 5),
                            GestureDetector(
                              onTap: () {
                                showMonthBottomSheet();
                              },
                              child: Container(
                                width: 200,
                                decoration: BoxDecoration(
                                  color: Color(MyColors.calenderGrayColor),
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
                                      Icon(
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
                        SizedBox(width: 16),
                        Column(
                          children: [
                            HeadingTextW500(
                              text: "Select Month",
                              centerAlign: false,
                              size: 13,
                              color: MyColors.black,
                            ),
                            SizedBox(height: 5),
                            GestureDetector(
                              onTap: () {
                                showYearBottomSheet();
                              },
                              child: Container(
                                width: 140,
                                decoration: BoxDecoration(
                                  color: Color(MyColors.calenderGrayColor),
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
                                      Icon(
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

                    const SizedBox(height: 40.0),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 28.0),
                      child: SizedBox(
                        width: 200.0,
                        height: 40.0,
                        child: ElevatedButton(
                          onPressed: () async {
                            try {
                              if (monthDropdownvalue == "Month" ||
                                  yearDropDownvalue == "Year") {
                                Commons.showCommonDialog(
                                  context,
                                  "Error",
                                  "Please select month and year.",
                                );
                                return;
                              }
                              if (controller
                                      .nameFieldController
                                      .value
                                      .text
                                      .isNotEmpty &&
                                  controller
                                      .amountFieldController
                                      .value
                                      .text
                                      .isNotEmpty) {
                                String res = await controller.addExpence(
                                  context,
                                  controller.nameFieldController.value.text,
                                  controller.amountFieldController.value.text,
                                  monthDropdownvalue,
                                  yearDropDownvalue,
                                );
                                // if (res) {}
                              } else {
                                Get.snackbar(
                                  "Error",
                                  "Field cannot be empty, please fill all fields",
                                  backgroundColor: const Color(
                                    MyColors.themeColor,
                                  ),
                                  colorText: const Color(MyColors.white),
                                );
                              }
                            } catch (e) {
                              e.toString();
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(
                              MyColors.themeColor,
                            ), // White background
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                10,
                              ), // Border radius 9
                            ),
                            side: BorderSide(
                              color: Colors.grey.shade300,
                            ), // Optional border
                            padding: const EdgeInsets.symmetric(
                              vertical: 8,
                              horizontal: 20,
                            ),
                          ),
                          child: const Text(
                            "Add Expence",
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(MyColors.white),
                            ),
                          ),
                        ),
                      ),
                    ),
                    isLoading
                        ? const Center(
                            child: Padding(
                              padding: EdgeInsets.all(8.0),
                              child: CircularProgressIndicator(
                                color: Color(MyColors.themeBlueColor),
                              ),
                            ),
                          )
                        : const SizedBox(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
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
        return Container(
          width: 500,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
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
                        color: Color(MyColors.white),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(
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
        return Container(
          width: 500,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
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
                        color: Color(MyColors.white),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(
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
