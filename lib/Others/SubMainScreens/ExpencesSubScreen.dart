import 'dart:convert';

import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/views/screens/AddExpenceScreen.dart';
import 'package:fitness_force_desktop_app/views/screens/AddProductSale.dart';
import 'package:fitness_force_desktop_app/views/screens/ProfitLossScreen.dart';
import 'package:fitness_force_desktop_app/views/screens/ViewExpences.dart';
import 'package:fitness_force_desktop_app/views/screens/ViewSalesByMonth.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Buttons/MainScreenCards.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class ExpencesSubScreen extends StatefulWidget {
  final Function(Widget) onScreenChange;
  const ExpencesSubScreen({super.key, required this.onScreenChange});

  @override
  State<ExpencesSubScreen> createState() => _ExpencesSubScreenState();
}

class _ExpencesSubScreenState extends State<ExpencesSubScreen> {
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
                              Commons.headingText.value = "Add Product Sale";
                              widget.onScreenChange(const AddProductSale());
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
                                            "Add Product Sale",
                                            style: TextStyle(
                                              fontFamily: 'Poppins',
                                              color: focusNum.value == "1"
                                                  ? const Color(MyColors.white)
                                                  : const Color(
                                                      MyColors.grayColor1,
                                                    ),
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
                                                          4.0,
                                                        ),
                                                    child: Image.asset(
                                                      "lib/assets/icons/addproductsalered.png",
                                                      width: 36,
                                                      height: 36,
                                                    ),
                                                  )
                                                : Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                          4.0,
                                                        ),
                                                    child: Image.asset(
                                                      "lib/assets/icons/addproductsale.png",
                                                      width: 36,
                                                      height: 36,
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
                    Commons.admin.type == "1"
                        ? Expanded(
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
                                    Commons.headingText.value = "View Sales";
                                    widget.onScreenChange(
                                      const ViewSalesByMonth(),
                                    );
                                  },
                                  child: Obx(() {
                                    return SizedBox(
                                      width:
                                          MediaQuery.of(context).size.width / 3,
                                      height: 100,
                                      child: Card(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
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
                                              MediaQuery.of(
                                                context,
                                              ).size.height /
                                              3,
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
                                                  "View Sales",
                                                  style: TextStyle(
                                                    fontFamily: 'Poppins',
                                                    color: focusNum.value == "2"
                                                        ? const Color(
                                                            MyColors.white,
                                                          )
                                                        : const Color(
                                                            MyColors.grayColor1,
                                                          ),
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
                                                                4.0,
                                                              ),
                                                          child: Image.asset(
                                                            "lib/assets/icons/viewproductsalered.png",
                                                            width: 42,
                                                            height: 42,
                                                          ),
                                                        )
                                                      : Padding(
                                                          padding:
                                                              const EdgeInsets.all(
                                                                4.0,
                                                              ),
                                                          child: Image.asset(
                                                            "lib/assets/icons/viewproductsale.png",
                                                            width: 42,
                                                            height: 42,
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
                          )
                        : Expanded(
                            child: Container(
                              height: MediaQuery.of(context).size.height / 3,
                            ),
                          ),
                    Commons.admin.type == "1"
                        ? Expanded(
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
                                    Commons.headingText.value = "Add Expence";
                                    widget.onScreenChange(
                                      const AddExpenceScreen(),
                                    );
                                  },
                                  child: Obx(() {
                                    return SizedBox(
                                      width:
                                          MediaQuery.of(context).size.width / 3,
                                      height: 100,
                                      child: Card(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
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
                                              MediaQuery.of(
                                                context,
                                              ).size.height /
                                              3,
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
                                                  "Add Expence",
                                                  style: TextStyle(
                                                    fontFamily: 'Poppins',
                                                    color: focusNum.value == "3"
                                                        ? const Color(
                                                            MyColors.white,
                                                          )
                                                        : const Color(
                                                            MyColors.grayColor1,
                                                          ),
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
                                                            "lib/assets/icons/addexpencered.svg",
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
                                                            "lib/assets/icons/addexpencegray.svg",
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
                          )
                        : Expanded(
                            child: Container(
                              height: MediaQuery.of(context).size.height / 3,
                            ),
                          ),
                    Commons.admin.type == "1"
                        ? Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(
                                left: 8.0,
                                right: 8.0,
                                top: 10,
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
                                    Commons.headingText.value = "View Expences";
                                    widget.onScreenChange(const ViewExpences());
                                  },
                                  child: Obx(() {
                                    return SizedBox(
                                      width:
                                          MediaQuery.of(context).size.width / 3,
                                      height: 100,
                                      child: Card(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          side: const BorderSide(
                                            color: Color(MyColors.grayColor1),
                                          ),
                                        ),
                                        color: focusNum.value == "4"
                                            ? const Color(MyColors.themeColor)
                                            : const Color(MyColors.white),
                                        elevation: 0,
                                        child: Container(
                                          height:
                                              MediaQuery.of(
                                                context,
                                              ).size.height /
                                              3,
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
                                                  "View Expences",
                                                  style: TextStyle(
                                                    fontFamily: 'Poppins',
                                                    color: focusNum.value == "4"
                                                        ? const Color(
                                                            MyColors.white,
                                                          )
                                                        : const Color(
                                                            MyColors.grayColor1,
                                                          ),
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
                                                  color: focusNum.value == "4"
                                                      ? Colors.white
                                                      : const Color(0xFFE9E9E9),
                                                  child: focusNum.value == "4"
                                                      ? Padding(
                                                          padding:
                                                              const EdgeInsets.all(
                                                                10.0,
                                                              ),
                                                          child: SvgPicture.asset(
                                                            "lib/assets/icons/viewexpencered.svg",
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
                                                            "lib/assets/icons/viewexpencegray.svg",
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
                          )
                        : Expanded(
                            child: Container(
                              height: MediaQuery.of(context).size.height / 3,
                            ),
                          ),
                    Commons.admin.type == "1"
                        ? Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(
                                left: 8.0,
                                right: 8.0,
                                top: 10,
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
                                        "Monthly Statistics";
                                    widget.onScreenChange(
                                      const ProfitLossScreen(),
                                    );
                                  },
                                  child: Obx(() {
                                    return SizedBox(
                                      width:
                                          MediaQuery.of(context).size.width / 3,
                                      child: Card(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                          side: const BorderSide(
                                            color: Color(MyColors.grayColor1),
                                          ),
                                        ),
                                        color: focusNum.value == "5"
                                            ? const Color(MyColors.themeColor)
                                            : const Color(MyColors.white),
                                        elevation: 0,
                                        child: Container(
                                          height:
                                              MediaQuery.of(
                                                context,
                                              ).size.height /
                                              3,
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
                                                  "Monthly Statistics",
                                                  style: TextStyle(
                                                    fontFamily: 'Poppins',
                                                    color: focusNum.value == "5"
                                                        ? const Color(
                                                            MyColors.white,
                                                          )
                                                        : const Color(
                                                            MyColors.grayColor1,
                                                          ),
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
                                                  color: focusNum.value == "5"
                                                      ? Colors.white
                                                      : const Color(0xFFE9E9E9),
                                                  child: focusNum.value == "5"
                                                      ? Padding(
                                                          padding:
                                                              const EdgeInsets.all(
                                                                10.0,
                                                              ),
                                                          child: SvgPicture.asset(
                                                            "lib/assets/icons/viewprofilechartred.svg",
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
                                                            "lib/assets/icons/viewprofilechartgray.svg",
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
                          )
                        : Expanded(
                            child: Container(
                              height: MediaQuery.of(context).size.height / 3,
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
