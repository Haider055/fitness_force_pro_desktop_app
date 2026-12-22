import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/views/screens/AddTrainer.dart';
import 'package:fitness_force_desktop_app/views/screens/AllAdmins.dart';
import 'package:fitness_force_desktop_app/views/screens/AllTrainers.dart';
import 'package:fitness_force_desktop_app/views/screens/MakeSubAdmin.dart';
import 'package:fitness_force_desktop_app/views/screens/TrainerCollectedCommission.dart';
import 'package:fitness_force_desktop_app/views/screens/TrainerTotalCommission.dart';
import 'package:fitness_force_desktop_app/views/screens/UpdateSuperAdminPassword.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class AdminSubScreen extends StatefulWidget {
  final Function(Widget) onScreenChange;
  const AdminSubScreen({super.key, required this.onScreenChange});

  @override
  State<AdminSubScreen> createState() => _AdminSubScreenState();
}

class _AdminSubScreenState extends State<AdminSubScreen> {
  RxString focusNum = "0".obs;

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
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        _buildCard(
                          "1",
                          "Add New Admin",
                          "lib/assets/icons/addadmingray.svg",
                          null,
                          () {
                            Commons.headingText.value = "Add New Admin";
                            widget.onScreenChange(const MakeSubAdmin());
                          },
                        ),
                        _buildCard(
                          "2",
                          "All Admins",
                          "lib/assets/icons/alladminsred.svg",
                          "lib/assets/icons/allAdminsGray.png",
                          () {
                            Commons.headingText.value = "All Admins";
                            widget.onScreenChange(const AllAdmins());
                          },
                        ),
                        _buildCard(
                          "3",
                          "Update Super Admin Password",
                          "lib/assets/icons/updatesuperadminpasswordgray.svg",
                          null,
                          () {
                            Commons.headingText.value =
                                "Update Super Admin Password";
                            widget.onScreenChange(
                              const UpdateSuperAdminPassword(),
                            );
                          },
                        ),
                        _buildCard(
                          "4",
                          "Add New Trainer",
                          "lib/assets/icons/addadmingray.svg",
                          null,
                          () {
                            Commons.headingText.value = "Add Trainer";
                            widget.onScreenChange(const AddTrainer());
                          },
                        ),
                        _buildCard(
                          "5",
                          "View Trainers",
                          "lib/assets/icons/alladminsred.svg",
                          "lib/assets/icons/allAdminsGray.png",
                          () {
                            Commons.headingText.value = "Trainers";
                            widget.onScreenChange(const AllTrainers());
                          },
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        _buildCard(
                          "6",
                          "Trainer Total Commission",
                          "lib/assets/icons/alladminsred.svg",
                          "lib/assets/icons/allAdminsGray.png",
                          () {
                            Commons.headingText.value =
                                "Trainer Total Commission";
                            widget.onScreenChange(
                              const TrainerTotalCommission(),
                            );
                          },
                        ),
                        _buildCard(
                          "7",
                          "Trainer Collected Commission",
                          "lib/assets/icons/alladminsred.svg",
                          "lib/assets/icons/allAdminsGray.png",
                          () {
                            Commons.headingText.value =
                                "Trainer Collected Commission";
                            widget.onScreenChange(
                              const TrainerCollectedCommission(),
                            );
                          },
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 10.0),
                          child: SizedBox(height: 80),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 10.0),
                          child: SizedBox(height: 80),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 10.0),
                          child: SizedBox(height: 80),
                        ),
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

  // ✅ Single reusable card widget
  Widget _buildCard(
    String num,
    String title,
    String activeIcon, // svg shown when hovered
    String? inactiveIcon, // png shown when not hovered (null = use activeIcon)
    VoidCallback onTap,
  ) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, right: 8, top: 10),
      child: MouseRegion(
        onEnter: (_) => focusNum.value = num,
        onExit: (_) => focusNum.value = "0",
        child: GestureDetector(
          onTap: onTap,
          child: Obx(
            () => SizedBox(
              height: 80, // ✅ consistent height for all cards
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: const BorderSide(color: Color(MyColors.grayColor1)),
                ),
                color: focusNum.value == num
                    ? const Color(MyColors.themeColor)
                    : const Color(MyColors.white),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 32),
                        child: Text(
                          title,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            color: focusNum.value == num
                                ? const Color(MyColors.white)
                                : const Color(MyColors.grayColor1),
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 16),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(55),
                          ),
                          color: focusNum.value == num
                              ? Colors.white
                              : const Color(0xFFE9E9E9),
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: focusNum.value == num || inactiveIcon == null
                                ? SvgPicture.asset(
                                    activeIcon,
                                    height: 28,
                                    width: 28,
                                  )
                                : Image.asset(
                                    inactiveIcon,
                                    width: 28,
                                    height: 28,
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
      ),
    );
  }
}
