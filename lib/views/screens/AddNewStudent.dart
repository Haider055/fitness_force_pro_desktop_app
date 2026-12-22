import 'dart:io';
import 'dart:ui';
import 'package:file_picker/file_picker.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/Others/DBFunctions.dart';
import 'package:fitness_force_desktop_app/controllers/AllStudentsController.dart';
import 'package:fitness_force_desktop_app/controllers/AllTrainersController.dart';
import 'package:fitness_force_desktop_app/controllers/CheckFeeRecordsController.dart';
import 'package:fitness_force_desktop_app/models/Pending.dart';
import 'package:fitness_force_desktop_app/models/Settings.dart';
import 'package:fitness_force_desktop_app/models/StudentFee.dart';
import 'package:fitness_force_desktop_app/models/Trainer.dart';
import 'package:fitness_force_desktop_app/views/screens/AdminLoginScreen.dart';
import 'package:fitness_force_desktop_app/views/widgets/FingerprintCaptureCard.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW600.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW700.dart';
import 'package:fitness_force_desktop_app/views/widgets/Headingdescription.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/views/screens/AllStudents.dart';
import 'package:fitness_force_desktop_app/views/screens/MainScreen.dart';
import 'package:fitness_force_desktop_app/views/widgets/MyButton.dart';
import 'package:fitness_force_desktop_app/views/widgets/TextFormField1.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/controllers/AddnewStudentController.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:photo_viewer/photo_viewer.dart';

import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:resource_portable/resource.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class AddNewStudent extends StatefulWidget {
  final String option;
  const AddNewStudent({super.key, required this.option});

  @override
  State<AddNewStudent> createState() => _AddNewStudentState();
}

class _AddNewStudentState extends State<AddNewStudent> {
  RxString selectedTab = "0".obs;

