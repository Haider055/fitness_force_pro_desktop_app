import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/Others/DBFunctions.dart';
import 'package:fitness_force_desktop_app/views/screens/FitnessForceLogin.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/views/screens/AdminLoginScreen.dart';
import 'package:fitness_force_desktop_app/views/screens/MainScreen.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      _loadSavedValue();
    });
  }

  void _loadSavedValue() async {
    if (Dbfunctions.getAllSubscribers().isNotEmpty) {
      if (Dbfunctions.getAllAdmins().isNotEmpty) {
        Commons.admin = Dbfunctions.getAllAdmins().first;
        Commons.subscriber = Dbfunctions.getAllSubscribers().first;
        Commons.monthlyFee = Dbfunctions.getAllMonthlyFee().first;
        Get.to(
          const MainScreen(),
          transition: Transition.rightToLeft, // Left-to-right animation
          duration: const Duration(
            milliseconds: 500,
          ), // Optional: animation duration
        );
      } else {
        Get.to(
          const AdminLoginScreen(),
          transition: Transition.rightToLeft, // Left-to-right animation
          duration: const Duration(
            milliseconds: 500,
          ), // Optional: animation duration
        );
      }
    } else {
      Get.to(
        const FitnessForceLogin(),
        transition: Transition.rightToLeft, // Left-to-right animation
        duration: const Duration(
          milliseconds: 500,
        ), // Optional: animation duration
      );
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.white),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              "lib/assets/icons/main_icon.svg",
              fit: BoxFit.contain,
              height: MediaQuery.of(context).size.height / 4,
              width: MediaQuery.of(context).size.width / 4,
            ),
          ],
        ),
      ),
    );
  }
}
