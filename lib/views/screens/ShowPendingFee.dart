import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW600.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/controllers/ShowPendingFeeController.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:fitness_force_desktop_app/models/StudentByFeeRecord.dart';
import 'package:fitness_force_desktop_app/models/StudentFee.dart';
import 'package:fitness_force_desktop_app/views/screens/AllStudents.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:photo_viewer/photo_viewer.dart';

class Showpendingfee extends StatefulWidget {
  const Showpendingfee({super.key});

  @override
  State<Showpendingfee> createState() => _ShowpendingfeeState();
}

class _ShowpendingfeeState extends State<Showpendingfee> {
  final ShowPendingFeeController controller = Get.put(
    ShowPendingFeeController(),
  );
  Future<List<StudentByFeeRecord>> filteredStudents = Future(() => []);
  Future<List<StudentByFeeRecord>> studentsFuture = Future(() => []);
  TextEditingController searchController = TextEditingController();
  // List<StudentByFeeRecord> filteredStudents = [];
  List<StudentByFeeRecord> aLLStudents = [];
  List<StudentFee> allRecords = [];
  bool isLoading = true;
  bool isLoadingData = false;
  bool isFirstTime = true;

  String monthDropdownvalue = 'January';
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

  String yearDropDownvalue = '2025';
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

  String paidMembers = "";
  String pendingMembers = "";

