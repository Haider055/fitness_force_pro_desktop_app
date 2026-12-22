import 'dart:convert';

import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/views/screens/AddExpenceScreen.dart';
import 'package:fitness_force_desktop_app/views/screens/AddExtraService.dart';
import 'package:fitness_force_desktop_app/views/screens/AddInventory.dart';
import 'package:fitness_force_desktop_app/views/screens/AddProductSale.dart';
import 'package:fitness_force_desktop_app/views/screens/AssignServiceToMember.dart';
import 'package:fitness_force_desktop_app/views/screens/ProfitLossScreen.dart';
import 'package:fitness_force_desktop_app/views/screens/ViewExpences.dart';
import 'package:fitness_force_desktop_app/views/screens/ViewExtraServicesMembersList.dart';
import 'package:fitness_force_desktop_app/views/screens/ViewInventory.dart';
import 'package:fitness_force_desktop_app/views/screens/ViewSalesByMonth.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Buttons/MainScreenCards.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class ExtraServicesSubScreen extends StatefulWidget {
  final Function(Widget) onScreenChange;
  const ExtraServicesSubScreen({super.key, required this.onScreenChange});

  @override
  State<ExtraServicesSubScreen> createState() => _ExtraServicesSubScreenState();
}

class _ExtraServicesSubScreenState extends State<ExtraServicesSubScreen> {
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
                    Commons.admin.type! == "1"
                        ? Padding(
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
                                  Commons.headingText.value =
                                      "Add Extra Service";
                                  widget.onScreenChange(
                                    const AddExtraService(),
                                  );
                                },
                                child: Obx(() {
                                  return SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width / 3,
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
                                      child: Container(
                                        height:
                                            MediaQuery.of(context).size.height /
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
                                                "Add Extra Service",
                                                style: TextStyle(
                                                  fontFamily: 'Poppins',
                                                  color: focusNum.value == "1"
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
                                                color: focusNum.value == "1"
                                                    ? Colors.white
                                                    : const Color(0xFFE9E9E9),
                                                child: focusNum.value == "1"
                                                    ? Padding(
                                                        padding:
                                                            const EdgeInsets.all(
                                                              10.0,
                                                            ),
                                                        child: Image.asset(
                                                          "lib/assets/icons/addInventoryred.png",
                                                        ),
                                                      )
                                                    : Padding(
                                                        padding:
                                                            const EdgeInsets.all(
                                                              10.0,
                                                            ),
                                                        child: Image.asset(
                                                          "lib/assets/icons/addinventoryGray.png",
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
                          )
                        : SizedBox(),
                    Padding(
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
                            Commons.headingText.value =
                                "Assign Service to Member";
                            widget.onScreenChange(
                              const AssignServiceToMember(),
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
                                color: focusNum.value == "3"
                                    ? const Color(MyColors.themeColor)
                                    : const Color(MyColors.white),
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
                                          "Assign Service to Member",
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            color: focusNum.value == "3"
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
                                          color: focusNum.value == "3"
                                              ? Colors.white
                                              : const Color(0xFFE9E9E9),
                                          child: focusNum.value == "3"
                                              ? Padding(
                                                  padding: const EdgeInsets.all(
                                                    10.0,
                                                  ),
                                                  child: Image.asset(
                                                    "lib/assets/icons/addInventoryred.png",
                                                  ),
                                                )
                                              : Padding(
                                                  padding: const EdgeInsets.all(
                                                    10.0,
                                                  ),
                                                  child: Image.asset(
                                                    "lib/assets/icons/addinventoryGray.png",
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
                    Padding(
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
                            Commons.headingText.value = "View Members";
                            widget.onScreenChange(
                              const ViewExtraServicesMembersList(),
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
                                color: focusNum.value == "4"
                                    ? const Color(MyColors.themeColor)
                                    : const Color(MyColors.white),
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
                                          "View Members",
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            color: focusNum.value == "4"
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
                                          color: focusNum.value == "4"
                                              ? Colors.white
                                              : const Color(0xFFE9E9E9),
                                          child: focusNum.value == "4"
                                              ? Padding(
                                                  padding: const EdgeInsets.all(
                                                    10.0,
                                                  ),
                                                  child: Image.asset(
                                                    "lib/assets/icons/viewinventory.png",
                                                  ),
                                                )
                                              : Padding(
                                                  padding: const EdgeInsets.all(
                                                    10.0,
                                                  ),
                                                  child: Image.asset(
                                                    "lib/assets/icons/viewinventory.png",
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
