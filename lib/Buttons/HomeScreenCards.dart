import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/SubMainScreens/AdminSubScreen.dart';
import 'package:fitness_force_desktop_app/Others/SubMainScreens/AttendanceSubScreen.dart';
import 'package:fitness_force_desktop_app/Others/SubMainScreens/FeeSubScreen.dart';
import 'package:fitness_force_desktop_app/Others/SubMainScreens/ProductSubScreen.dart';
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
import 'package:fitness_force_desktop_app/views/screens/ResetGymFee.dart';
import 'package:fitness_force_desktop_app/views/screens/ShowPendingFee.dart';
import 'package:fitness_force_desktop_app/views/screens/TodayFeePayingStudents.dart';
import 'package:fitness_force_desktop_app/views/screens/UpdateComingFeeDate.dart';
import 'package:fitness_force_desktop_app/views/screens/UpdateSuperAdminPassword.dart';
import 'package:get/get.dart';

class HomeScreenCards extends StatelessWidget {
  String cardName;
  VoidCallback onpress;
  HomeScreenCards({super.key, required this.cardName, required this.onpress});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width / 3,
      child: Card(
        elevation: 12.0,
        color: const Color(MyColors.themeBlueColor),
        child: InkWell(
          splashColor: Colors.black54,
          onTap: onpress,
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
