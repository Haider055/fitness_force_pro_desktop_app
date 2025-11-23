import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/controllers/AllStudentsController.dart';
import 'package:fitness_force_desktop_app/views/screens/AllStudents.dart';
import 'package:fitness_force_desktop_app/views/widgets/TextFormField1.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/controllers/EditStudentController.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EditMemberdata extends StatefulWidget {
  const EditMemberdata({super.key});

  @override
  State<EditMemberdata> createState() => _EditMemberState();
}

class _EditMemberState extends State<EditMemberdata> {
  final _formKey = GlobalKey<FormState>();

  Student studentToEdit = Get.arguments;
  bool isLoading = false;

  EditStudentController controller = Get.put(EditStudentController());

  String dropdownvalue = 'Select Training Package';
  var packageDropDitems = [
    'Select Training Package',
    'Standard Package',
    'Special Training Package',
  ];

  // Controllers for the text fields
  var packageValue = "Select Training Package";
  String standardFee = "";
  String admFee = "";
  String premiumFee = "";
  File? _selectedImage;
  String imageUrl = "";

  Future<void> getsSaveData() async {
    final prefs = await SharedPreferences.getInstance();

    premiumFee = prefs.getString('premium_Fee')!;
    admFee = prefs.getString('admission_Fee')!;
    standardFee = prefs.getString('standard_Fee')!;
  }

  @override
  void initState() {
    super.initState();

    getsSaveData();

    dropdownvalue = studentToEdit.package!;
    packageValue = studentToEdit.package!;

    controller.idFieldController.value.text = studentToEdit.id!;
    controller.nameFieldController.value.text = studentToEdit.name!;
    controller.fatherNameFieldController.value.text = studentToEdit.fatherName!;
    controller.phoneFieldController.value.text = studentToEdit.phone!;
    controller.ageFieldController.value.text = studentToEdit.age!;
    controller.cnicFieldController.value.text = studentToEdit.cnic!;
    controller.feeFieldController.value.text = studentToEdit.fee!;
    controller.weightFieldController.value.text = studentToEdit.weight!;
    controller.armFieldController.value.text = studentToEdit.armSize!;
    controller.chestFieldController.value.text = studentToEdit.chestSize!;
    controller.bellyFieldController.value.text = studentToEdit.bellySize!;
    controller.waisttFieldController.value.text = studentToEdit.waistSize!;
    controller.packageFieldController.value.text = studentToEdit.package!;
    controller.feeFieldController.value.text = studentToEdit.fee!;
    controller.firstTimeFeeFieldController.value.text =
        studentToEdit.admissionFee!;
    controller.totalFeeFieldController.value.text = studentToEdit.total!;
    imageUrl = studentToEdit.imageUrl!;
  }

