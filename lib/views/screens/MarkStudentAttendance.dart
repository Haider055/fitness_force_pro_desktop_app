import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/controllers/MarkAttendanceController.dart';
import 'package:fitness_force_desktop_app/views/screens/MainScreen.dart';
import 'package:fitness_force_desktop_app/views/widgets/TextFormField1.dart';
import 'package:get/get.dart';

class MarkStudentAttendance extends StatefulWidget {
  const MarkStudentAttendance({super.key});

  @override
  State<MarkStudentAttendance> createState() => _MarkStudentAttendanceState();
}

class _MarkStudentAttendanceState extends State<MarkStudentAttendance> {
  final MarkAttendanceController controller = Get.put(
    MarkAttendanceController(),
  );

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
            children: [
              SizedBox(
                width: 500.0,
                child: Textformfield1(
                  labelText: "Member ID",
                  readOnly: false,
                  fieldController: controller.idFieldController(),
                ),
              ),
              const SizedBox(height: 24.0),
              ElevatedButton(
                onPressed: () {
                  if (controller.idFieldController.value.text.isEmpty) {
                    Commons.showCommonDialog(
                      context,
                      "Error",
                      "Field cannot be empty",
                    );
                    return;
                  }
                  if (controller.idFieldController.value.text.isNumericOnly) {
                    Commons.showProgressDialog(context);
                    controller.markStudentAttendance(
                      context,
                      controller.idFieldController.value.text.toString(),
                    );
                  } else {
                    Commons.showCommonDialog(
                      context,
                      "Put Number Only",
                      "Please write numeric ID",
                    );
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
                  "Mark Today's Attendance",
                  style: TextStyle(fontFamily: 'Poppins', color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
