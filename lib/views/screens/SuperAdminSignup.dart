import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/controllers/MarkAttendanceController.dart';
import 'package:fitness_force_desktop_app/controllers/ResetFeeController.dart';
import 'package:fitness_force_desktop_app/controllers/SuperAdminSignupController.dart';
import 'package:fitness_force_desktop_app/views/screens/AdminLoginScreen.dart';
import 'package:fitness_force_desktop_app/views/screens/MainScreen.dart';
import 'package:fitness_force_desktop_app/views/widgets/TextFormField1.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:get/get.dart';

class SuperAdminSignup extends StatefulWidget {
  const SuperAdminSignup({super.key});

  @override
  State<SuperAdminSignup> createState() => _SuperAdminSignupState();
}

class _SuperAdminSignupState extends State<SuperAdminSignup> {
  final SuperAdminSignupController controller = Get.put(
    SuperAdminSignupController(),
  );

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    "lib/assets/images/logo.png",
                    fit: BoxFit.contain,
                    height: 100,
                    width: 100,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Heading1(labelText: "Super Admin Sign up"),
                ),
                SizedBox(
                  width: 500.0,
                  child: Textformfield1(
                    labelText: "Name",
                    readOnly: false,
                    fieldController: controller.nameFieldController(),
                  ),
                ),
                const SizedBox(height: 9.0),
                SizedBox(
                  width: 500.0,
                  child: Textformfield1(
                    labelText: "Username(e.g. abc123)",
                    readOnly: false,
                    fieldController: controller.usernameFieldController(),
                  ),
                ),
                const SizedBox(height: 9.0),
                SizedBox(
                  width: 500.0,
                  child: Textformfield1(
                    labelText: "Password",
                    readOnly: false,
                    fieldController: controller.passwordFieldController(),
                  ),
                ),
                const SizedBox(height: 9.0),
                SizedBox(
                  width: 500.0,
                  child: Textformfield1(
                    labelText: "Confirm Password",
                    readOnly: false,
                    fieldController: controller
                        .confirmPasswordFieldController(),
                  ),
                ),
                InkWell(
                  onTap: () {
                    Get.to(
                      const AdminLoginScreen(),
                      transition:
                          Transition.rightToLeft, // Left-to-right animation
                      duration: const Duration(
                        milliseconds: 500,
                      ), // Optional: animation duration
                    );
                  },
                  child: Text(
                    "Already have Super-Admin account",
                    style: GoogleFonts.roboto(
                      fontSize: 13.0,
                      color: Colors.red,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 24.0),
                ElevatedButton(
                  onPressed: () {
                    if (controller.nameFieldController.value.text.isEmpty) {
                      Get.snackbar(
                        "Name",
                        "Name cannot be empty!",
                        colorText: Colors.white,
                      );
                    } else if (controller
                            .nameFieldController
                            .value
                            .text
                            .length <
                        4) {
                      Get.snackbar(
                        "Name",
                        "Name must be atleast 4 character long!",
                        colorText: Colors.white,
                      );
                    } else if (controller
                        .usernameFieldController
                        .value
                        .text
                        .isEmpty) {
                      Get.snackbar(
                        "Username",
                        "Username cannot be empty!",
                        colorText: Colors.white,
                      );
                    } else if (controller
                            .usernameFieldController
                            .value
                            .text
                            .length <
                        4) {
                      Get.snackbar(
                        "Username",
                        "Username must be atleast 4 character long!",
                        colorText: Colors.white,
                      );
                    } else if (controller
                        .passwordFieldController
                        .value
                        .text
                        .isEmpty) {
                      Get.snackbar(
                        "Password",
                        "password cannot be empty!",
                        colorText: Colors.white,
                      );
                    } else if (controller
                            .passwordFieldController
                            .value
                            .text
                            .length <
                        4) {
                      Get.snackbar(
                        "Password",
                        "Password must be atleast 4 character long!",
                        colorText: Colors.white,
                      );
                    } else if (controller
                        .confirmPasswordFieldController
                        .value
                        .text
                        .isEmpty) {
                      Get.snackbar(
                        "Password",
                        "password cannot be empty!",
                        colorText: Colors.white,
                      );
                    } else if (controller.passwordFieldController.value.text !=
                        controller.confirmPasswordFieldController.value.text) {
                      Get.snackbar(
                        "Confirm password",
                        "Both passwords do not match!",
                        colorText: Colors.white,
                      );
                    } else {
                      controller.pleaseMakeSuperAdmin();
                    }
                  },
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all<Color>(
                      const Color(MyColors.themeYellowColor),
                    ),
                  ),
                  child: Text(
                    "Sign up",
                    style: GoogleFonts.roboto(
                      fontSize: 13.0,
                      color: const Color(MyColors.black),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
