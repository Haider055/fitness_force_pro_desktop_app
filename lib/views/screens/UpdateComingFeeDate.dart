import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/controllers/AddFeeRecordController.dart';
import 'package:fitness_force_desktop_app/controllers/MarkAttendanceController.dart';
import 'package:fitness_force_desktop_app/views/screens/MainScreen.dart';
import 'package:fitness_force_desktop_app/views/widgets/TextFormField1.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class UpdateComingFeeDate extends StatefulWidget {
  const UpdateComingFeeDate({super.key});

  @override
  State<UpdateComingFeeDate> createState() => _UpdateComingFeeDateState();
}

class _UpdateComingFeeDateState extends State<UpdateComingFeeDate> {
  RxString admissionDateValue = "".obs;
  final AddFeeRecordController controller = Get.put(AddFeeRecordController());
  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(), // default today
      firstDate: DateTime(2000), // earliest allowed date
      lastDate: DateTime(2100), // latest allowed date
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Colors.blue, // header & active date color
              onPrimary: Colors.white, // text color on header
              onSurface: Colors.black, // default text color
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      admissionDateValue.value = "${picked.day}-${picked.month}-${picked.year}";
      admissionDateValue.value = Commons.convertDateFormat(
        admissionDateValue.value,
      );

      controller.updateDateFieldController.value.text =
          admissionDateValue.value;
    }
  }

  @override
  void initState() {
    super.initState();
    controller.updateIdFieldController.value.text = "";
    controller.updateDateFieldController.value.text = "";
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
                  child: Padding(
                    padding: const EdgeInsets.only(left: 3.0, right: 3.0),
                    child: Textformfield1(
                      labelText: "Member ID",
                      readOnly: false,
                      fieldController: controller.updateIdFieldController(),
                    ),
                  ),
                ),
                const SizedBox(height: 10.0),
                SizedBox(
                  width: 500,
                  child: Column(
                    children: [
                      const Align(
                        alignment: Alignment.topLeft,
                        child: HeadingTextW500(
                          text: "Pick Date",
                          centerAlign: false,
                          size: 15,
                          color: MyColors.black,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          _pickDate();
                        },
                        child: SizedBox(
                          height: 44,
                          child: Card(
                            color: const Color(MyColors.white),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(8),
                              side: const BorderSide(
                                width: 1,
                                color: Color(MyColors.grayUnFocus),
                              ),
                            ),
                            child: Obx(() {
                              return Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 10.0),
                                    child: HeadingTextW500(
                                      text: admissionDateValue.value,
                                      centerAlign: false,
                                      size: 14,
                                      color: MyColors.lightBlack,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(right: 12.0),
                                    child: SvgPicture.asset(
                                      "lib/assets/icons/datepickerIcon.svg",
                                    ),
                                  ),
                                ],
                              );
                            }),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24.0),
                ElevatedButton(
                  onPressed: () async {
                    if (controller
                        .updateIdFieldController
                        .value
                        .text
                        .isNumericOnly) {
                      if (controller
                          .updateDateFieldController
                          .value
                          .text
                          .isEmpty) {
                        Get.snackbar(
                          "Please Pick Date",
                          "",
                          backgroundColor: Colors.red,
                          colorText: Colors.white,
                        );
                      } else {
                        Commons.showProgressDialog(context);
                        var res = await controller.pleseUpdateUpcomingFeeDate(
                          context,
                        );
                        if (res) {
                          admissionDateValue.value = "";
                        }
                      }
                    } else {
                      Get.snackbar(
                        "Please write numeric ID",
                        "",
                        backgroundColor: Colors.red,
                        colorText: Colors.white,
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
