import 'package:fitness_force_desktop_app/Others/AppTheme.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW600.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/controllers/MarkAttendanceController.dart';
import 'package:fitness_force_desktop_app/views/screens/MainScreen.dart';
import 'package:fitness_force_desktop_app/views/widgets/TextFormField1.dart';
import 'package:get/get.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(AppTheme.radius),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const HeadingTextW600(
                  text: "Contact Information",
                  centerAlign: false,
                  size: 32,
                  color: MyColors.black,
                ),
                const HeadingTextW500(
                  text:
                      "For information and any query please reach us out \n we will respond shortly",
                  centerAlign: true,
                  size: 16,
                  color: MyColors.calenderGrayColor,
                ),
                const SizedBox(height: 50),
                SizedBox(
                  width: MediaQuery.of(context).size.width / 3,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: const HeadingTextW500(
                          text: "Managing Director",
                          centerAlign: false,
                          size: 20,
                          color: MyColors.black,
                        ),
                      ),
                      const SizedBox(width: 60),
                      const HeadingTextW500(
                        text: "Haider Ali",
                        centerAlign: false,
                        size: 20,
                        color: MyColors.black,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: MediaQuery.of(context).size.width / 3,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            "lib/assets/icons/whastapp.png",
                            width: 32,
                            height: 32,
                          ),
                          const SizedBox(width: 5),
                          const HeadingTextW500(
                            text: "Phone and Whatsapp",
                            centerAlign: false,
                            size: 16,
                            color: MyColors.black,
                          ),
                        ],
                      ),

                      const HeadingTextW500(
                        text: "+923147569736",
                        centerAlign: false,
                        size: 16,
                        color: MyColors.black,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: MediaQuery.of(context).size.width / 3,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            "lib/assets/icons/email.png",
                            width: 32,
                            height: 32,
                          ),
                          const SizedBox(width: 5),
                          const HeadingTextW500(
                            text: "Gmail",
                            centerAlign: false,
                            size: 16,
                            color: MyColors.black,
                          ),
                        ],
                      ),

                      const HeadingTextW500(
                        text: "haiderzafar055@gmail.com",
                        centerAlign: false,
                        size: 16,
                        color: MyColors.black,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
