import 'package:fitness_force_desktop_app/Others/SubMainScreens/MemberSubScreen.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/SubMainScreens/AdminSubScreen.dart';
import 'package:fitness_force_desktop_app/Others/SubMainScreens/AttendanceSubScreen.dart';
import 'package:fitness_force_desktop_app/Others/SubMainScreens/FeeSubScreen.dart';
import 'package:fitness_force_desktop_app/Others/SubMainScreens/ProductSubScreen.dart';
import 'package:fitness_force_desktop_app/views/screens/AddExpenceScreen.dart';
import 'package:fitness_force_desktop_app/views/screens/AddFeeRecord.dart';
import 'package:fitness_force_desktop_app/views/screens/AddNewStudent.dart';
import 'package:fitness_force_desktop_app/views/screens/AddProductScreen.dart';
import 'package:fitness_force_desktop_app/views/screens/AllAdmins.dart';
import 'package:fitness_force_desktop_app/views/screens/AllStudents.dart';
import 'package:fitness_force_desktop_app/views/screens/AttendanceScreen.dart';
import 'package:fitness_force_desktop_app/views/screens/AttendeesByDate.dart';
import 'package:fitness_force_desktop_app/views/screens/CheckFeeRecords.dart';
import 'package:fitness_force_desktop_app/views/screens/DailyCollectedFeeRecord.dart';
import 'package:fitness_force_desktop_app/views/screens/MakeSubAdmin.dart';
import 'package:fitness_force_desktop_app/views/screens/MarkStudentAttendance.dart';
import 'package:fitness_force_desktop_app/views/screens/MyProducts.dart';
import 'package:fitness_force_desktop_app/views/screens/Notifications.dart';
import 'package:fitness_force_desktop_app/views/screens/PendingDueFeeRecords.dart';
import 'package:fitness_force_desktop_app/views/screens/ProfitLossScreen.dart';
import 'package:fitness_force_desktop_app/views/screens/ResetGymFee.dart';
import 'package:fitness_force_desktop_app/views/screens/ShowPendingFee.dart';
import 'package:fitness_force_desktop_app/views/screens/TodayFeePayingStudents.dart';
import 'package:fitness_force_desktop_app/views/screens/UpdateComingFeeDate.dart';
import 'package:fitness_force_desktop_app/views/screens/UpdateSuperAdminPassword.dart';
import 'package:fitness_force_desktop_app/views/screens/ViewExpences.dart';
import 'package:get/get.dart';

class MainScreenCards extends StatelessWidget {
  String cardName;
  bool isMainScreen;
  MainScreenCards({
    super.key,
    required this.cardName,
    required this.isMainScreen,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width / 3,
      child: Card(
        elevation: 12.0,
        color: const Color(MyColors.themeBlueColor),
        child: InkWell(
          splashColor: Colors.black54,
          onTap: () {
            if (isMainScreen) {
              if (cardName == "Members") {
                // Get.to(
                //   () => const MemberSubScreen(onScreenChange:),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "Fee") {
                // Get.to(
                //   () => const FeeSubScreen(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "Attendance") {
                // Get.to(
                //   () => const AttendanceSubScreen(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "Admin") {
                // Get.to(
                //   () => const AdminSubScreen(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "Products") {
                // Get.to(
                //   () => const ProductSubScreen(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName.contains("Notifications")) {
                // Get.to(
                //   () => const Notifications(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              }
            } else {
              if (cardName == "Members") {
                // Get.to(
                //   () => const AllStudents(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "Add New Member") {
                // Get.to(
                //   () => const AddNewStudent(option: "0"),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "Add Fee Record") {
                // Get.to(
                //   () => const AddFeeRecord(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "Member Fee Records") {
                // Get.to(
                //   () => const CheckFeeRecords(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "Monthly Fee Record") {
                // Get.to(
                //   () => const Showpendingfee(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "Mark Attendance") {
                // Get.to(
                //   () => const MarkStudentAttendance(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "Update Fee") {
                // Get.to(
                //   () => const ResetGymFee(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "Daily Collected Fee") {
                // Get.to(
                //   () => const DailyCollectedFeeRecord(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "Monthly Collected Fee") {
                // Get.to(
                //   () => const MonthlyCollectedFeeRecord(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "Add Admin") {
                // Get.to(
                //   () => const MakeSubAdmin(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "All Admins") {
                // Get.to(
                //   () => const AllAdmins(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "Attendance Records") {
                // Get.to(
                //   () => const AttendanceScreen(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "Add Product") {
                // Get.to(
                //   () => const AddProductScreen(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "My Products") {
                // Get.to(
                //   () => const MyProducts(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "Pending Dues") {
                // Get.to(
                //   () => const PendingDueFeeRecords(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "Update Next Fee Date") {
                // Get.to(
                //   () => const UpdateComingFeeDate(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "Today Fee Payers") {
                // Get.to(
                //   () => const TodayFeePayingStudents(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "Attendees By Date") {
                // Get.to(
                //   () => const AttendeesByDate(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "Update Super-Admin") {
                // Get.to(
                //   () => const UpdateSuperAdminPassword(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "Add Expence") {
                // Get.to(
                //   () => const AddExpenceScreen(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "View Expences") {
                // Get.to(
                //   () => const ViewExpences(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              } else if (cardName == "View Profit Chart") {
                // Get.to(
                //   () => const ProfitLossScreen(),
                //   transition:
                //       Transition.rightToLeft, // Choose your preferred animation
                //   duration: const Duration(milliseconds: 400), // Optional
                // );
              }
            }
          },
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: SizedBox(
                child: Text(
                  cardName,
                  style: const TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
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
