import 'dart:convert';

import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/models/Attendance.dart';
import 'package:fitness_force_desktop_app/views/screens/AttendanceScreen.dart';
import 'package:fitness_force_desktop_app/views/screens/AttendeesByDate.dart';
import 'package:fitness_force_desktop_app/views/screens/MarkStudentAttendance.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Buttons/MainScreenCards.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class AttendanceSubScreen extends StatefulWidget {
  final Function(Widget) onScreenChange;
  const AttendanceSubScreen({super.key, required this.onScreenChange});

  @override
  State<AttendanceSubScreen> createState() => _AttendanceSubScreenState();
}

class _AttendanceSubScreenState extends State<AttendanceSubScreen> {
  RxString focusNum = "0".obs;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(10),
            ),
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Padding(
                padding: const EdgeInsets.only(top: 32.0, bottom: 32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Add New Member card
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: 8.0,
                          right: 8.0,
                          top: 10,
                        ),
                        child: MouseRegion(
                          onEnter: (event) {
                            focusNum.value = "1";
                          },
                          onExit: (event) {
                            focusNum.value = "0";
                          },
                          child: GestureDetector(
                            onTap: () {
                              Commons.headingText.value = "Mark Attendance";
                              widget.onScreenChange(
                                const MarkStudentAttendance(),
                              );
                            },
                            child: Obx(() {
                              return SizedBox(
                                width: MediaQuery.of(context).size.width / 3,
                                height: 100,
                                child: Card(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    side: const BorderSide(
                                      color: Color(MyColors.grayColor1),
                                    ),
                                  ),
                                  color: focusNum.value == "1"
                                      ? const Color(MyColors.themeColor)
                                      : const Color(MyColors.white),
                                  elevation: 0,
                                  child: Container(
                                    height:
                                        MediaQuery.of(context).size.height / 3,
                                    padding: const EdgeInsets.all(16),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: 32.0,
                                          ),
                                          child: Text(
                                            "Mark Attendance",
                                            style: TextStyle(
                                              fontFamily: 'Poppins',
                                              color: focusNum.value == "1"
                                                  ? const Color(MyColors.white)
                                                  : const Color(MyColors.grayColor1),
                                              fontSize: 20,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            right: 16.0,
                                          ),
                                          child: Card(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadiusGeometry.circular(
                                                    55,
                                                  ),
                                            ),
                                            elevation: 0,
                                            color: focusNum.value == "1"
                                                ? Colors.white
                                                : const Color(0xFFE9E9E9),
                                            child: focusNum.value == "1"
                                                ? Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                          10.0,
                                                        ),
                                                    child: SvgPicture.asset(
                                                      "lib/assets/icons/markattendancered.svg",
                                                      height: 29,
                                                      width: 29,
                                                    ),
                                                  )
                                                : Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                          10.0,
                                                        ),
                                                    child: SvgPicture.asset(
                                                      "lib/assets/icons/markattendancegray.svg",
                                                      height: 29,
                                                      width: 29,
                                                    ),
                                                  ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: 8.0,
                          right: 8.0,
                          top: 10,
                        ),
                        child: MouseRegion(
                          onEnter: (event) {
                            focusNum.value = "2";
                          },
                          onExit: (event) {
                            focusNum.value = "0";
                          },
                          child: GestureDetector(
                            onTap: () {
                              Commons.headingText.value = "Attendance Records";
                              widget.onScreenChange(const AttendanceScreen());
                            },
                            child: Obx(() {
                              return SizedBox(
                                width: MediaQuery.of(context).size.width / 3,
                                height: 100,
                                child: Card(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    side: const BorderSide(
                                      color: Color(MyColors.grayColor1),
                                    ),
                                  ),
                                  color: focusNum.value == "2"
                                      ? const Color(MyColors.themeColor)
                                      : const Color(MyColors.white),
                                  elevation: 0,
                                  child: Container(
                                    height:
                                        MediaQuery.of(context).size.height / 3,
                                    padding: const EdgeInsets.all(16),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: 32.0,
                                          ),
                                          child: Text(
                                            "Attendance Records",
                                            style: TextStyle(
                                              fontFamily: 'Poppins',
                                              color: focusNum.value == "2"
                                                  ? const Color(MyColors.white)
                                                  : const Color(MyColors.grayColor1),
                                              fontSize: 20,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            right: 16.0,
                                          ),
                                          child: Card(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadiusGeometry.circular(
                                                    55,
                                                  ),
                                            ),
                                            elevation: 0,
                                            color: focusNum.value == "2"
                                                ? Colors.white
                                                : const Color(0xFFE9E9E9),
                                            child: focusNum.value == "2"
                                                ? Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                          10.0,
                                                        ),
                                                    child: SvgPicture.asset(
                                                      "lib/assets/icons/attendancerecordsred.svg",
                                                      height: 29,
                                                      width: 29,
                                                    ),
                                                  )
                                                : Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                          10.0,
                                                        ),
                                                    child: SvgPicture.asset(
                                                      "lib/assets/icons/attendancerecordsgray.svg",
                                                      height: 29,
                                                      width: 29,
                                                    ),
                                                  ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: 8.0,
                          right: 8.0,
                          top: 10,
                        ),
                        child: MouseRegion(
                          onEnter: (event) {
                            focusNum.value = "3";
                          },
                          onExit: (event) {
                            focusNum.value = "0";
                          },
                          child: GestureDetector(
                            onTap: () {
                              Commons.headingText.value = "View Attendees";
                              widget.onScreenChange(const AttendeesByDate());
                            },
                            child: Obx(() {
                              return SizedBox(
                                width: MediaQuery.of(context).size.width / 3,
                                child: Card(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    side: const BorderSide(
                                      color: Color(MyColors.grayColor1),
                                    ),
                                  ),
                                  color: focusNum.value == "3"
                                      ? const Color(MyColors.themeColor)
                                      : const Color(MyColors.white),
                                  elevation: 0,
                                  child: Container(
                                    height:
                                        MediaQuery.of(context).size.height / 3,
                                    padding: const EdgeInsets.all(16),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: 32.0,
                                          ),
                                          child: Text(
                                            "View Attendees",
                                            style: TextStyle(
                                              fontFamily: 'Poppins',
                                              color: focusNum.value == "3"
                                                  ? const Color(MyColors.white)
                                                  : const Color(MyColors.grayColor1),
                                              fontSize: 20,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            right: 16.0,
                                          ),
                                          child: Card(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadiusGeometry.circular(
                                                    55,
                                                  ),
                                            ),
                                            elevation: 0,
                                            color: focusNum.value == "3"
                                                ? Colors.white
                                                : const Color(0xFFE9E9E9),
                                            child: focusNum.value == "3"
                                                ? Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                          10.0,
                                                        ),
                                                    child: SvgPicture.asset(
                                                      "lib/assets/icons/attendantbydatered.svg",
                                                      height: 29,
                                                      width: 29,
                                                    ),
                                                  )
                                                : Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                          10.0,
                                                        ),
                                                    child: SvgPicture.asset(
                                                      "lib/assets/icons/attendantbydategray.svg",
                                                      height: 29,
                                                      width: 29,
                                                    ),
                                                  ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }),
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
      ),
    );
  }
}
