import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/controllers/AddTrainerController.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/controllers/MakeSubAdminController.dart';
import 'package:fitness_force_desktop_app/views/screens/MainScreen.dart';
import 'package:fitness_force_desktop_app/views/widgets/TextFormField1.dart';
import 'package:get/get.dart';

class AddTrainer extends StatefulWidget {
  const AddTrainer({super.key});

  @override
  State<AddTrainer> createState() => _AddTrainerState();
}

class _AddTrainerState extends State<AddTrainer> {
  final AddTrainerController controller = Get.put(AddTrainerController());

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
                    } else {
                      Commons.showProgressDialog(context);
                      controller.pleaseMakeTrainer(context);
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