  @override
  void initState() {
    super.initState();
    selectedTab.value = widget.option;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: Stack(
        children: <Widget>[
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Add New Member card
                  GestureDetector(
                    onTap: () {
                      selectedTab.value = "0";
                    },
                    child: Obx(() {
                      return Padding(
                        padding: const EdgeInsets.only(
                          right: 8.0,
                          top: 4,
                          left: 50,
                        ),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                            side: const BorderSide(
                              color: Color(MyColors.grayUnFocus),
                            ),
                          ),
                          color: selectedTab.value == "0"
                              ? const Color(MyColors.themeColor)
                              : const Color(MyColors.white),
                          child: Container(
                            height: 50,
                            width: MediaQuery.of(context).size.width / 4,
                            padding: const EdgeInsets.all(8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                selectedTab.value == "0"
                                    ? SvgPicture.asset(
                                        "lib/assets/icons/addNewMemberIconWhite.svg",
                                        height: 30,
                                        width: 30,
                                      )
                                    : SvgPicture.asset(
                                        "lib/assets/icons/addNewMemberIconGray.svg",
                                        height: 30,
                                        width: 30,
                                      ),
                                const SizedBox(width: 10),
                                Text(
                                  "Add New Member",
                                  style: TextStyle(
                                    color: selectedTab.value == "0"
                                        ? const Color(MyColors.white)
                                        : const Color(MyColors.grayUnFocus),
                                    fontFamily: 'Poppins',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(width: 16),
                  // View Members card
                  GestureDetector(
                    onTap: () {
                      selectedTab.value = "1";
                    },
                    child: Obx(() {
                      return Padding(
                        padding: const EdgeInsets.only(
                          right: 50,
                          top: 4,
                          left: 8,
                        ),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                            side: const BorderSide(
                              color: Color(MyColors.grayUnFocus),
                            ),
                          ),
                          color: selectedTab.value == "1"
                              ? const Color(MyColors.themeColor)
                              : const Color(MyColors.white),
                          child: Container(
                            height: 50,
                            width: MediaQuery.of(context).size.width / 4,
                            padding: const EdgeInsets.all(8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                selectedTab.value == "1"
                                    ? SvgPicture.asset(
                                        "lib/assets/icons/ViewMembersIconWhite.svg",
                                        height: 30,
                                        width: 30,
                                      )
                                    : SvgPicture.asset(
                                        "lib/assets/icons/ViewMembersIconGray.svg",
                                        height: 30,
                                        width: 30,
                                      ),
                                const SizedBox(width: 10),
                                Text(
                                  "View Members",
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    color: selectedTab.value == "1"
                                        ? const Color(MyColors.white)
                                        : const Color(MyColors.grayUnFocus),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
              Obx(() {
                return selectedTab.value == "0"
                    ? AddNewMember(onTabUpdate: updateTab)
                    : const ShowMembers();
              }),
            ],
          ),
        ],
      ),
    );
  }

  void updateTab(String val) {
    selectedTab.value = val;
  }
}

class AddNewMember extends StatefulWidget {
  final Function(String) onTabUpdate;

  const AddNewMember({required this.onTabUpdate, super.key});

  @override
  State<AddNewMember> createState() => _AddNewMemerState();
}

class _AddNewMemerState extends State<AddNewMember> {
  RxString trainerdropdownvalue = 'Select Trainer'.obs;
  var trainerDropDitems = [];
  var trainerDropDitemIds = [];
  RxString dropdownvalue = 'Select Training Package'.obs;
  var packageDropDitems = ['Standard Package', 'Special Training Package'];
  var trainingPurposeDropDitems = [
    'Casual Daily Workout',
    'Body Building',
    'Weight Loss',
  ];
  List<Trainer> allTrainers = [];
  RxString trainingPurposeValue = 'Select Training Purpose'.obs;
  bool isLoading = false;
  // Controllers for the text fields
  late AddNewStudentController controller;
  String standardFee = "";
  String admFee = "";
  String premiumFee = "";
  File? _selectedImage;
  String? _fingerprintTemplate;
  int _fingerprintCardResetKey = 0;
  RxString admissionDateValue = "".obs;
  bool allowToChangeFee = false;
  bool allowToAssignTrainer = false;
  bool allowToInputTrainerFee = false;
  AllTrainersController allTrainersController = Get.put(
    AllTrainersController(),
  );
  String selectedTrainerId = "";

  @override
  void initState() {
    getsSaveData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        child: Card(
          color: const Color(MyColors.white),
          margin: const EdgeInsets.all(10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(10),
          ),
          child: Form(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: <Widget>[
                  _selectedImage != null
                      ? Stack(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(0.0),
                              child: CircleAvatar(
                                radius: 50,
                                backgroundImage: FileImage(_selectedImage!),
                              ),
                            ),
                            Positioned(
                              right: 0,
                              bottom: 0,
                              child: GestureDetector(
                                onTap: pickImage,
                                child: SvgPicture.asset(
                                  "lib/assets/images/changePhotoIcon.svg",
                                  height: 22,
                                  width: 22,
                                ),
                              ),
                            ),
                          ],
                        )
                      : Stack(
                          children: [
                            const CircleAvatar(
                              radius: 50,
                              foregroundImage: AssetImage(
                                'lib/assets/images/noProfileimage.jpg',
                              ),
                            ),
                            Positioned(
                              right: 0,
                              bottom: 0,
                              child: GestureDetector(
                                onTap: () {
                                  pickImage();
                                },
                                child: SvgPicture.asset(
                                  "lib/assets/icons/imagepickerIcon.svg",
                                  height: 22,
                                  width: 22,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ],
                        ),
                  const SizedBox(height: 20.0),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: FingerprintCaptureCard(
                      key: ValueKey(_fingerprintCardResetKey),
                      onTemplateChanged: (template) {
                        _fingerprintTemplate = template;
                      },
                    ),
                  ),
                  const SizedBox(height: 12.0),
                  Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Textformfield1(
                                        labelText: "Member Name",
                                        readOnly: false,
                                        fieldController: controller
                                            .nameFieldController(),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Textformfield1(
                                  labelText: "Member FatherName",
                                  readOnly: false,
                                  fieldController: controller
                                      .fatherNameFieldController(),
                                ),
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                        left: 4.0,
                                        top: 4,
                                        right: 10,
                                      ),
                                      child: Textformfield1(
                                        labelText: "Member Age",
                                        readOnly: false,
                                        fieldController: controller
                                            .ageFieldController(),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                        left: 10.0,
                                        top: 4,
                                        right: 4,
                                      ),
                                      child: Textformfield1(
                                        labelText: "Weight in kgs",
                                        readOnly: false,
                                        fieldController: controller
                                            .weightFieldController(),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                        left: 5,
                                        top: 8,
                                        right: 4,
                                      ),
                                      child: Textformfield1(
                                        labelText: "Arm Size",
                                        readOnly: false,
                                        fieldController: controller
                                            .armFieldController(),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                        left: 4.0,
                                        top: 8,
                                        right: 4,
                                      ),
                                      child: Textformfield1(
                                        labelText: "Chest Size",
                                        readOnly: false,
                                        fieldController: controller
                                            .chestFieldController(),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                        left: 4,
                                        top: 8,
                                        right: 4,
                                      ),
                                      child: Textformfield1(
                                        labelText: "Belly Size",
                                        readOnly: false,
                                        fieldController: controller
                                            .bellyFieldController(),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                        left: 4,
                                        top: 8,
                                        right: 5,
                                      ),
                                      child: Textformfield1(
                                        labelText: "Waist Size",
                                        readOnly: false,
                                        fieldController: controller
                                            .waisttFieldController(),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                        left: 4.0,
                                        top: 8,
                                        right: 4,
                                      ),
                                      child: Textformfield1(
                                        labelText: "Phone Number",
                                        readOnly: false,
                                        fieldController: controller
                                            .phoneFieldController(),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                        left: 4.0,
                                        top: 8,
                                        right: 4,
                                      ),
                                      child: Textformfield1(
                                        labelText: "CNIC No",
                                        readOnly: false,
                                        fieldController: controller
                                            .cnicFieldController(),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 5),
                              const Align(
                                alignment: Alignment.topLeft,
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    left: 4.0,
                                    top: 4,
                                    right: 4.0,
                                  ),
                                  child: HeadingTextW500(
                                    text: "Membership Package",
                                    centerAlign: false,
                                    size: 15,
                                    color: MyColors.black,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Obx(() {
                                return GestureDetector(
                                  onTap: () {
                                    _openPackageBottomSheet();
                                  },
                                  child: SizedBox(
                                    height: 48,
                                    child: Card(
                                      color: const Color(MyColors.white),
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadiusGeometry.circular(8),
                                        side: const BorderSide(
                                          width: 1,
                                          color: Color(MyColors.grayUnFocus),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              left: 10.0,
                                            ),
                                            child: HeadingTextW500(
                                              text: dropdownvalue.value,
                                              centerAlign: false,
                                              size: 14,
                                              color: MyColors.black,
                                            ),
                                          ),
                                          const Padding(
                                            padding: EdgeInsets.only(
                                              right: 12.0,
                                            ),
                                            child: Icon(
                                              Icons.arrow_drop_down,
                                              color: Color(
                                                MyColors.grayUnFocus,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              }),
                              allowToAssignTrainer
                                  ? const SizedBox(height: 5)
                                  : const SizedBox(),
                              allowToAssignTrainer
                                  ? const Align(
                                      alignment: Alignment.topLeft,
                                      child: Padding(
                                        padding: EdgeInsets.only(left: 4.0),
                                        child: HeadingTextW500(
                                          text: "Trainer",
                                          centerAlign: false,
                                          size: 15,
                                          color: MyColors.black,
                                        ),
                                      ),
                                    )
                                  : const SizedBox(),

                              allowToAssignTrainer
                                  ? const SizedBox(height: 2)
                                  : const SizedBox(),
                              allowToAssignTrainer
                                  ? Obx(() {
                                      return GestureDetector(
                                        onTap: () {
                                          _openTrainerBottomSheet();
                                        },
                                        child: SizedBox(
                                          height: 48,
                                          child: Card(
                                            color: const Color(MyColors.white),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadiusGeometry.circular(
                                                    8,
                                                  ),
                                              side: const BorderSide(
                                                width: 1,
                                                color: Color(
                                                  MyColors.grayUnFocus,
                                                ),
                                              ),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        left: 10.0,
                                                      ),
                                                  child: HeadingTextW500(
                                                    text: trainerdropdownvalue
                                                        .value,
                                                    centerAlign: false,
                                                    size: 14,
                                                    color: MyColors.black,
                                                  ),
                                                ),
                                                const Padding(
                                                  padding: EdgeInsets.only(
                                                    right: 12.0,
                                                  ),
                                                  child: Icon(
                                                    Icons.arrow_drop_down,
                                                    color: Color(
                                                      MyColors.grayUnFocus,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    })
                                  : const SizedBox(),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                          child: Column(
                            children: [
                              Column(
                                children: [
                                  const Align(
                                    alignment: Alignment.topLeft,
                                    child: Padding(
                                      padding: EdgeInsets.only(left: 4.0),
                                      child: HeadingTextW500(
                                        text: "Purpose of training",
                                        centerAlign: false,
                                        size: 15,
                                        color: MyColors.black,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Obx(() {
                                    return GestureDetector(
                                      onTap: () {
                                        _openPurposeBottomSheet();
                                      },
                                      child: SizedBox(
                                        height: 48,
                                        child: Card(
                                          color: const Color(MyColors.white),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadiusGeometry.circular(
                                                  8,
                                                ),
                                            side: const BorderSide(
                                              width: 1,
                                              color: Color(
                                                MyColors.grayUnFocus,
                                              ),
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                  left: 10.0,
                                                ),
                                                child: HeadingTextW500(
                                                  text: trainingPurposeValue
                                                      .value,
                                                  centerAlign: false,
                                                  size: 14,
                                                  color: MyColors.black,
                                                ),
                                              ),
                                              const Padding(
                                                padding: EdgeInsets.only(
                                                  right: 12.0,
                                                ),
                                                child: Icon(
                                                  Icons.arrow_drop_down,
                                                  color: Color(
                                                    MyColors.grayUnFocus,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  }),
                                ],
                              ),
                              const SizedBox(height: 5),
                              Obx(() {
                                return Column(
                                  children: [
                                    const Align(
                                      alignment: Alignment.topLeft,
                                      child: Padding(
                                        padding: EdgeInsets.only(left: 4.0),
                                        child: HeadingTextW500(
                                          text: "Admission Date",
                                          centerAlign: false,
                                          size: 15,
                                          color: MyColors.black,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    GestureDetector(
                                      onTap: () {
                                        _pickDate();
                                      },
                                      child: SizedBox(
                                        height: 48,
                                        child: Card(
                                          color: const Color(MyColors.white),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadiusGeometry.circular(
                                                  8,
                                                ),
                                            side: const BorderSide(
                                              width: 1,
                                              color: Color(
                                                MyColors.grayUnFocus,
                                              ),
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                  left: 10.0,
                                                ),
                                                child: HeadingTextW500(
                                                  text:
                                                      admissionDateValue.value,
                                                  centerAlign: false,
                                                  size: 14,
                                                  color: MyColors.black,
                                                ),
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                  right: 12.0,
                                                ),
                                                child: SvgPicture.asset(
                                                  "lib/assets/icons/datepickerIcon.svg",
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              }),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Column(
                                  children: [
                                    const Align(
                                      alignment: Alignment.topLeft,
                                      child: HeadingTextW500(
                                        text: "Admision Fee",
                                        centerAlign: false,
                                        size: 15,
                                        color: MyColors.black,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 4.0),
                                      child: SizedBox(
                                        height: 40,
                                        child: TextFormField(
                                          controller: controller
                                              .firstTimeFeeFieldController(),
                                          onChanged: (value) {
                                            manageTotal();
                                          },
                                          readOnly: false,
                                          keyboardType: TextInputType.phone,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 15,
                                            color: Color(MyColors.black),
                                          ),
                                          cursorColor: const Color(
                                            MyColors.grayUnFocus,
                                          ),
                                          decoration: InputDecoration(
                                            labelText: "Admission Fee",
                                            floatingLabelBehavior:
                                                FloatingLabelBehavior.never,
                                            labelStyle: const TextStyle(
                                              color: Color.fromARGB(
                                                255,
                                                202,
                                                201,
                                                201,
                                              ),
                                              fontSize: 14,
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: const BorderSide(
                                                color: Color(
                                                  MyColors.grayUnFocus,
                                                ),
                                                width: 1,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: const BorderSide(
                                                color: Color(
                                                  MyColors.themeColor,
                                                ),
                                                width: 1,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                          ),
                                          validator: (value) {
                                            if (value == null ||
                                                value.isEmpty) {
                                              return "please Enter Name";
                                            }
                                            return null;
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Column(
                                  children: [
                                    const Align(
                                      alignment: Alignment.topLeft,
                                      child: HeadingTextW500(
                                        text: "Monthly Fee",
                                        centerAlign: false,
                                        size: 15,
                                        color: MyColors.black,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 4.0),
                                      child: SizedBox(
                                        height: 40,
                                        child: TextFormField(
                                          controller: controller
                                              .feeFieldController(),
                                          onChanged: (value) {
                                            manageTotal();
                                          },
                                          readOnly: allowToChangeFee,
                                          keyboardType: TextInputType.phone,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 15,
                                            color: Color(MyColors.black),
                                          ),
                                          cursorColor: const Color(
                                            MyColors.grayUnFocus,
                                          ),
                                          decoration: InputDecoration(
                                            labelText: "Monthly Fee",
                                            floatingLabelBehavior:
                                                FloatingLabelBehavior.never,
                                            labelStyle: const TextStyle(
                                              color: Color.fromARGB(
                                                255,
                                                202,
                                                201,
                                                201,
                                              ),
                                              fontSize: 14,
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: const BorderSide(
                                                color: Color(
                                                  MyColors.grayUnFocus,
                                                ),
                                                width: 1,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: const BorderSide(
                                                color: Color(
                                                  MyColors.themeColor,
                                                ),
                                                width: 1,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8.0),
                                            ),
                                          ),
                                          validator: (value) {
                                            if (value == null ||
                                                value.isEmpty) {
                                              return "please Enter Name";
                                            }
                                            return null;
                                          },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Textformfield1(
                                  labelText: "Total Fee",
                                  readOnly: true,
                                  fieldController: controller
                                      .totalFeeFieldController(),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Textformfield1(
                                  labelText: "Pending Fee",
                                  readOnly: false,
                                  fieldController: controller
                                      .remainingAmountFieldController(),
                                ),
                              ),
                              allowToInputTrainerFee
                                  ? Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Textformfield1(
                                        labelText: "Trainer Fee",
                                        readOnly: false,
                                        fieldController: controller
                                            .trainerFeeFieldController(),
                                      ),
                                    )
                                  : const SizedBox(),
                            ],
                          ),
                        ),
                      ),
                    ],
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
                  const SizedBox(height: 30.0),
                  SizedBox(
                    width: 300.0,
                    height: 40.0,
                    child: ElevatedButton(
                      onPressed: () async {
                        try {
                          if (controller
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
                                  .joiningdateFieldController
                                  .value
                                  .text
                                  .isNotEmpty &&
                              dropdownvalue.value.isNotEmpty &&
                              dropdownvalue.value !=
                                  "Select Training Package" &&
                              trainingPurposeValue.value.isNotEmpty &&
                              trainingPurposeValue.value !=
                                  "Select Training Purpose" &&
                              _selectedImage != null) {
                            Student student = Student();
                            student.name = controller
                                .nameFieldController()
                                .text;
                            student.fatherName = controller
                                .fatherNameFieldController()
                                .text;
                            student.phone = controller
                                .phoneFieldController()
                                .text;
                            student.age = controller.ageFieldController().text;
                            student.weight = controller
                                .weightFieldController()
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
                                .cnicFieldController()
                                .text;
                            student.package = dropdownvalue.value;
                            student.purpose = trainingPurposeValue.value;
                            student.fee = controller.feeFieldController().text;
                            student.admissionFee = controller
                                .firstTimeFeeFieldController()
                                .text;
                            student.total = controller
                                .totalFeeFieldController()
                                .text;
                            student.dueFee = controller
                                .remainingAmountFieldController()
                                .text;
                            student.joiningDate = controller
                                .joiningdateFieldController()
                                .text;
                            student.gender = controller.gender.value;
                            student.fingerprintTemplate = _fingerprintTemplate;
                            student.trainerId = selectedTrainerId;
                            student.trainerName = controller
                                .trainerFieldController()
                                .text;
                            student.trainerFee = controller
                                .trainerFeeFieldController()
                                .text;

                            if (!student.age!.isNumericOnly ||
                                !student.weight!.isNumericOnly ||
                                !student.chestSize!.isNumericOnly ||
                                !student.armSize!.isNumericOnly ||
                                !student.bellySize!.isNumericOnly ||
                                !student.waistSize!.isNumericOnly ||
                                !student.fee!.isNumericOnly ||
                                !student.admissionFee!.isNumericOnly ||
                                !student.total!.isNumericOnly ||
                                !student.dueFee!.isNumericOnly ||
                                !student.trainerFee!.isNumericOnly) {
                              Commons.showCommonDialog(
                                context,
                                "Error",
                                "Please Input correct numeric data",
                              );
                              return;
                            }
                            if (mounted) {
                              setState(() {
                                isLoading = true;
                              });
                            }
                            Commons.showProgressDialog(context);
                            String res = await controller.addStudentData(
                              student,
                              _selectedImage!,
                              context,
                            );
                            if (res == "User Created Successfully") {
                              _selectedImage = null;
                              _fingerprintTemplate = null;
                              _fingerprintCardResetKey++;
                              controller.nameFieldController.value.text = "";
                              controller.fatherNameFieldController.value.text =
                                  "";
                              controller.phoneFieldController.value.text = "";
                              controller.ageFieldController.value.text = "";
                              controller.weightFieldController.value.text = "";
                              controller.armFieldController.value.text = "0";
                              controller.chestFieldController.value.text = "0";
                              controller.bellyFieldController.value.text = "0";
                              controller.waisttFieldController.value.text = "0";
                              controller.cnicFieldController.value.text = "";
                              controller
                                      .remainingAmountFieldController
                                      .value
                                      .text =
                                  "0";
                              controller.trainerFeeFieldController.value.text =
                                  "0";
                              showAdmissionSlip(Commons.lastAddedMemberId, "");
                              // widget.onTabUpdate("viewMembers");
                            }
                            if (mounted) {
                              setState(() {
                                isLoading = false;
                              });
                            }
                          } else {
                            Commons.showCommonDialog(
                              context,
                              "Error, Fill All Data",
                              "Field cannot be empty, please fill all fields",
                            );
                          }
                        } catch (e) {
                          e.toString();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(
                          MyColors.themeColor,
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
                        "Save",
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          color: Color(MyColors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void showAdmissionSlip(String id, String name) async {
    try {
      final CheckFeeRecordsController controller = Get.put(
        CheckFeeRecordsController(),
      );
      List<StudentFee> list = await controller.fetchFeeRecords(
        id,
        name,
        context,
      );
      print(list.length);
      if (list.isNotEmpty) {
        StudentFee fee = list.elementAt(0);
        List<Pending> pendingslist = await controller.getPendingofFeeRecord(
          fee.id!,
          context,
        );
        print(pendingslist.length);
        String pending = "0";
        if (pendingslist.isNotEmpty) {
          pending = pendingslist.elementAt(0).pendingAmount!;
          showFeeSubmittedDialog(
            context,
            fee.id!,
            id,
            fee.name!,
            fee.fatherName!,
            fee.amount!,
            fee.month!,
            fee.year!,
            fee.recieveDate!,
            pending,
          );
        } else {
          showFeeSubmittedDialog(
            context,
            fee.id!,
            id,
            fee.name!,
            fee.fatherName!,
            fee.amount!,
            fee.month!,
            fee.year!,
            fee.recieveDate!,
            "0",
          );
        }
      }
    } catch (e) {
      e.printError();
    }
  }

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
      controller.joiningdateFieldController.value.text =
          admissionDateValue.value;
    }
  }

  void showFeeSubmittedDialog(
    BuildContext context,
    String recordId,
    String id,
    String name,
    String fName,
    String fee,
    String month,
    String year,
    String date,
    String remaining,
  ) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        child: SizedBox(
          width: 450,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    "lib/assets/icons/main_icon.svg",
                    width: 100,
                    height: 20,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Admission Fee Submitted",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),

                  const SizedBox(height: 20),

                  // Form Fields (Read-Only Style)
                  _infoCard("Fee ID", recordId),
                  _infoCard("Member ID", id),
                  _infoCard("Member Name", name),
                  _infoCard("Father Name", fName),
                  _infoCard("Month", "$month $year"),
                  _infoCard("Amount", fee),
                  _infoCard("Pending Amount", remaining),
                  _infoCard("Date", date),
                  _infoCard("Admin", Commons.admin.name!),

                  const SizedBox(height: 10),

                  // OK Button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 140,
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.purple,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            "OK",
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      SizedBox(
                        width: 140,
                        child: ElevatedButton(
                          onPressed: () {
                            printFeeSlip(
                              id,
                              name,
                              fName,
                              fee,
                              month,
                              year,
                              date,
                              remaining,
                              Commons.admin.name!,
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.purple,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            "Print",
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoCard(String title, String value) {
    return Container(
      width: double.infinity,
      height: 40,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 15, color: Colors.black87),
          ),
        ],
      ),
    );
  }

  Future<void> printFeeSlip(
    String id,
    String name,
    String fName,
    String fee,
    String month,
    String year,
    String date,
    String remaining,
    String takenBy,
  ) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: const PdfPageFormat(74 * PdfPageFormat.mm, double.infinity),
        margin: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 9),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              // ---- HEADER ----
              pw.Text(
                Commons.subscriber.gymName,
                maxLines: 2,
                style: pw.TextStyle(
                  fontSize: 14,
                  fontWeight: pw.FontWeight.bold,
                ),
                textAlign: pw.TextAlign.center,
              ),

              pw.SizedBox(height: 4),
              pw.Text(
                'Admission Fee Slip',
                maxLines: 2,
                style: pw.TextStyle(
                  fontSize: 11,
                  fontWeight: pw.FontWeight.bold,
                ),
                textAlign: pw.TextAlign.center,
              ),

              pw.SizedBox(height: 10),

              _dashedLine(),

              pw.SizedBox(height: 10),

              // ---- DETAIL ROWS ----
              _detailRow("Member ID", id),
              _detailRow("Member Name", name),
              _detailRow("Father Name", fName),
              _detailRow("Month", "$month $year"),
              _detailRow("Fee Amount", "Rs. $fee"),
              _detailRow("Pending", remaining),
              _detailRow("Date", date),
              _detailRow("Receive By", takenBy),

              pw.SizedBox(height: 10),

              _dashedLine(),

              pw.SizedBox(height: 16),

              // ---- FOOTER ----
              pw.Text(
                "Payment Received",
                style: pw.TextStyle(
                  fontSize: 8,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.Text(
                "Contact: ${Commons.subscriber.ownerPhone ?? "N/A"} ",
                style: pw.TextStyle(
                  fontSize: 10,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),

              pw.SizedBox(height: 5),

              pw.Text(
                "Thank you for your payment!",
                style: const pw.TextStyle(fontSize: 8),
                textAlign: pw.TextAlign.center,
              ),
              pw.Text(
                "Reciept Printed by Fitness Force Pro!",
                style: const pw.TextStyle(fontSize: 8),
                textAlign: pw.TextAlign.center,
              ),

              pw.SizedBox(height: 5),

              pw.SizedBox(height: 20),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }

  // ====== Helper widgets ======

  pw.Widget _detailRow(String title, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 4),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(title, style: const pw.TextStyle(fontSize: 10)),
          pw.Text(
            value,
            style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold),
          ),
        ],
      ),
    );
  }

  pw.Widget _dashedLine() {
    return pw.Container(
      width: double.infinity,
      child: pw.Text(
        '----------------------------------------------',
        textAlign: pw.TextAlign.center,
        style: const pw.TextStyle(fontSize: 12),
      ),
    );
  }

  void _openPackageBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Container(
          child: Column(
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: Color(MyColors.themeColor),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Container(
                        width: 40,
                        height: 4,
                        color: const Color(MyColors.white),
                      ),
                    ),
                    const Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: 14.0,
                          top: 20,
                          bottom: 20,
                        ),
                        child: HeadingTextW600(
                          text: "Select Package",
                          centerAlign: false,
                          size: 21,
                          color: MyColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              ListView.separated(
                shrinkWrap: true,
                itemCount: packageDropDitems.length,
                separatorBuilder: (_, __) =>
                    Divider(height: 0.5, color: Colors.grey.withOpacity(0.7)),
                itemBuilder: (context, index) {
                  final item = packageDropDitems[index];
                  return InkWell(
                    onTap: () {
                      dropdownvalue.value = item;
                      if (index == 0) {
                        controller.feeFieldController.value.text = standardFee;
                      } else {
                        controller.feeFieldController.value.text = premiumFee;
                      }
                      settotalFee(
                        controller.firstTimeFeeFieldController.value.text,
                      );
                      Get.back();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          HeadingTextW500(
                            text: packageDropDitems[index],
                            centerAlign: false,
                            size: 16,
                            color: MyColors.black,
                          ),
                          index == 0
                              ? HeadingTextW500(
                                  text: "Rs $standardFee",
                                  centerAlign: false,
                                  size: 16,
                                  color: MyColors.black,
                                )
                              : HeadingTextW500(
                                  text: "Rs $premiumFee",
                                  centerAlign: false,
                                  size: 16,
                                  color: MyColors.black,
                                ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _openTrainerBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Container(
          child: Column(
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: Color(MyColors.themeColor),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Container(
                        width: 40,
                        height: 4,
                        color: const Color(MyColors.white),
                      ),
                    ),
                    const Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: 14.0,
                          top: 20,
                          bottom: 20,
                        ),
                        child: HeadingTextW600(
                          text: "Select Trainer",
                          centerAlign: false,
                          size: 21,
                          color: MyColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              ListView.separated(
                shrinkWrap: true,
                itemCount: trainerDropDitems.length,
                separatorBuilder: (_, __) =>
                    Divider(height: 0.5, color: Colors.grey.withOpacity(0.7)),
                itemBuilder: (context, index) {
                  final item = trainerDropDitems[index];
                  return InkWell(
                    onTap: () {
                      trainerdropdownvalue.value = item;
                      controller.trainerFieldController.value.text =
                          trainerdropdownvalue.value;
                      selectedTrainerId = trainerDropDitemIds[index];
                      Get.back();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          HeadingTextW500(
                            text: trainerDropDitems[index],
                            centerAlign: false,
                            size: 16,
                            color: MyColors.black,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _openPurposeBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Column(
          children: [
            Container(
              decoration: const BoxDecoration(
                color: Color(MyColors.themeColor),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: Container(
                      width: 40,
                      height: 4,
                      color: const Color(MyColors.white),
                    ),
                  ),
                  const Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: EdgeInsets.only(left: 14.0, top: 20, bottom: 20),
                      child: HeadingTextW600(
                        text: "Purpose of Training",
                        centerAlign: false,
                        size: 21,
                        color: MyColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ListView.separated(
              shrinkWrap: true,
              itemCount: trainingPurposeDropDitems.length,
              separatorBuilder: (_, __) =>
                  Divider(height: 0.5, color: Colors.grey.withOpacity(0.7)),
              itemBuilder: (context, index) {
                final item = trainingPurposeDropDitems[index];
                return InkWell(
                  onTap: () {
                    trainingPurposeValue.value = item;
                    Get.back();
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: HeadingTextW500(
                      text: trainingPurposeDropDitems[index],
                      centerAlign: false,
                      size: 16,
                      color: MyColors.black,
                    ),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  void settotalFee(String value) {
    if (value.isNotEmpty && value.isNumericOnly) {
      int total =
          int.parse(value) +
          int.parse(controller.feeFieldController.value.text);
      controller.totalFeeFieldController.value.text = total.toString();
    }
  }

  Future<void> getsSaveData() async {
    Get.delete<AddNewStudentController>();
    controller = Get.put(AddNewStudentController());
    Settings? settings = await Dbfunctions.getSettings();
    if (settings != null) {
      allowToChangeFee = settings.allowAdminToChangeFee == "1" ? true : false;
      allowToAssignTrainer = settings.allowAdminToAssignTrainer == "1"
          ? true
          : false;
      allowToInputTrainerFee = settings.allowAdminToInputTrainerFee == "1"
          ? true
          : false;
    } else {
      allowToChangeFee = false; // default if no settings exist
      allowToAssignTrainer = false;
      allowToInputTrainerFee = false;
    }
    Future.delayed(Duration(milliseconds: 300), () async {
      if (!allowToInputTrainerFee) {
        controller.trainerFeeFieldController.value.text = "0";
      }
      if (allowToAssignTrainer) {
        Commons.showProgressDialog(Get.context!);
        allTrainers = await allTrainersController.fetchTrainers();
        Commons.hideProgressDialog();
        for (var i = 0; i < allTrainers.length; i++) {
          trainerDropDitems.add(allTrainers[i].name);
          trainerDropDitemIds.add(allTrainers[i].id);
        }
      } else {
        trainerdropdownvalue.value = "none";
        controller.trainerFieldController.value.text = "none";
      }
    });

    premiumFee = Dbfunctions.getAllMonthlyFee().first.specialTrainingAmount!;
    admFee = Dbfunctions.getAllMonthlyFee().first.admissionFeeAmount!;
    standardFee = Dbfunctions.getAllMonthlyFee().first.standardFeeAmount!;
    controller.feeFieldController.value.text = standardFee;
    int total = int.parse(admFee) + int.parse(standardFee);
    controller.firstTimeFeeFieldController.value.text = admFee;
    controller.bellyFieldController.value.text = "0";
    controller.waisttFieldController.value.text = "0";
    controller.armFieldController.value.text = "0";
    controller.chestFieldController.value.text = "0";
    controller.totalFeeFieldController.value.text = total.toString();
    setState(() {});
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

  void manageTotal() {
    try {
      int fee = int.tryParse(controller.feeFieldController.value.text) ?? 0;
      int admFee =
          int.tryParse(controller.firstTimeFeeFieldController.value.text) ?? 0;
      controller.totalFeeFieldController.value.text = (fee + admFee).toString();
    } catch (e) {}
  }
}

class ShowMembers extends StatefulWidget {
  const ShowMembers({super.key});

  @override
  State<ShowMembers> createState() => _ShowMembersState();
}

class _ShowMembersState extends State<ShowMembers> {
  Future<List<Student>> studentsFuture = Future(() => []);
  TextEditingController searchController = TextEditingController();
  final AllStudentsController controller = Get.put(AllStudentsController());
  List<Student> filteredStudents = [];
  bool isLoading = true;
  List<Student> aLLStudents = [];
  int totalRecords = 0;
  bool keepGenderSensitive = false;

  Future<List<Student>> getListAsFutureList(List<Student> list) async {
    Iterable l = list;
    return list;
  }

  @override
  void initState() {
    getStudentsList();
    super.initState();
  }

  void filterStudents(String query) {
    if (mounted) {
      setState(() {
        if (query.isEmpty) {
          filteredStudents = List.from(aLLStudents);
          studentsFuture = getListAsFutureList(filteredStudents);
          // buildPosts(filteredStudents);
        } else {
          filteredStudents = aLLStudents
              .where(
                (Student) =>
                    Student.name!.toLowerCase().contains(query.toLowerCase()),
              )
              .toList();
          studentsFuture = getListAsFutureList(filteredStudents);
          // buildPosts(filteredStudents);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Card(
          color: const Color(MyColors.white),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(12),
          ),
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: HeadingTextW700(
                        text: "Gym Members",
                        centerAlign: false,
                        size: 20,
                        color: MyColors.black,
                      ),
                    ),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.only(right: 22.0, top: 8),
                      child: SizedBox(
                        height: 45,
                        width: 440,
                        child: TextField(
                          controller: searchController,
                          cursorColor: const Color(MyColors.black),
                          style: const TextStyle(
                            color: Color(MyColors.black),
                            fontSize: 15.0,
                            fontWeight: FontWeight.w500,
                          ),
                          decoration: InputDecoration(
                            floatingLabelBehavior: FloatingLabelBehavior.never,
                            filled: true,
                            fillColor: const Color(MyColors.lightSilver),
                            hoverColor: const Color(MyColors.lightSilver),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SvgPicture.asset(
                                "lib/assets/icons/searchIcongray.svg",
                                fit: BoxFit.contain,
                              ),
                            ),
                            labelText: "Search Member By Name",
                            labelStyle: const TextStyle(
                              color: Color(MyColors.midGrayColor),
                              fontSize: 15.0,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Color(MyColors.grayUnFocus),
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Color(MyColors.grayUnFocus),
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),
                          onChanged: (value) {
                            filterStudents(
                              searchController.text,
                            ); // Pass search query to filterStudents
                          },
                        ),
                      ),
                    ),
                  ],
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 32.0, top: 8.0),
                    child: Text(
                      "Records Found: $totalRecords",
                      style: const TextStyle(
                        fontSize: 13,
                        fontFamily: 'Poppins',
                        color: Color(MyColors.midGrayColor),
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    const Expanded(
                      flex: 1,
                      child: HeadingTextW500(
                        text: "ID",
                        centerAlign: true,
                        size: 14,
                        color: MyColors.grayColor2,
                      ),
                    ),
                    const Expanded(
                      flex: 3,
                      child: HeadingTextW500(
                        text: "Member Name",
                        centerAlign: true,
                        size: 14,
                        color: MyColors.grayColor2,
                      ),
                    ),
                    const Expanded(
                      flex: 2,
                      child: HeadingTextW500(
                        text: "Membership",
                        centerAlign: true,
                        size: 14,
                        color: MyColors.grayColor2,
                      ),
                    ),
                    const Expanded(
                      flex: 2,
                      child: HeadingTextW500(
                        text: "Status",
                        centerAlign: true,
                        size: 14,
                        color: MyColors.grayColor2,
                      ),
                    ),
                    const Expanded(
                      flex: 1,
                      child: HeadingTextW500(
                        text: "Phone",
                        centerAlign: true,
                        size: 14,
                        color: MyColors.grayColor2,
                      ),
                    ),
                    Expanded(flex: 1, child: Container()),
                  ],
                ),
                isLoading
                    ? const Expanded(
                        child: Center(
                          child: CircularProgressIndicator(
                            color: Color(MyColors.themeColor),
                          ),
                        ),
                      )
                    : totalRecords == 0
                    ? const Expanded(
                        child: Center(
                          child: Text(
                            "No Records Found",
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              color: Color(MyColors.grayColor2),
                              fontWeight: FontWeight.w500,
                              fontSize: 16.0,
                            ),
                          ),
                        ),
                      )
                    : Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 12.0),
                          child: FutureBuilder<List<Student>>(
                            future: studentsFuture,
                            builder: (context, snapshot) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return const Center(
                                  child: Padding(
                                    padding: EdgeInsets.only(top: 32.0),
                                    child: CircularProgressIndicator(
                                      color: Color(MyColors.themeColor),
                                    ),
                                  ),
                                );
                              } else if (snapshot.hasError) {
                                return Center(
                                  child: Text('Error: ${snapshot.error}'),
                                );
                              } else if (!snapshot.hasData) {
                                return const Center(
                                  child: Text('No Members found.'),
                                );
                              } else {
                                final items = snapshot.data!;
                                return buildPosts(items);
                              }
                            },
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

  Widget buildPosts(List<Student> students) {
    // ListView Builder to show data in a list
    return ListView.builder(
      itemCount: students.length,
      physics: const AlwaysScrollableScrollPhysics(),
      shrinkWrap: true,
      reverse: false,
      key: ValueKey(filteredStudents.length),
      itemBuilder: (context, index) {
        final student = students[index];
        return Container(
          color: index % 2 == 0
              ? const Color(MyColors.appbackgroundColor)
              : const Color(MyColors.white),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 1,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 5.0),
                        child: Text(
                          "  ${student.localId!}: ",
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            color: Color(MyColors.black),
                            fontSize: 16.0,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    student.imageUrl != null
                        ? Expanded(
                            flex: 3,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                const SizedBox(width: 24),
                                SizedBox(
                                  height: 40,
                                  width: 40,
                                  child: ClipOval(
                                    child: PhotoViewerImage(
                                      fit: BoxFit.cover,
                                      errorWidget: (p0, p1, p2) {
                                        return const CircleAvatar(
                                          radius: 16,
                                          backgroundImage: AssetImage(
                                            "lib/assets/images/noProfileimage.jpg",
                                          ),
                                        );
                                      },
                                      borderRadius: 16,
                                      imageUrl:
                                          "${Commons.host}/Test/${student.imageUrl!}",
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      student.name!,
                                      style: const TextStyle(
                                        color: Color(MyColors.black),
                                        fontFamily: 'Poppins',
                                        fontSize: 16.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      student.fatherName!,
                                      style: const TextStyle(
                                        fontFamily: 'Poppins',
                                        color: Color(MyColors.grayColor2),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          )
                        : const CircleAvatar(
                            radius: 14,
                            backgroundImage: AssetImage(
                              "lib/assets/images/noProfileimage.jpg",
                            ),
                          ),
                    Expanded(
                      flex: 2,
                      child: Center(
                        child: HeadingTextW500(
                          text: student.package!,
                          centerAlign: false,
                          size: 14,
                          color: MyColors.black,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Center(
                        child: HeadingTextW500(
                          text: student.isActive == "1"
                              ? "Active"
                              : "Non-Active",
                          centerAlign: false,
                          size: 14,
                          color: student.isActive == "1"
                              ? MyColors.black
                              : MyColors.redColor,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Center(
                        child: HeadingTextW500(
                          text: student.phone!,
                          centerAlign: true,
                          size: 14,
                          color: MyColors.black,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: PopupMenuButton<String>(
                        icon: const Icon(Icons.more_vert, color: Colors.black),
                        onSelected: (value) {
                          if (value == 'Update') {
                            showUpdateStudentDialog(context, student);
                          } else if (value == 'Delete') {
                            showDeleteDialog(
                              student.localId!,
                              student.imageUrl!,
                            );
                          } else if (value == "view") {
                            showMemberDetailsDialog(context, student);
                            // _openViewBottomSheet(index);
                          }
                        },
                        itemBuilder: (BuildContext context) =>
                            <PopupMenuEntry<String>>[
                              const PopupMenuItem<String>(
                                value: 'view',
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.remove_red_eye_sharp,
                                      color: Color(MyColors.black),
                                    ),
                                    SizedBox(width: 8),
                                    Text("View"),
                                  ],
                                ),
                              ),
                              // if (Commons.adminType == "1")
                              const PopupMenuItem<String>(
                                value: 'Update',
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.edit,
                                      color: Color(MyColors.black),
                                    ),
                                    SizedBox(width: 8),
                                    Text("Update"),
                                  ],
                                ),
                              ),
                              const PopupMenuItem<String>(
                                value: 'Delete',
                                child: Row(
                                  children: [
                                    Icon(Icons.delete, color: Colors.red),
                                    SizedBox(width: 8),
                                    Text("Delete"),
                                  ],
                                ),
                              ),
                            ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> showDeleteDialog(String id, String image) async {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          backgroundColor: Colors.white,
          title: const Text(
            "Delete Member",
            style: TextStyle(
              color: Colors.black,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            "Are you sure you want to delete id $id",
            style: const TextStyle(
              color: Colors.black54,
              fontFamily: 'Poppins',
            ),
          ),
          actionsPadding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 8,
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text(
                "Cancel",
                style: TextStyle(
                  fontFamily: 'Poppins',
                  color: Color.fromARGB(255, 76, 73, 73),
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 223, 49, 37),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () async {
                Navigator.of(context).pop();
                Commons.showProgressDialog(context);
                bool val = await controller.deleteStudentPlease(id, image);
                if (val) {
                  getStudentsList();
                }
                // onDelete(); // perform delete action
              },
              child: const Text(
                "Delete",
                style: TextStyle(fontFamily: 'Poppins', color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  void showMemberDetailsDialog(BuildContext context, Student student) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          backgroundColor: Colors.white,
          insetPadding: const EdgeInsets.all(50),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  HeadingTextW700(
                    text: "Member Overview",
                    centerAlign: false,
                    size: 22,
                    color: MyColors.black,
                  ),
                  // Profile image
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(width: 120),
                      Padding(
                        padding: const EdgeInsets.only(left: 20.0, top: 12),
                        child: Column(
                          children: [
                            CircleAvatar(
                              radius: 45,
                              backgroundImage: student.imageUrl!.isNotEmpty
                                  ? NetworkImage(
                                      "${Commons.host}/Test/${student.imageUrl!}",
                                    )
                                  : const AssetImage(
                                          'assets/images/default_user.png',
                                        )
                                        as ImageProvider,
                            ),
                            const SizedBox(height: 12),

                            // Name
                            Text(
                              student.name!,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 21,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              student.isActive == "1" ? "Active" : "Non-Active",
                              style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'Poppins',
                                color: student.isActive == "1"
                                    ? const Color(MyColors.midGrayColor)
                                    : Colors.red,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Profile image
                          SizedBox(
                            height: 120,
                            width: 120,
                            child: QrImageView(
                              data:
                                  "id=${student.localId}&gymId=${Commons.subscriber.id}&password=${student.password}", // your text, URL, or ID
                              version: QrVersions.auto,
                              backgroundColor: Colors.white,
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.all(3.0),
                            child: HeadingTextW500(
                              text: "Mobile App Login",
                              centerAlign: false,
                              size: 15,
                              color: MyColors.black,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  // Information grid
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 3,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 8,
                    children: [
                      infoTile("ID", student.localId!),
                      infoTile("Father Name", student.fatherName!),
                      infoTile("Phone No", student.phone!),
                      infoTile("CNIC", student.cnic!),
                      infoTile("Age", "${student.age} Years"),
                      infoTile("Weight", "${student.weight} Kg"),
                      infoTile("Arm Size", "${student.armSize} inch"),
                      infoTile("Chest Size", "${student.chestSize} inch"),
                      infoTile("Belly Size", "${student.bellySize} inch"),
                      infoTile("Waist Size", "${student.waistSize} inch"),
                      infoTile("Monthly Fee", "Rs ${student.fee}"),
                      infoTile("Admission Fee", "Rs ${student.admissionFee}"),
                      infoTile("Total Fee", "Rs ${student.total}"),
                      infoTile("Purpose", student.purpose!),
                      infoTile("Package", student.package!),
                      infoTile("Next Fee Date", student.comingFeeDate!),
                      infoTile("Password", student.password!),
                      infoTile("Admission Date", student.joiningDate!),
                      infoTile("Trainer", student.trainerName!),
                      infoTile("Gender", student.gender!),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Close button
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFB250FE),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 48,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      "Close",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget infoTile(String label, String value) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 1,
            child: Text(
              "$label:",
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                fontFamily: 'Poppins',
                fontSize: 14,
                color: Colors.black,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 14,
                fontFamily: 'Poppins',
                color: Colors.black,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void getSettings() async {
    Settings? settings = await Dbfunctions.getSettings();
    if (settings != null) {
      keepGenderSensitive = settings.keepGenderSensitive == "1" ? true : false;
    } else {
      keepGenderSensitive = false;
    }
  }

  void getStudentsList() async {
    try {
      getSettings();

      aLLStudents = await controller.getAllStudentsList();
      aLLStudents = aLLStudents.reversed.toList();
      if (keepGenderSensitive) {
        await runGenderQuery();
      }
      if (mounted) {
        setState(() {
          studentsFuture = getListAsFutureList(aLLStudents);
          totalRecords = aLLStudents.length;
          isLoading = false;
        });
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<void> runGenderQuery() async {
    if (Commons.admin.gender == "Male") {
      List<Student> list = [];
      for (var i = 0; i < aLLStudents.length; i++) {
        if (aLLStudents.elementAt(i).gender == 'Male') {
          list.add(aLLStudents[i]);
        }
      }
      aLLStudents.clear();
      aLLStudents.addAll(list);
    } else {
      List<Student> list = [];
      for (var i = 0; i < aLLStudents.length; i++) {
        if (aLLStudents.elementAt(i).gender == 'Female') {
          list.add(aLLStudents[i]);
        }
      }
      aLLStudents.clear();
      aLLStudents.addAll(list);
    }
  }

  void showUpdateStudentDialog(BuildContext context, Student student) async {
    var res = await Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(8),
        ),
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.all(42),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(0),
          child: UpdateMember(student: student),
        ),
      ),
    );
    if (res == "update") {
      getStudentsList();
    }
  }
}

class UpdateMember extends StatefulWidget {
  final Student student;
  const UpdateMember({super.key, required this.student});

  @override
  State<UpdateMember> createState() => _UpdateMemberState();
}

class _UpdateMemberState extends State<UpdateMember> {
  RxString dropdownvalue = 'Select Training Package'.obs;
  RxString trainerdropdownvalue = 'Select Trainer'.obs; // ✅
  RxString trainingPurposeValue = 'Select Training Purpose'.obs;

  var packageDropDitems = ['Standard Package', 'Special Training Package'];
  var trainerDropDitems = []; // ✅
  var trainerDropDitemIds = []; // ✅
  var trainingPurposeDropDitems = [
    'Casual Daily Workout',
    'Body Building',
    'Weight Loss',
  ];

  List<Trainer> allTrainers = [];
  late Student student;
  AddNewStudentController controller = Get.put(AddNewStudentController());
  AllTrainersController allTrainersController = Get.put(
    AllTrainersController(),
  );

  String standardFee = "";
  String admFee = "";
  String premiumFee = "";
  File? _selectedImage;
  RxString imageUrl = "".obs;
  RxString admissionDateValue = "".obs;
  bool allowToChangeFee = false;
  bool allowToAssignTrainer = false; // ✅
  bool allowToInputTrainerFee = false; // ✅
  String selectedTrainerId = ""; // ✅

  @override
  void initState() {
    manageInit();
    super.initState();
  }

  void manageTotal() {
    try {
      int fee = int.tryParse(controller.feeFieldController.value.text) ?? 0;
      int admFee =
          int.tryParse(controller.firstTimeFeeFieldController.value.text) ?? 0;
      controller.totalFeeFieldController.value.text = (fee + admFee).toString();
    } catch (e) {}
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Card(
        color: const Color(MyColors.white),
        margin: const EdgeInsets.all(10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10),
        ),
        child: Form(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: <Widget>[
                // Profile image
                _selectedImage != null
                    ? Stack(
                        children: [
                          CircleAvatar(
                            radius: 50,
                            backgroundImage: FileImage(_selectedImage!),
                          ),
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: GestureDetector(
                              onTap: pickImage,
                              child: SvgPicture.asset(
                                "lib/assets/images/changePhotoIcon.svg",
                                height: 22,
                                width: 22,
                              ),
                            ),
                          ),
                        ],
                      )
                    : Stack(
                        children: [
                          Obx(
                            () => CircleAvatar(
                              radius: 50,
                              backgroundImage: NetworkImage(imageUrl.value),
                            ),
                          ),
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: GestureDetector(
                              onTap: pickImage,
                              child: SvgPicture.asset(
                                "lib/assets/icons/imagepickerIcon.svg",
                                height: 22,
                                width: 22,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ],
                      ),

                // Active switch
                Padding(
                  padding: const EdgeInsets.only(left: 12.0, top: 8, bottom: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      HeadingTextW500(
                        text: student.isActive == "1" ? "Active" : "Non-Active",
                        centerAlign: false,
                        size: 16,
                        color: MyColors.black,
                      ),
                      const SizedBox(width: 8),
                      Switch(
                        activeColor: const Color(MyColors.themeColor),
                        value: student.isActive == "1",
                        onChanged: (newValue) {
                          student.isActive = newValue ? "1" : "0";
                          setState(() {});
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  children: [
                    // LEFT COLUMN
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8, right: 8),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.all(4),
                                    child: Textformfield1(
                                      labelText: "Member Name",
                                      readOnly: false,
                                      fieldController: controller
                                          .nameFieldController(),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.all(4),
                              child: Textformfield1(
                                labelText: "Member FatherName",
                                readOnly: false,
                                fieldController: controller
                                    .fatherNameFieldController(),
                              ),
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.all(4),
                                    child: Textformfield1(
                                      labelText: "Member Age",
                                      readOnly: false,
                                      fieldController: controller
                                          .ageFieldController(),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.all(4),
                                    child: Textformfield1(
                                      labelText: "Weight in kgs",
                                      readOnly: false,
                                      fieldController: controller
                                          .weightFieldController(),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.all(4),
                                    child: Textformfield1(
                                      labelText: "Arm Size",
                                      readOnly: false,
                                      fieldController: controller
                                          .armFieldController(),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.all(4),
                                    child: Textformfield1(
                                      labelText: "Chest Size",
                                      readOnly: false,
                                      fieldController: controller
                                          .chestFieldController(),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.all(4),
                                    child: Textformfield1(
                                      labelText: "Belly Size",
                                      readOnly: false,
                                      fieldController: controller
                                          .bellyFieldController(),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.all(4),
                                    child: Textformfield1(
                                      labelText: "Waist Size",
                                      readOnly: false,
                                      fieldController: controller
                                          .waisttFieldController(),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.all(4),
                                    child: Textformfield1(
                                      labelText: "Phone Number",
                                      readOnly: false,
                                      fieldController: controller
                                          .phoneFieldController(),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.all(4),
                                    child: Textformfield1(
                                      labelText: "CNIC No",
                                      readOnly: false,
                                      fieldController: controller
                                          .cnicFieldController(),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),

                            // Package dropdown
                            const Align(
                              alignment: Alignment.topLeft,
                              child: Padding(
                                padding: EdgeInsets.only(left: 4),
                                child: HeadingTextW500(
                                  text: "Membership Package",
                                  centerAlign: false,
                                  size: 15,
                                  color: MyColors.black,
                                ),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Obx(
                              () => GestureDetector(
                                onTap: _openPackageBottomSheet,
                                child: SizedBox(
                                  height: 48,
                                  child: Card(
                                    color: const Color(MyColors.white),
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(8),
                                      side: const BorderSide(
                                        width: 1,
                                        color: Color(MyColors.grayUnFocus),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: 10,
                                          ),
                                          child: HeadingTextW500(
                                            text: dropdownvalue.value,
                                            centerAlign: false,
                                            size: 14,
                                            color: MyColors.black,
                                          ),
                                        ),
                                        const Padding(
                                          padding: EdgeInsets.only(right: 12),
                                          child: Icon(
                                            Icons.arrow_drop_down,
                                            color: Color(MyColors.grayUnFocus),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // RIGHT COLUMN
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8, right: 8),
                        child: Column(
                          children: [
                            const SizedBox(height: 1),

                            // Purpose dropdown
                            const Align(
                              alignment: Alignment.topLeft,
                              child: Padding(
                                padding: EdgeInsets.only(left: 4),
                                child: HeadingTextW500(
                                  text: "Purpose of training",
                                  centerAlign: false,
                                  size: 15,
                                  color: MyColors.black,
                                ),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Obx(
                              () => GestureDetector(
                                onTap: _openPurposeBottomSheet,
                                child: SizedBox(
                                  height: 48,
                                  child: Card(
                                    color: const Color(MyColors.white),
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(8),
                                      side: const BorderSide(
                                        width: 1,
                                        color: Color(MyColors.grayUnFocus),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: 10,
                                          ),
                                          child: HeadingTextW500(
                                            text: trainingPurposeValue.value,
                                            centerAlign: false,
                                            size: 14,
                                            color: MyColors.black,
                                          ),
                                        ),
                                        const Padding(
                                          padding: EdgeInsets.only(right: 12),
                                          child: Icon(
                                            Icons.arrow_drop_down,
                                            color: Color(MyColors.grayUnFocus),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 5),

                            // Admission Fee
                            Padding(
                              padding: const EdgeInsets.all(4),
                              child: Column(
                                children: [
                                  const Align(
                                    alignment: Alignment.topLeft,
                                    child: HeadingTextW500(
                                      text: "Admision Fee",
                                      centerAlign: false,
                                      size: 15,
                                      color: MyColors.black,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: SizedBox(
                                      height: 40,
                                      child: TextFormField(
                                        controller: controller
                                            .firstTimeFeeFieldController(),
                                        onChanged: (value) => manageTotal(),
                                        keyboardType: TextInputType.phone,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 15,
                                          color: Color(MyColors.black),
                                        ),
                                        cursorColor: const Color(
                                          MyColors.grayUnFocus,
                                        ),
                                        decoration: InputDecoration(
                                          labelText: "Admission Fee",
                                          floatingLabelBehavior:
                                              FloatingLabelBehavior.never,
                                          labelStyle: const TextStyle(
                                            color: Color.fromARGB(
                                              255,
                                              202,
                                              201,
                                              201,
                                            ),
                                            fontSize: 14,
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: const BorderSide(
                                              color: Color(
                                                MyColors.grayUnFocus,
                                              ),
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: const BorderSide(
                                              color: Color(MyColors.themeColor),
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 5),

                            // Monthly Fee
                            Padding(
                              padding: const EdgeInsets.all(4),
                              child: Column(
                                children: [
                                  const Align(
                                    alignment: Alignment.topLeft,
                                    child: HeadingTextW500(
                                      text: "Monthly Fee",
                                      centerAlign: false,
                                      size: 15,
                                      color: MyColors.black,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: SizedBox(
                                      height: 40,
                                      child: TextFormField(
                                        controller: controller
                                            .feeFieldController(),
                                        onChanged: (value) => manageTotal(),
                                        readOnly: allowToChangeFee,
                                        keyboardType: TextInputType.phone,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 15,
                                          color: Color(MyColors.black),
                                        ),
                                        cursorColor: const Color(
                                          MyColors.grayUnFocus,
                                        ),
                                        decoration: InputDecoration(
                                          labelText: "Monthly Fee",
                                          floatingLabelBehavior:
                                              FloatingLabelBehavior.never,
                                          labelStyle: const TextStyle(
                                            color: Color.fromARGB(
                                              255,
                                              202,
                                              201,
                                              201,
                                            ),
                                            fontSize: 14,
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: const BorderSide(
                                              color: Color(
                                                MyColors.grayUnFocus,
                                              ),
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: const BorderSide(
                                              color: Color(MyColors.themeColor),
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.all(4),
                              child: Textformfield1(
                                labelText: "Total Fee",
                                readOnly: false,
                                fieldController: controller
                                    .totalFeeFieldController(),
                              ),
                            ),

                            // ✅ Trainer Fee — same as AddNewMember
                            allowToInputTrainerFee
                                ? Padding(
                                    padding: const EdgeInsets.all(4),
                                    child: Textformfield1(
                                      labelText: "Trainer Fee",
                                      readOnly: false,
                                      fieldController: controller
                                          .trainerFeeFieldController(),
                                    ),
                                  )
                                : const SizedBox(),
                            allowToAssignTrainer
                                ? const SizedBox(height: 5)
                                : const SizedBox(),
                            allowToAssignTrainer
                                ? const Align(
                                    alignment: Alignment.topLeft,
                                    child: Padding(
                                      padding: EdgeInsets.only(left: 4),
                                      child: HeadingTextW500(
                                        text: "Trainer",
                                        centerAlign: false,
                                        size: 15,
                                        color: MyColors.black,
                                      ),
                                    ),
                                  )
                                : const SizedBox(),
                            allowToAssignTrainer
                                ? const SizedBox(height: 2)
                                : const SizedBox(),
                            allowToAssignTrainer
                                ? Obx(
                                    () => GestureDetector(
                                      onTap: _openTrainerBottomSheet,
                                      child: SizedBox(
                                        height: 48,
                                        child: Card(
                                          color: const Color(MyColors.white),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadiusGeometry.circular(
                                                  8,
                                                ),
                                            side: const BorderSide(
                                              width: 1,
                                              color: Color(
                                                MyColors.grayUnFocus,
                                              ),
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                  left: 10,
                                                ),
                                                child: HeadingTextW500(
                                                  text: trainerdropdownvalue
                                                      .value,
                                                  centerAlign: false,
                                                  size: 14,
                                                  color: MyColors.black,
                                                ),
                                              ),
                                              const Padding(
                                                padding: EdgeInsets.only(
                                                  right: 12,
                                                ),
                                                child: Icon(
                                                  Icons.arrow_drop_down,
                                                  color: Color(
                                                    MyColors.grayUnFocus,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                : const SizedBox(),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                // Gender checkboxes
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

                const SizedBox(height: 35),

                // Update button
                SizedBox(
                  width: 300,
                  height: 40,
                  child: ElevatedButton(
                    onPressed: () async {
                      try {
                        if (controller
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
                                .feeFieldController
                                .value
                                .text
                                .isNotEmpty &&
                            dropdownvalue.value != "Select Training Package" &&
                            trainingPurposeValue.value !=
                                "Select Training Purpose") {
                          student.name = controller.nameFieldController().text;
                          student.fatherName = controller
                              .fatherNameFieldController()
                              .text;
                          student.phone = controller
                              .phoneFieldController()
                              .text;
                          student.age = controller.ageFieldController().text;
                          student.weight = controller
                              .weightFieldController()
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
                          student.cnic = controller.cnicFieldController().text;
                          student.package = dropdownvalue.value;
                          student.purpose = trainingPurposeValue.value;
                          student.fee = controller.feeFieldController().text;
                          student.admissionFee = controller
                              .firstTimeFeeFieldController()
                              .text;
                          student.total = controller
                              .totalFeeFieldController()
                              .text;
                          student.gender = controller.gender.value;
                          student.trainerId = selectedTrainerId; // ✅
                          student.trainerName = controller
                              .trainerFieldController()
                              .text; // ✅
                          student.trainerFee = controller
                              .trainerFeeFieldController()
                              .text; // ✅

                          if (!student.age!.isNumericOnly ||
                              !student.weight!.isNumericOnly ||
                              !student.chestSize!.isNumericOnly ||
                              !student.armSize!.isNumericOnly ||
                              !student.bellySize!.isNumericOnly ||
                              !student.waistSize!.isNumericOnly ||
                              !student.fee!.isNumericOnly ||
                              !student.admissionFee!.isNumericOnly ||
                              !student.trainerFee!.isNumericOnly ||
                              !student.total!.isNumericOnly) {
                            Commons.showCommonDialog(
                              context,
                              "Error",
                              "Please Input correct numeric data",
                            );
                            return;
                          }

                          Commons.showProgressDialog(context);
                          String res = await controller.editStudent(
                            student,
                            _selectedImage,
                          );
                          if (res == "success") {}
                        } else {
                          Commons.showCommonDialog(
                            context,
                            "Error, Fill All Data",
                            "Field cannot be empty, please fill all fields",
                          );
                        }
                      } catch (e) {
                        e.toString();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(MyColors.themeColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      side: BorderSide(color: Colors.grey.shade300),
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 20,
                      ),
                    ),
                    child: const Text(
                      "Update",
                      style: TextStyle(
                        fontSize: 14,
                        fontFamily: 'Poppins',
                        color: Color(MyColors.white),
                      ),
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

  // ✅ Trainer bottom sheet — exact copy from AddNewMember
  void _openTrainerBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Column(
          children: [
            Container(
              decoration: const BoxDecoration(
                color: Color(MyColors.themeColor),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(6),
                    child: Container(
                      width: 40,
                      height: 4,
                      color: const Color(MyColors.white),
                    ),
                  ),
                  const Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: EdgeInsets.only(left: 14, top: 20, bottom: 20),
                      child: HeadingTextW600(
                        text: "Select Trainer",
                        centerAlign: false,
                        size: 21,
                        color: MyColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ListView.separated(
              shrinkWrap: true,
              itemCount: trainerDropDitems.length,
              separatorBuilder: (_, __) =>
                  Divider(height: 0.5, color: Colors.grey.withOpacity(0.7)),
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    trainerdropdownvalue.value = trainerDropDitems[index];
                    controller.trainerFieldController.value.text =
                        trainerDropDitems[index];
                    selectedTrainerId = trainerDropDitemIds[index]; // ✅
                    Get.back();
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: HeadingTextW500(
                      text: trainerDropDitems[index],
                      centerAlign: false,
                      size: 16,
                      color: MyColors.black,
                    ),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  void _openPackageBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Column(
          children: [
            Container(
              decoration: const BoxDecoration(
                color: Color(MyColors.themeColor),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(6),
                    child: Container(
                      width: 40,
                      height: 4,
                      color: const Color(MyColors.white),
                    ),
                  ),
                  const Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: EdgeInsets.only(left: 14, top: 20, bottom: 20),
                      child: HeadingTextW600(
                        text: "Select Package",
                        centerAlign: false,
                        size: 21,
                        color: MyColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ListView.separated(
              shrinkWrap: true,
              itemCount: packageDropDitems.length,
              separatorBuilder: (_, __) =>
                  Divider(height: 0.5, color: Colors.grey.withOpacity(0.7)),
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    dropdownvalue.value = packageDropDitems[index];
                    controller.feeFieldController.value.text = index == 0
                        ? standardFee
                        : premiumFee;
                    manageTotal();
                    Get.back();
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        HeadingTextW500(
                          text: packageDropDitems[index],
                          centerAlign: false,
                          size: 16,
                          color: MyColors.black,
                        ),
                        HeadingTextW500(
                          text: index == 0
                              ? "Rs $standardFee"
                              : "Rs $premiumFee",
                          centerAlign: false,
                          size: 16,
                          color: MyColors.black,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  void _openPurposeBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Column(
          children: [
            Container(
              decoration: const BoxDecoration(
                color: Color(MyColors.themeColor),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(6),
                    child: Container(
                      width: 40,
                      height: 4,
                      color: const Color(MyColors.white),
                    ),
                  ),
                  const Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: EdgeInsets.only(left: 14, top: 20, bottom: 20),
                      child: HeadingTextW600(
                        text: "Purpose of Training",
                        centerAlign: false,
                        size: 21,
                        color: MyColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ListView.separated(
              shrinkWrap: true,
              itemCount: trainingPurposeDropDitems.length,
              separatorBuilder: (_, __) =>
                  Divider(height: 0.5, color: Colors.grey.withOpacity(0.7)),
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    trainingPurposeValue.value =
                        trainingPurposeDropDitems[index];
                    Get.back();
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: HeadingTextW500(
                      text: trainingPurposeDropDitems[index],
                      centerAlign: false,
                      size: 16,
                      color: MyColors.black,
                    ),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> pickImage() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
    );
    if (result != null && result.files.single.path != null) {
      if (mounted)
        setState(() => _selectedImage = File(result.files.single.path!));
    }
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      admissionDateValue.value = "${picked.day}-${picked.month}-${picked.year}";
      admissionDateValue.value = Commons.convertDateFormat(
        admissionDateValue.value,
      );
      controller.joiningdateFieldController.value.text =
          admissionDateValue.value;
    }
  }

  void manageInit() async {
    student = widget.student;
    allTrainers = await allTrainersController.fetchTrainers();
    premiumFee = Dbfunctions.getAllMonthlyFee().first.specialTrainingAmount!;
    admFee = Dbfunctions.getAllMonthlyFee().first.admissionFeeAmount!;
    standardFee = Dbfunctions.getAllMonthlyFee().first.standardFeeAmount!;

    Settings? settings = await Dbfunctions.getSettings();
    if (settings != null) {
      allowToChangeFee = settings.allowAdminToChangeFee == "1";
      allowToAssignTrainer = settings.allowAdminToAssignTrainer == "1"; // ✅
      allowToInputTrainerFee = settings.allowAdminToInputTrainerFee == "1"; // ✅
    }

    // ✅ Load trainers same as AddNewMember
    if (allowToAssignTrainer) {
      for (var i = 0; i < allTrainers.length; i++) {
        trainerDropDitems.add(allTrainers[i].name);
        trainerDropDitemIds.add(allTrainers[i].id);
      }
    }

    // Pre-fill all fields
    controller.nameFieldController.value.text = student.name ?? '';
    controller.fatherNameFieldController.value.text = student.fatherName ?? '';
    controller.phoneFieldController.value.text = student.phone ?? '';
    controller.cnicFieldController.value.text = student.cnic ?? '';
    controller.ageFieldController.value.text = student.age ?? '';
    controller.weightFieldController.value.text = student.weight ?? '';
    controller.chestFieldController.value.text = student.chestSize ?? '';
    controller.bellyFieldController.value.text = student.bellySize ?? '';
    controller.waisttFieldController.value.text = student.waistSize ?? '';
    controller.armFieldController.value.text = student.armSize ?? '';
    controller.feeFieldController.value.text = student.fee ?? '';
    controller.firstTimeFeeFieldController.value.text =
        student.admissionFee ?? '';
    controller.totalFeeFieldController.value.text = student.total ?? '';
    controller.trainerFeeFieldController.value.text =
        student.trainerFee ?? ''; // ✅
    controller.trainerFieldController.value.text =
        student.trainerName ?? ''; // ✅
    controller.gender.value = student.gender ?? 'Male';

    // ✅ Pre-select trainer in dropdown
    trainerdropdownvalue.value = student.trainerName ?? 'Select Trainer';
    selectedTrainerId = student.trainerId ?? '';

    admissionDateValue.value = student.joiningDate ?? '';
    trainingPurposeValue.value = student.purpose ?? 'Select Training Purpose';
    dropdownvalue.value = student.package ?? 'Select Training Package';
    imageUrl.value = "${Commons.host}/Test/${student.imageUrl ?? ''}";

    setState(() {});
  }
}
