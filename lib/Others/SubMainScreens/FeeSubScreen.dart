import 'dart:convert';

import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/models/Pending.dart';
import 'package:fitness_force_desktop_app/views/screens/AddFeeRecord.dart';
import 'package:fitness_force_desktop_app/views/screens/AdminLoginScreen.dart';
import 'package:fitness_force_desktop_app/views/screens/CheckFeeRecords.dart';
import 'package:fitness_force_desktop_app/views/screens/ClearPendingDueFeeRecords.dart';
import 'package:fitness_force_desktop_app/views/screens/DailyCollectedFeeRecord.dart';
import 'package:fitness_force_desktop_app/views/screens/MonthlyCollectedFeeRecords.dart';
import 'package:fitness_force_desktop_app/views/screens/PendingDueFeeRecords.dart';
import 'package:fitness_force_desktop_app/views/screens/ResetGymFee.dart';
import 'package:fitness_force_desktop_app/views/screens/ShowPendingFee.dart';
import 'package:fitness_force_desktop_app/views/screens/OverdueMonthsScreen.dart';
import 'package:fitness_force_desktop_app/views/screens/TodayFeePayingStudents.dart';
import 'package:fitness_force_desktop_app/views/screens/UpdateComingFeeDate.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Buttons/MainScreenCards.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class FeeSubScreen extends StatefulWidget {
  final Function(Widget) onScreenChange;
  const FeeSubScreen({super.key, required this.onScreenChange});

  @override
  State<FeeSubScreen> createState() => _FeeSubScreenState();
}