  Future<void> pickImage() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
    );

    if (result != null && result.files.single.path != null) {
      if (mounted) {
        setState(() {
          _selectedImage = File(result.files.single.path!);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: <Widget>[
            Column(
              children: [
                Container(
                  height: MediaQuery.of(context).size.height / 7,
                  color: const Color(MyColors.themeBlueColor),
                  child: Row(
                    children: <Widget>[
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Color(MyColors.white),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                      const SizedBox(width: 18.0),
                      const Heading1(labelText: "Update Member Data"),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Form(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: <Widget>[
                            // _selectedImage != null
                            //     ? CircleAvatar(
                            //         radius: 70,
                            //         backgroundImage: FileImage(_selectedImage!),
                            //       )
                            //     : CircleAvatar(
                            //         radius: 70,
                            //         backgroundImage: NetworkImage(
                            //             "${Commons.host}/Apis/$imageUrl"),
                            //       ),
                            // const SizedBox(height: 20),
                            // ElevatedButton(
                            //   onPressed: pickImage,
                            //   child: const Text("Pick Image"),
                            // ),
                            const SizedBox(height: 10.0),
                            SizedBox(
                              width: 700,
                              child: Textformfield1(
                                labelText: "Member ID",
                                readOnly: true,
                                fieldController: controller.idFieldController(),
                              ),
                            ),
                            const SizedBox(height: 20.0),
                            SizedBox(
                              width: 700,
                              child: Textformfield1(
                                labelText: "Member Name",
                                readOnly: false,
                                fieldController: controller
                                    .nameFieldController(),
                              ),
                            ),
                            const SizedBox(height: 20.0),
                            SizedBox(
                              width: 700,
                              child: Textformfield1(
                                labelText: "Member FatherName",
                                readOnly: false,
                                fieldController: controller
                                    .fatherNameFieldController(),
                              ),
                            ),
                            const SizedBox(height: 20.0),
                            SizedBox(
                              width: 700,
                              child: Textformfield1(
                                labelText: "Member Phone#",
                                readOnly: false,
                                fieldController: controller
                                    .phoneFieldController(),
                              ),
                            ),
                            const SizedBox(height: 20.0),
                            SizedBox(
                              width: 700,
                              child: Textformfield1(
                                labelText: "Member Age",
                                readOnly: false,
                                fieldController: controller
                                    .ageFieldController(),
                              ),
                            ),
                            const SizedBox(height: 20.0),
                            SizedBox(
                              width: 700,
                              child: Textformfield1(
                                labelText: "Weight in kgs",
                                readOnly: false,
                                fieldController: controller
                                    .weightFieldController(),
                              ),
                            ),
                            const SizedBox(height: 20.0),
                            SizedBox(
                              width: 700,
                              child: Textformfield1(
                                labelText: "Chest Size",
                                readOnly: false,
                                fieldController: controller
                                    .chestFieldController(),
                              ),
                            ),
                            const SizedBox(height: 20.0),
                            SizedBox(
                              width: 700,
                              child: Textformfield1(
                                labelText: "Arm Size",
                                readOnly: false,
                                fieldController: controller
                                    .armFieldController(),
                              ),
                            ),
                            const SizedBox(height: 20.0),
                            SizedBox(
                              width: 700,
                              child: Textformfield1(
                                labelText: "Belly Size",
                                readOnly: false,
                                fieldController: controller
                                    .bellyFieldController(),
                              ),
                            ),
                            const SizedBox(height: 20.0),
                            SizedBox(
                              width: 700,
                              child: Textformfield1(
                                labelText: "Waist Size",
                                readOnly: false,
                                fieldController: controller
                                    .waisttFieldController(),
                              ),
                            ),
                            const SizedBox(height: 20.0),
                            SizedBox(
                              width: 700,
                              child: Textformfield1(
                                labelText: "CNIC No",
                                readOnly: false,
                                fieldController: controller
                                    .cnicFieldController(),
                              ),
                            ),
                            const SizedBox(height: 20.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  "Select Package",
                                  style: TextStyle(
                                    color: Color(MyColors.themeBlueColor),
                                    fontSize: 15.0,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(width: 20.0),
                                SizedBox(
                                  height: 50.0,
                                  width: 260.0,
                                  child: DropdownButtonFormField<String>(
                                    value: dropdownvalue,
                                    decoration: const InputDecoration(
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(10),
                                        ),
                                        borderSide: BorderSide(
                                          width: 2.0,
                                          color: Color(MyColors.themeBlueColor),
                                        ),
                                      ),
                                      labelText: "", // Optional label
                                      labelStyle: TextStyle(
                                        color: Color(MyColors.themeBlueColor),
                                        fontSize: 14,
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(10),
                                        ),
                                        borderSide: BorderSide(
                                          width: 2.0,
                                          color: Color(MyColors.themeBlueColor),
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(10),
                                        ),
                                        borderSide: BorderSide(
                                          width: 2.0,
                                          color: Color(MyColors.themeBlueColor),
                                        ),
                                      ),

                                      filled: true,
                                      fillColor: Color(
                                        MyColors.themeBlueColor,
                                      ), // Background color
                                    ),
                                    dropdownColor: const Color(
                                      MyColors.themeBlueColor,
                                    ), // Dropdown menu background color
                                    items: packageDropDitems.map((
                                      String option,
                                    ) {
                                      return DropdownMenuItem<String>(
                                        value: option,
                                        child: Text(
                                          option,
                                          style: const TextStyle(
                                            color: Colors.white,
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                    iconEnabledColor: const Color(
                                      MyColors.white,
                                    ),
                                    onChanged: (String? newValue) {
                                      if (mounted) {
                                        setState(() {
                                          dropdownvalue = newValue!;
                                          packageValue = dropdownvalue;
                                          if (packageValue ==
                                              "Standard Package") {
                                            controller
                                                    .feeFieldController
                                                    .value
                                                    .text =
                                                standardFee;
                                          }
                                          if (packageValue ==
                                              "Special Training Package") {
                                            controller
                                                    .feeFieldController
                                                    .value
                                                    .text =
                                                premiumFee;
                                          }
                                        });
                                      }
                                    },
                                    validator: (value) => value == null
                                        ? "Please select an option"
                                        : null,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20.0),
                            SizedBox(
                              width: 700,
                              child: Textformfield1(
                                labelText: "Fee",
                                readOnly: true,
                                fieldController: controller
                                    .feeFieldController(),
                              ),
                            ),
                            const SizedBox(height: 20.0),
                            SizedBox(
                              width: 700,
                              child: Textformfield1(
                                labelText: "Admission Fee",
                                readOnly: false,
                                fieldController: controller
                                    .firstTimeFeeFieldController(),
                              ),
                            ),
                            const SizedBox(height: 20.0),
                            SizedBox(
                              width: 700,
                              child: Textformfield1(
                                labelText: "Total",
                                readOnly: false,
                                fieldController: controller
                                    .totalFeeFieldController(),
                              ),
                            ),
                            const SizedBox(height: 30.0),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 28.0),
                              child: SizedBox(
                                width: 200.0,
                                height: 40.0,
                                child: ElevatedButton(
                                  onPressed: () async {
                                    try {
                                      if (controller
                                              .idFieldController
                                              .value
                                              .text
                                              .isNotEmpty &&
                                          controller
                                              .nameFieldController
                                              .value
                                              .text
                                              .isNotEmpty &&
                                          controller
                                              .fatherNameFieldController
                                              .value
                                              .text
                                              .isNotEmpty &&
                                          controller
                                              .phoneFieldController
                                              .value
                                              .text
                                              .isNotEmpty &&
                                          controller
                                              .ageFieldController
                                              .value
                                              .text
                                              .isNotEmpty &&
                                          controller
                                              .weightFieldController
                                              .value
                                              .text
                                              .isNotEmpty &&
                                          controller
                                              .chestFieldController
                                              .value
                                              .text
                                              .isNotEmpty &&
                                          controller
                                              .bellyFieldController
                                              .value
                                              .text
                                              .isNotEmpty &&
                                          controller
                                              .waisttFieldController
                                              .value
                                              .text
                                              .isNotEmpty &&
                                          controller
                                              .armFieldController
                                              .value
                                              .text
                                              .isNotEmpty &&
                                          controller
                                              .cnicFieldController
                                              .value
                                              .text
                                              .isNotEmpty &&
                                          controller
                                              .feeFieldController
                                              .value
                                              .text
                                              .isNotEmpty &&
                                          controller
                                              .firstTimeFeeFieldController
                                              .value
                                              .text
                                              .isNotEmpty &&
                                          controller
                                              .totalFeeFieldController
                                              .value
                                              .text
                                              .isNotEmpty &&
                                          packageValue.isNotEmpty &&
                                          packageValue !=
                                              "Select Training Package") {
                                        Student student = Student();
                                        student.id = controller
                                            .idFieldController
                                            .value
                                            .text;
                                        student.name = controller
                                            .nameFieldController
                                            .value
                                            .text;
                                        student.fatherName = controller
                                            .fatherNameFieldController
                                            .value
                                            .text;
                                        student.phone = controller
                                            .phoneFieldController
                                            .value
                                            .text;
                                        student.age = controller
                                            .ageFieldController
                                            .value
                                            .text;
                                        student.weight = controller
                                            .weightFieldController
                                            .value
                                            .text;
                                        student.armSize = controller
                                            .armFieldController()
                                            .text;
                                        student.chestSize = controller
                                            .chestFieldController()
                                            .text;
                                        student.bellySize = controller
                                            .bellyFieldController()
                                            .text;
                                        student.waistSize = controller
                                            .waisttFieldController()
                                            .text;
                                        student.cnic = controller
                                            .cnicFieldController
                                            .value
                                            .text;
                                        student.package = packageValue;
                                        student.fee = controller
                                            .feeFieldController
                                            .value
                                            .text;
                                        student.total = controller
                                            .totalFeeFieldController
                                            .value
                                            .text;
                                        student.admissionFee = controller
                                            .firstTimeFeeFieldController
                                            .value
                                            .text;
                                        student.joiningDate =
                                            studentToEdit.joiningDate;
                                        if (mounted) {
                                          setState(() {
                                            isLoading = true;
                                          });
                                        }

                                        String res = await controller
                                            .editStudent(student);
                                        if (res ==
                                            "Member Updated Successfully") {}
                                        if (mounted) {
                                          setState(() {
                                            isLoading = false;
                                          });
                                        }
                                      } else {
                                        Get.snackbar(
                                          "Error",
                                          "Field cannot be empty, please fill all fields",
                                          backgroundColor: const Color(
                                            MyColors.themeBlueColor,
                                          ),
                                          colorText: const Color(
                                            MyColors.white,
                                          ),
                                        );
                                      }
                                    } catch (e) {
                                      e.toString();
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(
                                      MyColors.themeBlueColor,
                                    ), // White background
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        10,
                                      ), // Border radius 9
                                    ),
                                    side: BorderSide(
                                      color: Colors.grey.shade300,
                                    ), // Optional border
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 8,
                                      horizontal: 20,
                                    ),
                                  ),
                                  child: const Text(
                                    "Update Member",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Color(MyColors.white),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            isLoading
                                ? const SizedBox(
                                    height: 30,
                                    child: Center(
                                      child: CircularProgressIndicator(
                                        color: Color(MyColors.themeBlueColor),
                                      ),
                                    ),
                                  )
                                : const SizedBox(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
