import 'dart:ffi';

import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/views/screens/AddNewStudent.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW600.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Buttons/MainScreenCards.dart';
import 'package:fitness_force_desktop_app/views/screens/MainScreen.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class MemberSubScreen extends StatefulWidget {
  final Function(Widget) onScreenChange;
  const MemberSubScreen({super.key, required this.onScreenChange});

  @override
  State<MemberSubScreen> createState() => _MemberSubScreenState();
}

class _MemberSubScreenState extends State<MemberSubScreen> {
  RxBool onAddNewMember = false.obs;
  RxBool onViewMember = false.obs;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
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
                    // Add New Member card
                    Expanded(
                      child: MouseRegion(
                        onEnter: (event) {
                          onAddNewMember.value = true;
                        },
                        onExit: (event) {
                          onAddNewMember.value = false;
                        },
                        child: GestureDetector(
                          onTap: () {
                            widget.onScreenChange(
                              const AddNewStudent(option: "0"),
                            );
                          },
                          child: Obx(() {
                            return Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                                side: const BorderSide(
                                  color: Color(MyColors.grayUnFocus),
                                ),
                              ),
                              color: onAddNewMember.value
                                  ? const Color(MyColors.themeColor)
                                  : const Color(MyColors.white),
                              elevation: 0,
                              child: Container(
                                height: MediaQuery.of(context).size.height / 3,
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    onAddNewMember.value
                                        ? SvgPicture.asset(
                                            "lib/assets/icons/addNewMemberIconWhite.svg",
                                            height: 50,
                                            width: 50,
                                          )
                                        : SvgPicture.asset(
                                            "lib/assets/icons/addNewMemberIconGray.svg",
                                            height: 50,
                                            width: 50,
                                          ),
                                    const SizedBox(height: 12),
                                    Text(
                                      "Add New Member",
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        color: onAddNewMember.value
                                            ? const Color(MyColors.white)
                                            : const Color(MyColors.grayUnFocus),
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500,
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
                    const SizedBox(width: 16),
                    // View Members card
                    Expanded(
                      child: MouseRegion(
                        onEnter: (event) {
                          onViewMember.value = true;
                        },
                        onExit: (event) {
                          onViewMember.value = false;
                        },
                        child: GestureDetector(
                          onTap: () {
                            widget.onScreenChange(
                              const AddNewStudent(option: "1"),
                            );
                          },
                          child: Obx(() {
                            return Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                                side: const BorderSide(
                                  color: Color(MyColors.grayUnFocus),
                                ),
                              ),
                              color: onViewMember.value
                                  ? const Color(MyColors.themeColor)
                                  : const Color(MyColors.white),
                              elevation: 0,
                              child: Container(
                                height: MediaQuery.of(context).size.height / 3,
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    onViewMember.value
                                        ? SvgPicture.asset(
                                            "lib/assets/icons/ViewMembersIconWhite.svg",
                                            height: 50,
                                            width: 50,
                                          )
                                        : SvgPicture.asset(
                                            "lib/assets/icons/ViewMembersIconGray.svg",
                                            height: 50,
                                            width: 50,
                                          ),
                                    const SizedBox(height: 12),
                                    Text(
                                      "View Members",
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        color: onViewMember.value
                                            ? const Color(MyColors.white)
                                            : const Color(MyColors.grayUnFocus),
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500,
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
