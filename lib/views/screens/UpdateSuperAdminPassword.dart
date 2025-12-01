import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/controllers/UpdateSuperAdminPasswordController.dart';
import 'package:fitness_force_desktop_app/views/widgets/TextFormField1.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class UpdateSuperAdminPassword extends StatefulWidget {
  const UpdateSuperAdminPassword({super.key});

  @override
  State<UpdateSuperAdminPassword> createState() =>
      _UpdateSuperAdminPasswordState();
}

class _UpdateSuperAdminPasswordState extends State<UpdateSuperAdminPassword> {
  final UpdateSuperAdminPasswordController controller = Get.put(
    UpdateSuperAdminPasswordController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.white),
      body: Stack(
        children: [
          Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 500.0,
                    child: Textformfield1(
                      labelText: "Previous Username",
                      readOnly: false,
                      fieldController: controller
                          .previousUsernameFieldController(),
                    ),
                  ),
                  const SizedBox(height: 10.0),
                  SizedBox(
                    width: 500.0,
                    child: Textformfield1(
                      labelText: "Previous Password",
                      readOnly: false,
                      fieldController: controller.previousPasswordController(),
                    ),
                  ),
                  const SizedBox(height: 30.0),
                  SizedBox(
                    width: 500.0,
                    child: Textformfield1(
                      labelText: "New Username",
                      readOnly: false,
                      fieldController: controller.newUsernameFieldController(),
                    ),
                  ),
                  const SizedBox(height: 10.0),
                  SizedBox(
                    width: 500.0,
                    child: Textformfield1(
                      labelText: "New Password",
                      readOnly: false,
                      fieldController: controller.newPasswordFieldController(),
                    ),
                  ),
                  const SizedBox(height: 30.0),
                  ElevatedButton(
                    onPressed: () {
                      if (controller
                              .previousUsernameFieldController
                              .value
                              .text
                              .isEmpty ||
                          controller
                              .previousPasswordController
                              .value
                              .text
                              .isEmpty ||
                          controller
                              .newUsernameFieldController
                              .value
                              .text
                              .isEmpty ||
                          controller
                              .newPasswordFieldController
                              .value
                              .text
                              .isEmpty) {
                        Commons.showCommonDialog(
                          context,
                          "Fill All Fields",
                          "Fields cannot be empty",
                        );
                      } else {
                        if (controller
                                .newUsernameFieldController
                                .value
                                .text
                                .length <
                            4) {
                          Commons.showCommonDialog(
                            context,
                            "Username is short",
                            "Username must be atleast 4 character long!",
                          );
                          return;
                        }
                        if (controller
                                .newPasswordFieldController
                                .value
                                .text
                                .length <
                            4) {
                          Commons.showCommonDialog(
                            context,
                            "Password is short",
                            "Password must be atleast 4 character long!",
                          );
                          return;
                        }
                        Commons.showProgressDialog(context);

                        controller.updateData(context);
                      }
                    },
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all<Color>(
                        const Color(MyColors.themeColor),
                      ),
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(6),
                        ),
                      ),
                    ),
                    child: const Text(
                      "Update Password",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool isValidDate(String date) {
    try {
      // Define expected format
      final format = DateFormat('dd-MM-yyyy');

      // Parse the string to DateTime
      final parsedDate = format.parseStrict(date);

      // Optional: Check if formatted back is same as original
      return format.format(parsedDate) == date;
    } catch (e) {
      return false;
    }
  }
}
