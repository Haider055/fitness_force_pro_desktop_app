import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/controllers/MarkAttendanceController.dart';
import 'package:fitness_force_desktop_app/controllers/ResetFeeController.dart';
import 'package:fitness_force_desktop_app/views/screens/MainScreen.dart';
import 'package:fitness_force_desktop_app/views/widgets/TextFormField1.dart';
import 'package:fitness_force_desktop_app/views/widgets/TextFormFieldWhiteText.dart';
import 'package:get/get.dart';

class ResetGymFee extends StatefulWidget {
  const ResetGymFee({super.key});

  @override
  State<ResetGymFee> createState() => _ResetGymFeeState();
}

class _ResetGymFeeState extends State<ResetGymFee> {
  final ResetFeeController controller = Get.put(ResetFeeController());

  String standardFee = "";
  String premiumFee = "";
  String admissionFee = "";

  Future<void> getSaveData() async {
    standardFee = Commons.monthlyFee.standardFeeAmount!;
    premiumFee = Commons.monthlyFee.specialTrainingAmount!;
    admissionFee = Commons.monthlyFee.admissionFeeAmount!;
    controller.standardFeeFieldController.value.text = standardFee;
    controller.premiumFeeFieldController.value.text = premiumFee;
    controller.admissionFeeFieldController.value.text = admissionFee;
  }

  @override
  void initState() {
    super.initState();
    getSaveData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(10),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 500.0,
                  child: Textformfield1(
                    labelText: "Standard Monthly Fee",
                    readOnly: false,
                    fieldController: controller.standardFeeFieldController(),
                  ),
                ),
                const SizedBox(height: 9.0),
                SizedBox(
                  width: 500.0,
                  child: Textformfield1(
                    labelText: "Premium Monthly Fee",
                    readOnly: false,
                    fieldController: controller.premiumFeeFieldController(),
                  ),
                ),
                const SizedBox(height: 9.0),
                SizedBox(
                  width: 500.0,
                  child: Textformfield1(
                    labelText: "Admission Fee",
                    readOnly: false,
                    fieldController: controller.admissionFeeFieldController(),
                  ),
                ),
                const SizedBox(height: 24.0),
                ElevatedButton(
                  onPressed: () async {
                    if (controller
                            .standardFeeFieldController
                            .value
                            .text
                            .isNumericOnly &&
                        controller
                            .premiumFeeFieldController
                            .value
                            .text
                            .isNumericOnly &&
                        controller
                            .admissionFeeFieldController
                            .value
                            .text
                            .isNumericOnly) {
                      Commons.showProgressDialog(context);
                      await controller.pleaseResetFee(context);
                    } else {
                      Commons.showCommonDialog(
                        context,
                        "Put Numbers Only",
                        "Please write number values only!",
                      );
                    }
                  },
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all<Color>(
                      const Color(MyColors.themeColor),
                    ),
                    elevation: const WidgetStatePropertyAll(0),
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(6),
                      ),
                    ),
                  ),
                  child: const Text(
                    "Update",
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