class _FeeSubScreenState extends State<FeeSubScreen> {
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
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 5,
                    child: Column(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Padding(
                            padding: const EdgeInsets.only(
                              top: 3,
                              left: 20.0,
                              right: 20,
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
                                  Commons.headingText.value = "Add Fee Record";
                                  widget.onScreenChange(const AddFeeRecord());
                                },
                                child: Obx(() {
                                  return SizedBox(
                                    width: double.maxFinite,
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
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Expanded(
                                            flex: 7,
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                left: 32.0,
                                              ),
                                              child: Text(
                                                "Add Fee Record",
                                                style: TextStyle(
                                                  fontFamily: 'Poppins',
                                                  color: focusNum.value == "1"
                                                      ? const Color(
                                                          MyColors.white,
                                                        )
                                                      : const Color(
                                                          MyColors.grayColor1,
                                                        ),
                                                  fontSize: 18.5,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 3,
                                            child: focusNum.value == "1"
                                                ? SvgPicture.asset(
                                                    "lib/assets/icons/forwardCircleIconWhite.svg",
                                                    height: 42,
                                                    width: 42,
                                                  )
                                                : SvgPicture.asset(
                                                    "lib/assets/icons/forwardCircleIconGary.svg",
                                                    height: 42,
                                                    width: 42,
                                                  ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ),
                          ),
                        ),
                        // View Members card
                        Expanded(
                          flex: 2,
                          child: Padding(
                            padding: const EdgeInsets.only(
                              top: 3,
                              left: 20.0,
                              right: 20,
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
                                  Commons.headingText.value = "Fee Records";
                                  widget.onScreenChange(
                                    const CheckFeeRecords(),
                                  );
                                },
                                child: Obx(() {
                                  return SizedBox(
                                    width: double.maxFinite,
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
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Expanded(
                                            flex: 7,
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                left: 32.0,
                                              ),
                                              child: Text(
                                                "Member Fee Records",
                                                style: TextStyle(
                                                  fontFamily: 'Poppins',
                                                  color: focusNum.value == "2"
                                                      ? const Color(
                                                          MyColors.white,
                                                        )
                                                      : const Color(
                                                          MyColors.grayColor1,
                                                        ),
                                                  fontSize: 18.5,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 3,
                                            child: focusNum.value == "2"
                                                ? SvgPicture.asset(
                                                    "lib/assets/icons/forwardCircleIconWhite.svg",
                                                    height: 42,
                                                    width: 42,
                                                  )
                                                : SvgPicture.asset(
                                                    "lib/assets/icons/forwardCircleIconGary.svg",
                                                    height: 42,
                                                    width: 42,
                                                  ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Padding(
                            padding: const EdgeInsets.only(
                              top: 3,
                              left: 20.0,
                              right: 20,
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
                                  Commons.headingText.value =
                                      "Track Monthly Fee";
                                  widget.onScreenChange(const Showpendingfee());
                                },
                                child: Obx(() {
                                  return SizedBox(
                                    width: double.maxFinite,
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
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Expanded(
                                            flex: 7,
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                left: 32.0,
                                              ),
                                              child: Text(
                                                "Track Monthly Fee",
                                                style: TextStyle(
                                                  fontFamily: 'Poppins',
                                                  color: focusNum.value == "3"
                                                      ? const Color(
                                                          MyColors.white,
                                                        )
                                                      : const Color(
                                                          MyColors.grayColor1,
                                                        ),
                                                  fontSize: 18.5,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 3,
                                            child: focusNum.value == "3"
                                                ? SvgPicture.asset(
                                                    "lib/assets/icons/forwardCircleIconWhite.svg",
                                                    height: 42,
                                                    width: 42,
                                                  )
                                                : SvgPicture.asset(
                                                    "lib/assets/icons/forwardCircleIconGary.svg",
                                                    height: 42,
                                                    width: 42,
                                                  ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ),
                          ),
                        ),
                        Commons.admin.type! == "1"
                            ? Expanded(
                                flex: 2,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    top: 3,
                                    left: 20.0,
                                    right: 20,
                                  ),
                                  child: MouseRegion(
                                    onEnter: (event) {
                                      focusNum.value = "4";
                                    },
                                    onExit: (event) {
                                      focusNum.value = "0";
                                    },
                                    child: GestureDetector(
                                      onTap: () {
                                        Commons.headingText.value =
                                            "Daily Collected Fee";
                                        widget.onScreenChange(
                                          const DailyCollectedFeeRecord(),
                                        );
                                      },
                                      child: Obx(() {
                                        return SizedBox(
                                          width: double.maxFinite,
                                          child: Card(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              side: const BorderSide(
                                                color: Color(
                                                  MyColors.grayColor1,
                                                ),
                                              ),
                                            ),
                                            color: focusNum.value == "4"
                                                ? const Color(
                                                    MyColors.themeColor,
                                                  )
                                                : const Color(MyColors.white),
                                            elevation: 0,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Expanded(
                                                  flex: 7,
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                          left: 32.0,
                                                        ),
                                                    child: Text(
                                                      "Daily collected Fee",
                                                      style: TextStyle(
                                                        fontFamily: 'Poppins',
                                                        color:
                                                            focusNum.value ==
                                                                "4"
                                                            ? const Color(
                                                                MyColors.white,
                                                              )
                                                            : const Color(
                                                                MyColors
                                                                    .grayColor1,
                                                              ),
                                                        fontSize: 18.5,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 3,
                                                  child: focusNum.value == "4"
                                                      ? SvgPicture.asset(
                                                          "lib/assets/icons/forwardCircleIconWhite.svg",
                                                          height: 42,
                                                          width: 42,
                                                        )
                                                      : SvgPicture.asset(
                                                          "lib/assets/icons/forwardCircleIconGary.svg",
                                                          height: 42,
                                                          width: 42,
                                                        ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      }),
                                    ),
                                  ),
                                ),
                              )
                            : Expanded(child: Container()),
                        Commons.admin.type! == "1"
                            ? Expanded(
                                flex: 2,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    top: 3,
                                    left: 20.0,
                                    right: 20,
                                  ),
                                  child: MouseRegion(
                                    onEnter: (event) {
                                      focusNum.value = "5";
                                    },
                                    onExit: (event) {
                                      focusNum.value = "0";
                                    },
                                    child: GestureDetector(
                                      onTap: () {
                                        Commons.headingText.value =
                                            "Monthly Collected Fee";
                                        widget.onScreenChange(
                                          const MonthlyCollectedFeeRecords(),
                                        );
                                      },
                                      child: Obx(() {
                                        return SizedBox(
                                          width: double.maxFinite,
                                          child: Card(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              side: const BorderSide(
                                                color: Color(
                                                  MyColors.grayColor1,
                                                ),
                                              ),
                                            ),
                                            color: focusNum.value == "5"
                                                ? const Color(
                                                    MyColors.themeColor,
                                                  )
                                                : const Color(MyColors.white),
                                            elevation: 0,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Expanded(
                                                  flex: 7,
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                          left: 32.0,
                                                        ),
                                                    child: Text(
                                                      "Monthly collected Fee",
                                                      style: TextStyle(
                                                        fontFamily: 'Poppins',
                                                        color:
                                                            focusNum.value ==
                                                                "5"
                                                            ? const Color(
                                                                MyColors.white,
                                                              )
                                                            : const Color(
                                                                MyColors
                                                                    .grayColor1,
                                                              ),
                                                        fontSize: 18.5,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 3,
                                                  child: focusNum.value == "5"
                                                      ? SvgPicture.asset(
                                                          "lib/assets/icons/forwardCircleIconWhite.svg",
                                                          height: 42,
                                                          width: 42,
                                                        )
                                                      : SvgPicture.asset(
                                                          "lib/assets/icons/forwardCircleIconGary.svg",
                                                          height: 42,
                                                          width: 42,
                                                        ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      }),
                                    ),
                                  ),
                                ),
                              )
                            : Expanded(child: Container()),
                        Commons.admin.type! == "1"
                            ? Expanded(
                                flex: 2,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    top: 3,
                                    left: 20.0,
                                    right: 20,
                                  ),
                                  child: MouseRegion(
                                    onEnter: (event) {
                                      focusNum.value = "11";
                                    },
                                    onExit: (event) {
                                      focusNum.value = "0";
                                    },
                                    child: GestureDetector(
                                      onTap: () {
                                        Commons.headingText.value =
                                            "Overdue Months";
                                        widget.onScreenChange(
                                          const OverdueMonthsScreen(),
                                        );
                                      },
                                      child: Obx(() {
                                        return SizedBox(
                                          width: double.maxFinite,
                                          child: Card(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              side: const BorderSide(
                                                color: Color(
                                                  MyColors.grayColor1,
                                                ),
                                              ),
                                            ),
                                            color: focusNum.value == "11"
                                                ? const Color(
                                                    MyColors.themeColor,
                                                  )
                                                : const Color(MyColors.white),
                                            elevation: 0,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Expanded(
                                                  flex: 7,
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                          left: 32.0,
                                                        ),
                                                    child: Text(
                                                      "Overdue Months",
                                                      style: TextStyle(
                                                        fontFamily: 'Poppins',
                                                        color:
                                                            focusNum.value ==
                                                                "11"
                                                            ? const Color(
                                                                MyColors.white,
                                                              )
                                                            : const Color(
                                                                MyColors
                                                                    .grayColor1,
                                                              ),
                                                        fontSize: 18.5,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 3,
                                                  child: focusNum.value == "11"
                                                      ? SvgPicture.asset(
                                                          "lib/assets/icons/forwardCircleIconWhite.svg",
                                                          height: 42,
                                                          width: 42,
                                                        )
                                                      : SvgPicture.asset(
                                                          "lib/assets/icons/forwardCircleIconGary.svg",
                                                          height: 42,
                                                          width: 42,
                                                        ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      }),
                                    ),
                                  ),
                                ),
                              )
                            : Expanded(child: Container()),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 5,
                    child: Column(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Padding(
                            padding: const EdgeInsets.only(
                              top: 3,
                              left: 20.0,
                              right: 20,
                            ),
                            child: MouseRegion(
                              onEnter: (event) {
                                focusNum.value = "6";
                              },
                              onExit: (event) {
                                focusNum.value = "0";
                              },
                              child: GestureDetector(
                                onTap: () {
                                  Commons.headingText.value =
                                      "Today Fee Payers";
                                  widget.onScreenChange(
                                    const TodayFeePayingStudents(),
                                  );
                                },
                                child: Obx(() {
                                  return SizedBox(
                                    width: double.maxFinite,
                                    child: Card(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                        side: const BorderSide(
                                          color: Color(MyColors.grayColor1),
                                        ),
                                      ),
                                      color: focusNum.value == "6"
                                          ? const Color(MyColors.themeColor)
                                          : const Color(MyColors.white),
                                      elevation: 0,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Expanded(
                                            flex: 7,
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                left: 32.0,
                                              ),
                                              child: Text(
                                                "Today Fee payer",
                                                style: TextStyle(
                                                  fontFamily: 'Poppins',
                                                  color: focusNum.value == "6"
                                                      ? const Color(
                                                          MyColors.white,
                                                        )
                                                      : const Color(
                                                          MyColors.grayColor1,
                                                        ),
                                                  fontSize: 18.5,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 3,
                                            child: focusNum.value == "6"
                                                ? SvgPicture.asset(
                                                    "lib/assets/icons/forwardCircleIconWhite.svg",
                                                    height: 42,
                                                    width: 42,
                                                  )
                                                : SvgPicture.asset(
                                                    "lib/assets/icons/forwardCircleIconGary.svg",
                                                    height: 42,
                                                    width: 42,
                                                  ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Padding(
                            padding: const EdgeInsets.only(
                              top: 3,
                              left: 20.0,
                              right: 20,
                            ),
                            child: MouseRegion(
                              onEnter: (event) {
                                focusNum.value = "7";
                              },
                              onExit: (event) {
                                focusNum.value = "0";
                              },
                              child: GestureDetector(
                                onTap: () {
                                  Commons.headingText.value =
                                      "Pending Dues Records";
                                  widget.onScreenChange(
                                    const PendingDueFeeRecords(),
                                  );
                                },
                                child: Obx(() {
                                  return SizedBox(
                                    width: double.maxFinite,
                                    child: Card(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                        side: const BorderSide(
                                          color: Color(MyColors.grayColor1),
                                        ),
                                      ),
                                      color: focusNum.value == "7"
                                          ? const Color(MyColors.themeColor)
                                          : const Color(MyColors.white),
                                      elevation: 0,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Expanded(
                                            flex: 7,
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                left: 32.0,
                                              ),
                                              child: Text(
                                                "Pending Dues Records",
                                                style: TextStyle(
                                                  fontFamily: 'Poppins',
                                                  color: focusNum.value == "7"
                                                      ? const Color(
                                                          MyColors.white,
                                                        )
                                                      : const Color(
                                                          MyColors.grayColor1,
                                                        ),
                                                  fontSize: 18.5,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 3,
                                            child: focusNum.value == "7"
                                                ? SvgPicture.asset(
                                                    "lib/assets/icons/forwardCircleIconWhite.svg",
                                                    height: 42,
                                                    width: 42,
                                                  )
                                                : SvgPicture.asset(
                                                    "lib/assets/icons/forwardCircleIconGary.svg",
                                                    height: 42,
                                                    width: 42,
                                                  ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ),
                          ),
                        ),
                        Commons.admin.type! == "1"
                            ? Expanded(
                                flex: 2,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    top: 3,
                                    left: 20.0,
                                    right: 20,
                                  ),
                                  child: MouseRegion(
                                    onEnter: (event) {
                                      focusNum.value = "8";
                                    },
                                    onExit: (event) {
                                      focusNum.value = "0";
                                    },
                                    child: GestureDetector(
                                      onTap: () {
                                        Commons.headingText.value =
                                            "Cleared Dues Records";
                                        widget.onScreenChange(
                                          const ClearPendingDueFeeRecords(),
                                        );
                                      },
                                      child: Obx(() {
                                        return SizedBox(
                                          width: double.maxFinite,
                                          child: Card(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              side: const BorderSide(
                                                color: Color(
                                                  MyColors.grayColor1,
                                                ),
                                              ),
                                            ),
                                            color: focusNum.value == "8"
                                                ? const Color(
                                                    MyColors.themeColor,
                                                  )
                                                : const Color(MyColors.white),
                                            elevation: 0,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              children: [
                                                Expanded(
                                                  flex: 7,
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                          left: 32.0,
                                                        ),
                                                    child: Text(
                                                      "Cleared Dues Records",
                                                      style: TextStyle(
                                                        fontFamily: 'Poppins',
                                                        color:
                                                            focusNum.value ==
                                                                "8"
                                                            ? const Color(
                                                                MyColors.white,
                                                              )
                                                            : const Color(
                                                                MyColors
                                                                    .grayColor1,
                                                              ),
                                                        fontSize: 18.5,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 3,
                                                  child: focusNum.value == "8"
                                                      ? SvgPicture.asset(
                                                          "lib/assets/icons/forwardCircleIconWhite.svg",
                                                          height: 42,
                                                          width: 42,
                                                        )
                                                      : SvgPicture.asset(
                                                          "lib/assets/icons/forwardCircleIconGary.svg",
                                                          height: 42,
                                                          width: 42,
                                                        ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      }),
                                    ),
                                  ),
                                ),
                              )
                            : Expanded(child: Container()),
                        Commons.admin.type! == "1"
                            ? Expanded(
                                flex: 2,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    top: 3,
                                    left: 20.0,
                                    right: 20,
                                  ),
                                  child: MouseRegion(
                                    onEnter: (event) {
                                      focusNum.value = "9";
                                    },
                                    onExit: (event) {
                                      focusNum.value = "0";
                                    },
                                    child: GestureDetector(
                                      onTap: () {
                                        Commons.headingText.value =
                                            "Update Next Fee Date";
                                        widget.onScreenChange(
                                          const UpdateComingFeeDate(),
                                        );
                                      },
                                      child: Obx(() {
                                        return SizedBox(
                                          width: double.maxFinite,
                                          child: Card(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              side: const BorderSide(
                                                color: Color(
                                                  MyColors.grayColor1,
                                                ),
                                              ),
                                            ),
                                            color: focusNum.value == "9"
                                                ? const Color(
                                                    MyColors.themeColor,
                                                  )
                                                : const Color(MyColors.white),
                                            elevation: 0,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              children: [
                                                Expanded(
                                                  flex: 7,
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                          left: 32.0,
                                                        ),
                                                    child: Text(
                                                      "Update Next Fee Date",
                                                      style: TextStyle(
                                                        fontFamily: 'Poppins',
                                                        color:
                                                            focusNum.value ==
                                                                "9"
                                                            ? const Color(
                                                                MyColors.white,
                                                              )
                                                            : const Color(
                                                                MyColors
                                                                    .grayColor1,
                                                              ),
                                                        fontSize: 18.5,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 3,
                                                  child: focusNum.value == "9"
                                                      ? SvgPicture.asset(
                                                          "lib/assets/icons/forwardCircleIconWhite.svg",
                                                          height: 42,
                                                          width: 42,
                                                        )
                                                      : SvgPicture.asset(
                                                          "lib/assets/icons/forwardCircleIconGary.svg",
                                                          height: 42,
                                                          width: 42,
                                                        ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      }),
                                    ),
                                  ),
                                ),
                              )
                            : Expanded(child: Container()),
                        Commons.admin.type! == "1"
                            ? Expanded(
                                flex: 2,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    top: 3,
                                    left: 20.0,
                                    right: 20,
                                  ),
                                  child: MouseRegion(
                                    onEnter: (event) {
                                      focusNum.value = "10";
                                    },
                                    onExit: (event) {
                                      focusNum.value = "0";
                                    },
                                    child: GestureDetector(
                                      onTap: () {
                                        Commons.headingText.value =
                                            "Update Fee";
                                        widget.onScreenChange(
                                          const ResetGymFee(),
                                        );
                                      },
                                      child: Obx(() {
                                        return SizedBox(
                                          width: double.maxFinite,
                                          child: Card(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              side: const BorderSide(
                                                color: Color(
                                                  MyColors.grayColor1,
                                                ),
                                              ),
                                            ),
                                            color: focusNum.value == "10"
                                                ? const Color(
                                                    MyColors.themeColor,
                                                  )
                                                : const Color(MyColors.white),
                                            elevation: 0,
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  flex: 7,
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                          left: 32.0,
                                                        ),
                                                    child: Text(
                                                      "Update Fee",
                                                      style: TextStyle(
                                                        fontFamily: 'Poppins',
                                                        color:
                                                            focusNum.value ==
                                                                "10"
                                                            ? const Color(
                                                                MyColors.white,
                                                              )
                                                            : const Color(
                                                                MyColors
                                                                    .grayColor1,
                                                              ),
                                                        fontSize: 18.5,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 3,
                                                  child: focusNum.value == "10"
                                                      ? SvgPicture.asset(
                                                          "lib/assets/icons/forwardCircleIconWhite.svg",
                                                          height: 42,
                                                          width: 42,
                                                        )
                                                      : SvgPicture.asset(
                                                          "lib/assets/icons/forwardCircleIconGary.svg",
                                                          height: 42,
                                                          width: 42,
                                                        ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      }),
                                    ),
                                  ),
                                ),
                              )
                            : Expanded(child: Container()),
                        Expanded(flex: 2, child: Container()),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
