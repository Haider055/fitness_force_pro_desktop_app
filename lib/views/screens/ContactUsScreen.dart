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
      body: Card(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              HeadingTextW600(
                text: "Contact Information",
                centerAlign: false,
                size: 32,
                color: MyColors.black,
              ),
              HeadingTextW500(
                text: "For information and any query please reach us out",
                centerAlign: false,
                size: 16,
                color: MyColors.calenderGrayColor,
              ),
              SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "lib/assets/icons/whastapp.png",
                    width: 40,
                    height: 40,
                  ),
                  SizedBox(width: 5),
                  HeadingTextW500(
                    text: "Phone and Whatsapp",
                    centerAlign: false,
                    size: 16,
                    color: MyColors.black,
                  ),
                  SizedBox(width: 40),
                  HeadingTextW500(
                    text: "+923147569736",
                    centerAlign: false,
                    size: 16,
                    color: MyColors.black,
                  ),
                ],
              ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    "lib/assets/icons/email.png",
                    width: 35,
                    height: 40,
                  ),
                  SizedBox(width: 5),
                  HeadingTextW500(
                    text: "Gmail",
                    centerAlign: false,
                    size: 16,
                    color: MyColors.black,
                  ),
                  SizedBox(width: 50),
                  HeadingTextW500(
                    text: "haiderzafar055@gmail.com",
                    centerAlign: false,
                    size: 16,
                    color: MyColors.black,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
