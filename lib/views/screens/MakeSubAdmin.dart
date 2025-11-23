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
      backgroundColor: Color(MyColors.appbackgroundColor),
      body: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Card(
          elevation: 0,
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
                const SizedBox(height: 24.0),
                ElevatedButton(
                  onPressed: () {
                    if (controller.nameFieldController.value.text.isEmpty) {
                      Get.snackbar(
                        "Name",
                        "Name cannot be empty!",
                        colorText: Colors.white,
                        backgroundColor: Colors.red,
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
                        backgroundColor: Colors.red,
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
                        backgroundColor: Colors.red,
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
                        backgroundColor: Colors.red,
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
                        backgroundColor: Colors.red,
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
                        backgroundColor: Colors.red,
                      );
                    } else {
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
                    style: TextStyle(color: Colors.white),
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
