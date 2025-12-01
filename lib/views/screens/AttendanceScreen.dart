import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW600.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/Texts/Heading2.dart';
import 'package:fitness_force_desktop_app/controllers/AttendanceRecordController.dart';
import 'package:fitness_force_desktop_app/models/Attendance.dart';
import 'package:fitness_force_desktop_app/views/screens/MainScreen.dart';
import 'package:fitness_force_desktop_app/views/widgets/TextFormField1.dart';
import 'package:fitness_force_desktop_app/views/widgets/MyButton.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceState();
}

class _AttendanceState extends State<AttendanceScreen> {
  final AttendanceRecordController controller = Get.put(
    AttendanceRecordController(),
  );

  bool isLoadingAttendance = false;

  List<Attendance> resultsList = [];
  List<String> daysResultsList = [];
  List<String> daysList = [];
  int presentDays = 0;
  String monthDropdownvalue = '';
  var monthDropDitems = [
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

  String yearDropDownvalue = '';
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
  List<String> weeksList = [];

  List<String> weekdays = ["M", "T", "W", "T", "F", "S", "S"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(6.0),
            child: Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(10),
              ),
              color: const Color(MyColors.white),
              child: Padding(
                padding: const EdgeInsets.all(5.0),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        width: 250,
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Textformfield1(
                            labelText: "Member ID",
                            readOnly: false,
                            fieldController: controller.idFieldController(),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8.0),
                    Row(
                      children: [
                        Column(
                          children: [
                            const Align(
                              alignment: Alignment.topLeft,
                              child: HeadingTextW500(
                                text: "Select Month",
                                centerAlign: false,
                                size: 13,
                                color: MyColors.black,
                              ),
                            ),
                            const SizedBox(height: 4),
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
                        const SizedBox(width: 16),
                        Column(
                          children: [
                            const HeadingTextW500(
                              text: "Select Month",
                              centerAlign: false,
                              size: 13,
                              color: MyColors.black,
                            ),
                            const SizedBox(height: 4),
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
                    const SizedBox(width: 16),
                    Column(
                      children: [
                        const HeadingTextW500(
                          text: "",
                          centerAlign: false,
                          size: 14,
                          color: MyColors.white,
                        ),
                        SizedBox(
                          width: 110,
                          height: 34,
                          child: ElevatedButton(
                            onPressed: () async {
                              if (controller
                                  .idFieldController
                                  .value
                                  .text
                                  .isNotEmpty) {
                                if (controller
                                    .idFieldController
                                    .value
                                    .text
                                    .isNum) {
                                  if (monthDropdownvalue.isNotEmpty &&
                                      yearDropDownvalue.isNotEmpty) {
                                    if (mounted) {
                                      setState(() {
                                        isLoadingAttendance = true;
                                      });
                                    }
                                    prepareListAndFetch();
                                  } else {
                                    Get.snackbar(
                                      "Error",
                                      "Please Select Month and year",
                                    );
                                  }
                                } else {
                                  Get.snackbar("Error", "ID must be numeric.");
                                }
                              } else {
                                Get.snackbar("Error", "ID cannot be empty.");
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(
                                MyColors.themeColor,
                              ), // purple color
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                              elevation: 0,
                            ),
                            child: const Text(
                              " Show ",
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
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 40,
                width: 210,
                child: Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(6),
                  ),
                  color: Colors.green,
                  child: Center(
                    child: HeadingTextW500(
                      text: "Present: $presentDays",
                      centerAlign: true,
                      size: 17,
                      color: MyColors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              SizedBox(
                height: 40,
                width: 210,
                child: Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(6),
                  ),
                  color: const Color(MyColors.redColor),
                  child: Center(
                    child: HeadingTextW500(
                      text: "Absent: ${daysList.length - presentDays}",
                      centerAlign: true,
                      size: 17,
                      color: MyColors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
          daysList.isNotEmpty
              ? Expanded(
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: isLoadingAttendance
                          ? const Center(
                              child: Padding(
                                padding: EdgeInsets.all(8.0),
                                child: CircularProgressIndicator(
                                  color: Color(MyColors.themeBlueColor),
                                ),
                              ),
                            )
                          : Card(
                              color: const Color(MyColors.white),
                              elevation: 0.0,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 12.0),
                                child: Column(
                                  children: [
                                    isLoadingAttendance
                                        ? const SizedBox()
                                        : Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 50.0,
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Expanded(
                                                  child: Center(
                                                    child: HeadingTextW500(
                                                      text: weeksList[0],
                                                      centerAlign: true,
                                                      size: 16,
                                                      color: MyColors.black,
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Center(
                                                    child: HeadingTextW500(
                                                      text: weeksList[1],
                                                      centerAlign: true,
                                                      size: 16,
                                                      color: MyColors.black,
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Center(
                                                    child: HeadingTextW500(
                                                      text: weeksList[2],
                                                      centerAlign: true,
                                                      size: 16,
                                                      color: MyColors.black,
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Center(
                                                    child: HeadingTextW500(
                                                      text: weeksList[3],
                                                      centerAlign: true,
                                                      size: 16,
                                                      color: MyColors.black,
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Center(
                                                    child: HeadingTextW500(
                                                      text: weeksList[4],
                                                      centerAlign: true,
                                                      size: 16,
                                                      color: MyColors.black,
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Center(
                                                    child: HeadingTextW500(
                                                      text: weeksList[5],
                                                      centerAlign: true,
                                                      size: 16,
                                                      color: MyColors.black,
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Center(
                                                    child: HeadingTextW500(
                                                      text: weeksList[6],
                                                      centerAlign: true,
                                                      size: 16,
                                                      color: MyColors.black,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                          left: 50.0,
                                          right: 50,
                                        ),
                                        child: GridView.builder(
                                          gridDelegate:
                                              const SliverGridDelegateWithFixedCrossAxisCount(
                                                mainAxisExtent: 75,
                                                crossAxisCount: 7,
                                                crossAxisSpacing: 5.0,
                                                mainAxisSpacing: 2.0,
                                                childAspectRatio: 1.2,
                                              ),
                                          itemCount: daysList.length,
                                          itemBuilder: (context, index) {
                                            bool isPresent =
                                                daysResultsList.contains(
                                                  daysList[index].substring(
                                                    0,
                                                    12,
                                                  ),
                                                )
                                                ? true
                                                : false;
                                            print(
                                              daysList[index].substring(0, 12),
                                            );
                                            return Card(
                                              elevation: 0,
                                              color: isPresent
                                                  ? const Color(0xff4DDA4B)
                                                  : const Color(0xFFFF9797),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadiusGeometry.circular(
                                                      6,
                                                    ),
                                              ),
                                              child: Stack(
                                                children: [
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                          4.0,
                                                        ),
                                                    child: Row(
                                                      children: [
                                                        Text(
                                                          daysList[index]
                                                              .toString()
                                                              .substring(0, 2),
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 14,
                                                                fontFamily:
                                                                    'Poppins',
                                                                color: Colors
                                                                    .white,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                        ),
                                                        const SizedBox(
                                                          width: 5,
                                                        ),
                                                        Text(
                                                          monthDropdownvalue,
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 12,
                                                                fontFamily:
                                                                    'Poppins',
                                                                color: Colors
                                                                    .white,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                              ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Positioned(
                                                    bottom: 0,
                                                    right: 0,
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                            5.0,
                                                          ),
                                                      child: isPresent
                                                          ? const HeadingTextW500(
                                                              text: "Present",
                                                              centerAlign:
                                                                  false,
                                                              size: 14,
                                                              color: MyColors
                                                                  .white,
                                                            )
                                                          : const HeadingTextW500(
                                                              text: "Absent",
                                                              centerAlign:
                                                                  false,
                                                              size: 14,
                                                              color: MyColors
                                                                  .white,
                                                            ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                    ),
                  ),
                )
              : const Spacer(),
        ],
      ),
    );
  }

  List<String> getWeekDaysStartingFrom(String startDay) {
    List<String> allDays = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];

    // Find the index of the starting day
    int startIndex = allDays.indexOf(startDay);

    if (startIndex == -1) {
      throw ArgumentError("Invalid day name: $startDay");
    }

    // Reorder the list to start from the specified day
    return [...allDays.sublist(startIndex), ...allDays.sublist(0, startIndex)];
  }

  String getFirstDayNameOfMonth(int year, int month) {
    DateTime firstDay = DateTime(year, month, 1);
    return DateFormat(
      'E',
    ).format(firstDay); // returns short name like Mon, Tue, etc.
  }

  void prepareListAndFetch() async {
    int year = int.parse(yearDropDownvalue);
    int month = monthDropDitems.indexOf(monthDropdownvalue);
    int daysInMonth = DateTime(year, month + 1, 0).day;
    weeksList = getWeekDaysStartingFrom(
      getFirstDayNameOfMonth(year, month + 1),
    );

    resultsList = await controller.getStudentAttendance(
      monthDropdownvalue,
      yearDropDownvalue,
    );
    print(resultsList.length);

    presentDays = resultsList.length;

    for (var i = 0; i < resultsList.length; i++) {
      print(resultsList.elementAt(i).date!);
      daysResultsList.add(resultsList.elementAt(i).date!);
    }
    daysList.clear();

    if (mounted) {
      isLoadingAttendance = false;
      daysList = List.generate(daysInMonth, (index) {
        DateTime date = DateTime(year, month + 1, index + 1);
        return "${DateFormat('dd MMM, yyyy').format(date)} ${DateFormat('E').format(date)}";
      });
      Future.delayed(const Duration(milliseconds: 500), () {
        setState(() {});
      });
    }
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
}