  @override
  void initState() {
    super.initState();
    getAllStudents();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Card(
          elevation: 0,
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20.0, top: 20.0),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            showMonthBottomSheet();
                          },
                          child: Container(
                            width: 200,
                            decoration: BoxDecoration(
                              color: Color(MyColors.calenderGrayColor),
                              borderRadius: BorderRadius.circular(10),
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
                        SizedBox(width: 12),
                        GestureDetector(
                          onTap: () {
                            showYearBottomSheet();
                          },
                          child: Container(
                            width: 140,
                            decoration: BoxDecoration(
                              color: Color(MyColors.calenderGrayColor),
                              borderRadius: BorderRadius.circular(10),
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
                  ),
                  SizedBox(width: 20),

                  Padding(
                    padding: const EdgeInsets.only(top: 20.0),
                    child: ElevatedButton(
                      onPressed: () async {
                        if (mounted) {
                          setState(() {
                            isFirstTime = false;
                            isLoadingData = true;
                          });
                        }
                        int pendingNum = aLLStudents.length;
                        int paidNum = 0;
                        allRecords = await controller.getPaidFeeByMonth(
                          monthDropdownvalue,
                          yearDropDownvalue,
                        );
                        if (allRecords.isNotEmpty) {
                          for (var i = 0; i < allRecords.length; i++) {
                            int index = aLLStudents.indexWhere(
                              (StudentByFeeRecord) =>
                                  StudentByFeeRecord.localId ==
                                  allRecords.elementAt(i).studentId,
                            );
                            if (index != -1) {
                              aLLStudents.elementAt(index).feeStatus = true;
                              aLLStudents.elementAt(index).date = allRecords
                                  .elementAt(i)
                                  .recieveDate;
                              paidNum++;
                              pendingNum--;
                            } else {
                              aLLStudents.elementAt(index).date = "N/A";
                              aLLStudents.elementAt(index).feeStatus = false;
                            }
                          }
                        } else {
                          for (var j = 0; j < aLLStudents.length; j++) {
                            aLLStudents.elementAt(j).date = "N/A";
                            aLLStudents.elementAt(j).feeStatus = false;
                          }
                          pendingMembers = "Pending: ${aLLStudents.length}";
                          paidMembers = "Paid: 0";
                        }
                        pendingMembers = "Pending: $pendingNum";
                        paidMembers = "Paid: $paidNum";
                        if (mounted) {
                          setState(() {
                            isLoadingData = false;
                          });
                        }
                      },
                      style: ButtonStyle(
                        shape: WidgetStatePropertyAll(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(7),
                          ),
                        ),
                        backgroundColor: WidgetStateProperty.all<Color>(
                          Color(MyColors.themeColor),
                        ),
                      ),
                      child: const Text(
                        "Show Record",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
              isFirstTime == true
                  ? SizedBox()
                  : Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          HeadingTextW500(
                            text: "Status",
                            centerAlign: false,
                            size: 18,
                            color: MyColors.black,
                          ),
                          SizedBox(height: 8),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  showMonthBottomSheet();
                                },
                                child: Container(
                                  width: 200,
                                  decoration: BoxDecoration(
                                    color: Color(0xFF6CC900),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  height: 42,
                                  child: Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: HeadingTextW500(
                                        text: paidMembers,
                                        centerAlign: false,
                                        size: 18,
                                        color: MyColors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 12),
                              GestureDetector(
                                onTap: () {
                                  showMonthBottomSheet();
                                },
                                child: Container(
                                  width: 200,
                                  decoration: BoxDecoration(
                                    color: Color(0xFFBD0205),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  height: 42,
                                  child: Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: HeadingTextW500(
                                        text: pendingMembers,
                                        centerAlign: false,
                                        size: 18,
                                        color: MyColors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 20),
                        ],
                      ),
                    ),

              isLoadingData
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(16.0),
                        child: CircularProgressIndicator(
                          color: Color(MyColors.themeBlueColor),
                        ),
                      ),
                    )
                  : Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 5.0),
                          const SizedBox(height: 6.0),
                          Expanded(child: buildPosts(aLLStudents)),
                        ],
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildPosts(List<StudentByFeeRecord> students) {
    // ListView Builder to show data in a list
    return isFirstTime
        ? const SizedBox()
        : ListView.builder(
            itemCount: students.length,
            // key: ValueKey(filteredStudents.length),
            itemBuilder: (context, index) {
              final student = students[index];
              return Container(
                color: index % 2 == 0
                    ? Color(MyColors.appbackgroundColor)
                    : Color(MyColors.white),
                width: double.maxFinite,
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: 20.0,
                    top: 10,
                    bottom: 10,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Row(
                          children: <Widget>[
                            Text(
                              student.localId!,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 16.0,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const SizedBox(width: 16),
                            student.imageUrl != null
                                ? SizedBox(
                                    height: 40,
                                    width: 40,
                                    child: ClipOval(
                                      child: PhotoViewerImage(
                                        fit: BoxFit.cover,
                                        errorWidget: (p0, p1, p2) {
                                          return const CircleAvatar(
                                            radius: 16,
                                            backgroundImage: AssetImage(
                                              "lib/assets/images/noProfileimage.jpg",
                                            ),
                                          );
                                        },
                                        borderRadius: 16,
                                        imageUrl:
                                            "${Commons.host}/Test/${student.imageUrl!}",
                                      ),
                                    ),
                                  )
                                : const CircleAvatar(
                                    radius: 24,
                                    backgroundImage: AssetImage(
                                      "lib/assets/images/noProfileimage.jpg",
                                    ),
                                  ),
                            SizedBox(width: 10),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  student.name!,
                                  style: const TextStyle(
                                    color: Color(MyColors.black),
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  student.fatherName!,
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    color: Color(MyColors.grayColor2),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 10),
                          ],
                        ),
                      ),
                      student.feeStatus!
                          ? Padding(
                              padding: const EdgeInsets.only(right: 16.0),
                              child: SvgPicture.asset(
                                "lib/assets/images/paidlightgreen.svg",
                                width: 80,
                                height: 32,
                              ),
                            )
                          : Padding(
                              padding: const EdgeInsets.only(right: 16.0),
                              child: SvgPicture.asset(
                                "lib/assets/images/pendinglightred.svg",
                                width: 80,
                                height: 32,
                              ),
                            ),
                    ],
                  ),
                ),
              );
            },
          );
  }

  void getAllStudents() async {
    aLLStudents = await controller.getAllStudentsByFeeRecordsList();
    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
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
