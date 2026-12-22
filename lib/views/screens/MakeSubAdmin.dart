import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/controllers/MakeSubAdminController.dart';
import 'package:fitness_force_desktop_app/views/screens/MainScreen.dart';
import 'package:fitness_force_desktop_app/views/widgets/TextFormField1.dart';
import 'package:get/get.dart';

class MakeSubAdmin extends StatefulWidget {
  const MakeSubAdmin({super.key});

  @override
  State<MakeSubAdmin> createState() => _MakeSubAdminState();
}

class _MakeSubAdminState extends State<MakeSubAdmin> {
  final MakeSubAdminController controller = Get.put(MakeSubAdminController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Card(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 500.0,
                  child: Textformfield1(
                    labelText: "Name",
                    readOnly: false,
                    fieldController: controller.nameFieldController(),
                  ),
                ),
                const SizedBox(height: 8.0),
                SizedBox(
                  width: 500.0,
                  child: Textformfield1(
                    labelText: "Username (e.g. abc123)",
                    readOnly: false,
                    fieldController: controller.usernameFieldController(),
                  ),
                ),
                const SizedBox(height: 8.0),
                SizedBox(
                  width: 500.0,
                  child: Textformfield1(
                    labelText: "Password",
                    readOnly: false,
                    fieldController: controller.passwordFieldController(),
                  ),
                ),
                // Add this widget where you want the gender field
                Obx(
                  () => SizedBox(
                    width: 500,
                    child: Row(
                      children: [
                        const Text(
                          "Gender:",
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(width: 20),

                        Row(
                          children: [
                            Checkbox(
                              value: controller.gender.value == 'Male',
                              activeColor: const Color(MyColors.themeColor),
                              onChanged: (val) {
                                if (val == true)
                                  controller.gender.value = 'Male';
                              },
                            ),
                            const Text(
                              "Male",
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(width: 20),

                        // Female
                        Row(
                          children: [
                            Checkbox(
                              value: controller.gender.value == 'Female',
                              activeColor: const Color(MyColors.themeColor),
                              onChanged: (val) {
                                if (val == true)
                                  controller.gender.value = 'Female';
                              },
                            ),
                            const Text(
                              "Female",
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24.0),
                ElevatedButton(
                  onPressed: () {
                    if (controller.nameFieldController.value.text.isEmpty) {
                      Commons.showCommonDialog(
                        context,
                        "Name is Empty",
                        "Name cannot be empty!",
                      );
                    } else if (controller
                            .nameFieldController
                            .value
                            .text
                            .length <
                        4) {
                      Commons.showCommonDialog(
                        context,
                        "Name is short",
                        "Name must be atleast 4 character long!",
                      );
                    } else if (controller
                        .usernameFieldController
                        .value
                        .text
                        .isEmpty) {
                      Commons.showCommonDialog(
                        context,
                        "Username is Empty",
                        "Username cannot be empty!",
                      );
                    } else if (controller
                            .usernameFieldController
                            .value
                            .text
                            .length <
                        4) {
                      Commons.showCommonDialog(
                        context,
                        "Username is short",
                        "Username must be atleast 4 character long!",
                      );
                    } else if (controller
                        .passwordFieldController
                        .value
                        .text
                        .isEmpty) {
                      Commons.showCommonDialog(
                        context,
                        "Password is empty",
                        "password cannot be empty!",
                      );
                    } else if (controller
                            .passwordFieldController
                            .value
                            .text
                            .length <
                        4) {
                      Commons.showCommonDialog(
                        context,
                        "Password is short",
                        "Password must be atleast 4 character long!",
                      );
                    } else {
                      Commons.showProgressDialog(context);
                      controller.pleaseMakeSubAdmin(context);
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
                    "Add Admin",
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
      ),
    );
  }
}
