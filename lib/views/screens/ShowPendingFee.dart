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
  TextEditingController searchController = TextEditingController();
  // List<StudentByFeeRecord> filteredStudents = [];
  List<StudentByFeeRecord> aLLStudents = [];
  List<StudentFee> allRecords = [];
  List<StudentByFeeRecord> filteredStudents = [];
  bool isLoading = true;
  bool isLoadingData = false;
  bool isFirstTime = true;
  List<String> filterList = [];
  String filtervalue = 'All';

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
  void filterStudents(String query) {
    if (query == "All") {
      filteredStudents = List.from(aLLStudents);
    } else {
      if (query == "Paid") {
        filteredStudents = aLLStudents
            .where((StudentByFeeRecord) => StudentByFeeRecord.feeStatus == true)
            .toList();
      } else {
        filteredStudents = aLLStudents
            .where(
              (StudentByFeeRecord) => StudentByFeeRecord.feeStatus == false,
            )
            .toList();
      }
    }
    if (mounted) {
      setState(() {});
    }
  }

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
                    padding: const EdgeInsets.only(left: 20.0, top: 6.0),
                    child: Row(
                      children: [
                        Column(
                          children: [
                            HeadingTextW500(
                              text: "Select Month",
                              centerAlign: true,
                              size: 13,
                              color: MyColors.black,
                            ),
                            SizedBox(height: 4),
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
                        const SizedBox(width: 12),
                        Column(
                          children: [
                            HeadingTextW500(
                              text: "Select Year",
                              centerAlign: true,
                              size: 13,
                              color: MyColors.black,
                            ),
                            SizedBox(height: 4),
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
                      ],
                    ),
                  ),
                  const SizedBox(width: 20),

                  Padding(
                    padding: const EdgeInsets.only(top: 28.0),
                    child: ElevatedButton(
                      onPressed: () async {
                        if (yearDropDownvalue == "Year" ||
                            monthDropdownvalue == "Month") {
                          Commons.showCommonDialog(
                            context,
                            "Select Month and Year",
                            "Please select month and year",
                          );
                          return;
                        }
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
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        backgroundColor: WidgetStateProperty.all<Color>(
                          const Color(MyColors.themeColor),
                        ),
                      ),
                      child: const Text(
                        "Show Record",
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              isFirstTime == true
                  ? const SizedBox()
                  : Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      showMonthBottomSheet();
                                    },
                                    child: Container(
                                      width: 200,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF6CC900),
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
                                  const SizedBox(width: 12),
                                  GestureDetector(
                                    onTap: () {
                                      showMonthBottomSheet();
                                    },
                                    child: Container(
                                      width: 200,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFBD0205),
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
                              Column(
                                children: [
                                  HeadingTextW500(
                                    text: "Filter Members",
                                    centerAlign: true,
                                    size: 15,
                                    color: MyColors.black,
                                  ),
                                  SizedBox(height: 3),
                                  GestureDetector(
                                    onTap: () {
                                      showFilterBottomSheet();
                                    },
                                    child: Container(
                                      width: 200,
                                      decoration: BoxDecoration(
                                        color: const Color(
                                          MyColors.calenderGrayColor,
                                        ),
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
                                              text: filtervalue,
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
                          Expanded(child: buildPosts(filteredStudents)),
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
                    ? const Color(MyColors.appbackgroundColor)
                    : const Color(MyColors.white),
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
                                fontFamily: 'Poppins',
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
                            const SizedBox(width: 10),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  student.name!,
                                  style: const TextStyle(
                                    color: Color(MyColors.black),
                                    fontSize: 16.0,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  student.fatherName!,
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    fontFamily: 'Poppins',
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
    filterList.add("All");
    filterList.add("Paid");
    filterList.add("Pending");
    aLLStudents = await controller.getAllStudentsByFeeRecordsList();
    filteredStudents = aLLStudents;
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

  void showFilterBottomSheet() {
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
                          text: "Select Filter",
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
                  itemCount: filterList.length,
                  itemBuilder: (context, index) {
                    final admin = filterList[index];
                    return Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: ListTile(
                        title: HeadingTextW500(
                          text: admin,
                          centerAlign: false,
                          size: 18,
                          color: MyColors.black,
                        ),
                        onTap: () {
                          setState(() {
                            filtervalue = admin;
                            filterStudents(admin);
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
