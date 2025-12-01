import 'dart:math';

import 'package:autocomplete_textfield/autocomplete_textfield.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/controllers/CheckFeeRecordsController.dart';
import 'package:fitness_force_desktop_app/models/Pending.dart';
import 'package:fitness_force_desktop_app/views/screens/CheckFeeRecords.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW600.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/controllers/AddFeeRecordController.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/Texts/Heading2.dart';
import 'package:fitness_force_desktop_app/controllers/AllStudentsController.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:fitness_force_desktop_app/views/screens/AllStudents.dart';
import 'package:fitness_force_desktop_app/views/widgets/TextFormField1.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:photo_viewer/photo_viewer.dart';
import 'dart:convert';


class AddFeeRecord extends StatefulWidget {
  const AddFeeRecord({super.key});

  @override
  State<AddFeeRecord> createState() => _AddFeeRecordState();
}

class _AddFeeRecordState extends State<AddFeeRecord> {
  GlobalKey<AutoCompleteTextFieldState<String>> key = GlobalKey();
  SimpleAutoCompleteTextField? textField;
  final AddFeeRecordController controller = Get.put(AddFeeRecordController());
  final AllStudentsController allStudentsController = Get.put(
    AllStudentsController(),
  );
  List<Student> filteredStudents = [];
  bool showSuggessions = false;
  List<Student> aLLStudents = [];
  final _formKey = GlobalKey<FormState>();
  bool isLoading = true;
  String selectedStudentImage = "";

  String monthDropdownvalue = 'Month';
  var monthDropDitems = [
    'January',
    'Febuary',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  String yearDropDownvalue = 'Year';
  var yearDropDitems = [
    '2025',
    '2026',
    '2027',
    '2028',
    '2029',
    '2030',
    '2031',
    '2032',
    '2033',
    '2034',
    '2035',
    '2036',
    '2037',
    '2038',
    '2039',
    '2040',
    '2041',
    '2042',
    '2043',
    '2044',
    '2045',
    '2046',
    '2047',
    '2048',
    '2049',
    '2050',
  ];

  Future<void> getAlltudentsFunc() async {
    aLLStudents = await allStudentsController.getAllStudentsList();
    filteredStudents.addAll(aLLStudents);
    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  final CheckFeeRecordsController checkFeeRecordsController = Get.put(
    CheckFeeRecordsController(),
  );

  String standardFee = "";
  String admFee = "";
  String premiumFee = "";

  @override
  void initState() {
    // it will call when frontend view is ready and shown
    super.initState();
    controller.setAdminName();
    controller.getsSaveData();
    getAlltudentsFunc(); //check if has need to call
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(6),
        child: Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(10),
          ),
          child: Column(
            children: [
              // Top Row with Back Button and Heading
              // Member Search and Form
              isLoading
                  ? const Expanded(
                      child: Center(
                        child: CircularProgressIndicator(
                          color: Color(MyColors.themeColor),
                        ),
                      ),
                    )
                  : Stack(
                      children: [
                        Column(
                          children: [
                            SizedBox(
                              height: MediaQuery.of(context).size.height / 8,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  const SizedBox(width: 10.0),
                                  // Right Column: Member Details Form
                                  Expanded(
                                    child: Form(
                                      key: _formKey,
                                      child: Column(
                                        children: [
                                          SizedBox(
                                            width: MediaQuery.of(
                                              context,
                                            ).size.width,
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                          left: 12.0,
                                                          right: 12,
                                                          top: 5,
                                                        ),
                                                    child: Textformfield1(
                                                      labelText: "Member ID",
                                                      readOnly: true,
                                                      fieldController: controller
                                                          .idFieldController(),
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                          left: 12.0,
                                                          right: 12,
                                                          top: 5,
                                                        ),
                                                    child: Textformfield1(
                                                      labelText: "Fee",
                                                      readOnly: true,
                                                      fieldController: controller
                                                          .feeFieldController(),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        left: 12.0,
                                                        right: 12,
                                                        top: 5,
                                                      ),
                                                  child: Textformfield1(
                                                    labelText: "Member Name",
                                                    readOnly: true,
                                                    fieldController: controller
                                                        .nameFieldController(),
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        left: 12.0,
                                                        right: 12,
                                                        top: 5,
                                                      ),
                                                  child: Textformfield1(
                                                    labelText: "Remaining",
                                                    readOnly: false,
                                                    fieldController: controller
                                                        .remainingFieldController(),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 5),
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        left: 12.0,
                                                        right: 12,
                                                        top: 5,
                                                      ),
                                                  child: Textformfield1(
                                                    labelText:
                                                        "Member FatherName",
                                                    readOnly: true,
                                                    fieldController: controller
                                                        .fatherNameFieldController(),
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        left: 12.0,
                                                        right: 12,
                                                        top: 5,
                                                      ),
                                                  child: Textformfield1(
                                                    labelText: "Receiving Date",
                                                    readOnly: true,
                                                    fieldController: controller
                                                        .dateFieldController(),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 8.0),
                                          Row(
                                            children: [
                                              const SizedBox(width: 20.0),
                                              // Expanded(
                                              //   child: Row(
                                              //     children: [
                                              //       SizedBox(
                                              //         height: 50.0,
                                              //         width: 150.0,
                                              //         child: DropdownButtonFormField<String>(
                                              //           value:
                                              //               monthDropdownvalue,
                                              //           decoration: const InputDecoration(
                                              //             labelText:
                                              //                 "", // Optional label
                                              //             labelStyle: TextStyle(
                                              //               color: Color(
                                              //                 MyColors
                                              //                     .themeBlueColor,
                                              //               ),
                                              //               fontSize: 14,
                                              //             ),
                                              //             enabledBorder: OutlineInputBorder(
                                              //               borderRadius:
                                              //                   BorderRadius.all(
                                              //                     Radius.circular(
                                              //                       10,
                                              //                     ),
                                              //                   ),
                                              //               borderSide: BorderSide(
                                              //                 width: 2.0,
                                              //                 color: Color(
                                              //                   MyColors
                                              //                       .themeBlueColor,
                                              //                 ),
                                              //               ),
                                              //             ),
                                              //             focusedBorder: OutlineInputBorder(
                                              //               borderRadius:
                                              //                   BorderRadius.all(
                                              //                     Radius.circular(
                                              //                       10,
                                              //                     ),
                                              //                   ),
                                              //               borderSide: BorderSide(
                                              //                 width: 2.0,
                                              //                 color: Color(
                                              //                   MyColors
                                              //                       .themeBlueColor,
                                              //                 ),
                                              //               ),
                                              //             ),

                                              //             filled: true,
                                              //             fillColor: Color(
                                              //               MyColors
                                              //                   .themeBlueColor,
                                              //             ), // Background color
                                              //           ),
                                              //           iconEnabledColor:
                                              //               Colors.white,
                                              //           dropdownColor: const Color(
                                              //             MyColors
                                              //                 .themeBlueColor,
                                              //           ), // Dropdown menu background color
                                              //           items: monthDropDitems.map((
                                              //             String option,
                                              //           ) {
                                              //             return DropdownMenuItem<
                                              //               String
                                              //             >(
                                              //               value: option,
                                              //               child: Text(
                                              //                 option,
                                              //                 style: const TextStyle(
                                              //                   color: Colors
                                              //                       .white,
                                              //                 ),
                                              //               ),
                                              //             );
                                              //           }).toList(),
                                              //           onChanged:
                                              //               (
                                              //                 String?
                                              //                 newValue,
                                              //               ) {
                                              //                 if (mounted) {
                                              //                   setState(() {
                                              //                     monthDropdownvalue =
                                              //                         newValue!;
                                              //                   });
                                              //                 }
                                              //               },
                                              //           validator: (value) =>
                                              //               value == null
                                              //               ? "Please select an option"
                                              //               : null,
                                              //         ),
                                              //       ),
                                              //       const SizedBox(
                                              //         width: 12.0,
                                              //       ),
                                              //       SizedBox(
                                              //         height: 50.0,
                                              //         width: 150.0,
                                              //         child: DropdownButtonFormField<String>(
                                              //           value:
                                              //               yearDropDownvalue,
                                              //           decoration: const InputDecoration(
                                              //             labelText:
                                              //                 "mohtin", // Optional label
                                              //             labelStyle: TextStyle(
                                              //               color: Color(
                                              //                 MyColors
                                              //                     .themeBlueColor,
                                              //               ),
                                              //               fontSize: 14,
                                              //             ),
                                              //             enabledBorder: OutlineInputBorder(
                                              //               borderRadius:
                                              //                   BorderRadius.all(
                                              //                     Radius.circular(
                                              //                       10,
                                              //                     ),
                                              //                   ),
                                              //               borderSide: BorderSide(
                                              //                 width: 2.0,
                                              //                 color: Color(
                                              //                   MyColors
                                              //                       .themeBlueColor,
                                              //                 ),
                                              //               ),
                                              //             ),
                                              //             focusedBorder: OutlineInputBorder(
                                              //               borderRadius:
                                              //                   BorderRadius.all(
                                              //                     Radius.circular(
                                              //                       10,
                                              //                     ),
                                              //                   ),
                                              //               borderSide: BorderSide(
                                              //                 width: 2.0,
                                              //                 color: Color(
                                              //                   MyColors
                                              //                       .themeBlueColor,
                                              //                 ),
                                              //               ),
                                              //             ),

                                              //             filled: true,
                                              //             fillColor: Color(
                                              //               MyColors
                                              //                   .themeBlueColor,
                                              //             ), // Background color
                                              //           ),
                                              //           iconEnabledColor:
                                              //               Colors.white,
                                              //           dropdownColor: const Color(
                                              //             MyColors
                                              //                 .themeBlueColor,
                                              //           ), // Dropdown menu background color
                                              //           items: yearDropDitems.map((
                                              //             String option,
                                              //           ) {
                                              //             return DropdownMenuItem<
                                              //               String
                                              //             >(
                                              //               value: option,
                                              //               child: Text(
                                              //                 option,
                                              //                 style: const TextStyle(
                                              //                   color: Colors
                                              //                       .white,
                                              //                 ),
                                              //               ),
                                              //             );
                                              //           }).toList(),
                                              //           onChanged:
                                              //               (
                                              //                 String?
                                              //                 newValue,
                                              //               ) {
                                              //                 if (mounted) {
                                              //                   setState(() {
                                              //                     yearDropDownvalue =
                                              //                         newValue!;
                                              //                   });
                                              //                 }
                                              //               },
                                              //           validator: (value) =>
                                              //               value == null
                                              //               ? "Please select an option"
                                              //               : null,
                                              //         ),
                                              //       ),
                                              //     ],
                                              //   ),
                                              // ),
                                              Expanded(
                                                child: Row(
                                                  children: [
                                                    GestureDetector(
                                                      onTap: () {
                                                        showMonthBottomSheet();
                                                      },
                                                      child: Container(
                                                        width: 200,
                                                        decoration: BoxDecoration(
                                                          color: const Color(
                                                            MyColors
                                                                .calenderGrayColor,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                10,
                                                              ),
                                                        ),
                                                        height: 36,
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets.all(
                                                                4.0,
                                                              ),
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceEvenly,
                                                            children: [
                                                              SvgPicture.asset(
                                                                "lib/assets/icons/overview_icon.svg",
                                                                width: 22,
                                                                height: 22,
                                                              ),
                                                              HeadingTextW500(
                                                                text:
                                                                    monthDropdownvalue,
                                                                centerAlign:
                                                                    false,
                                                                size: 14,
                                                                color: MyColors
                                                                    .white,
                                                              ),
                                                              const Icon(
                                                                Icons
                                                                    .arrow_drop_down,
                                                                color: Colors
                                                                    .white,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 12),
                                                    GestureDetector(
                                                      onTap: () {
                                                        showYearBottomSheet();
                                                      },
                                                      child: Container(
                                                        width: 140,
                                                        decoration: BoxDecoration(
                                                          color: const Color(
                                                            MyColors
                                                                .calenderGrayColor,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                10,
                                                              ),
                                                        ),
                                                        height: 36,
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets.all(
                                                                4.0,
                                                              ),
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceEvenly,
                                                            children: [
                                                              SvgPicture.asset(
                                                                "lib/assets/icons/overview_icon.svg",
                                                                width: 22,
                                                                height: 22,
                                                              ),
                                                              HeadingTextW500(
                                                                text:
                                                                    yearDropDownvalue,
                                                                centerAlign:
                                                                    false,
                                                                size: 14,
                                                                color: MyColors
                                                                    .white,
                                                              ),
                                                              const Icon(
                                                                Icons
                                                                    .arrow_drop_down,
                                                                color: Colors
                                                                    .white,
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),

                                              Expanded(
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        left: 2.0,
                                                        right: 12,
                                                        top: 5,
                                                      ),
                                                  child: Textformfield1(
                                                    labelText: "Received by",
                                                    readOnly: true,
                                                    fieldController: controller
                                                        .takenByFieldController(),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 8.0),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              top: 40.0,
                                              bottom: 12,
                                            ),
                                            child: SizedBox(
                                              width: 200.0,
                                              height: 36.0,
                                              child: ElevatedButton(
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: const Color(
                                                    MyColors.themeColor,
                                                  ), // White background
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          6,
                                                        ), // Border radius 9
                                                  ),
                                                  side: BorderSide(
                                                    color: Colors.grey.shade300,
                                                  ), // Optional border
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 8,
                                                        horizontal: 20,
                                                      ),
                                                ),
                                                onPressed: () async {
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
                                                          .feeFieldController
                                                          .value
                                                          .text
                                                          .isNotEmpty &&
                                                      controller
                                                          .dateFieldController
                                                          .value
                                                          .text
                                                          .isNotEmpty &&
                                                      controller
                                                          .takenByFieldController
                                                          .value
                                                          .text
                                                          .isNotEmpty &&
                                                      monthDropdownvalue
                                                          .isNotEmpty &&
                                                      monthDropdownvalue !=
                                                          "Month" &&
                                                      yearDropDownvalue
                                                          .isNotEmpty &&
                                                      yearDropDownvalue !=
                                                          "Year") {
                                                    print("object");
                                                    String id = controller
                                                        .idFieldController()
                                                        .text;
                                                    String name = controller
                                                        .nameFieldController()
                                                        .text;
                                                    String
                                                    fatherName = controller
                                                        .fatherNameFieldController()
                                                        .text;
                                                    String fee = controller
                                                        .feeFieldController()
                                                        .text;
                                                    String
                                                    remaining = controller
                                                        .remainingFieldController()
                                                        .text;
                                                    String date = controller
                                                        .dateFieldController()
                                                        .text;

                                                    if (!remaining
                                                        .isNumericOnly) {
                                                      Get.snackbar(
                                                        "Error",
                                                        "Remaining must be number",
                                                        colorText: Colors.white,
                                                        backgroundColor:
                                                            Colors.red,
                                                      );
                                                      return;
                                                    }
                                                    if (int.parse(remaining) >
                                                        int.parse(fee)) {
                                                      Get.snackbar(
                                                        "Error",
                                                        "Remaining can not be greater than fee.",
                                                        colorText: Colors.white,
                                                        backgroundColor:
                                                            Colors.red,
                                                      );
                                                      return;
                                                    }
                                                    Commons.showProgressDialog(
                                                      context,
                                                    );

                                                    await controller
                                                        .addStudentFee(
                                                          context,
                                                          id,
                                                          name,
                                                          fatherName,
                                                          fee,
                                                          monthDropdownvalue,
                                                          yearDropDownvalue,
                                                          date,
                                                          selectedStudentImage,
                                                          remaining,
                                                        );
                                                    List<Pending> pendingslist =
                                                        await checkFeeRecordsController
                                                            .getAllPendingofMember(
                                                              id,
                                                              context,
                                                            );
                                                    if (pendingslist
                                                        .isNotEmpty) {
                                                      if (pendingslist.length ==
                                                          1) {
                                                        if (pendingslist
                                                                .elementAt(0)
                                                                .date! ==
                                                            date) {
                                                          return;
                                                        } else {
                                                          Commons.showCommonDialog(
                                                            context,
                                                            "This Member has Pendings",
                                                            "This member has to pay some pending dues",
                                                          );
                                                        }
                                                      } else {
                                                        Commons.showCommonDialog(
                                                          context,
                                                          "This Member has Pendings",
                                                          "This member has to pay some pending dues",
                                                        );
                                                      }
                                                    }
                                                  } else {
                                                    Get.snackbar(
                                                      "Error",
                                                      "Fields cannot be empty, please fill all fields.",
                                                      colorText: Colors.white,
                                                      backgroundColor:
                                                          Colors.red,
                                                    );
                                                  }
                                                },
                                                child: const Text(
                                                  'Submit Fee',
                                                  style: TextStyle(
                                                    fontFamily: 'Poppins',
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Center(
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: SizedBox(
                                  width: MediaQuery.of(context).size.width / 3,
                                  child: TextField(
                                    controller: controller.searchController(),
                                    cursorColor: const Color(
                                      MyColors.grayColor1,
                                    ),
                                    style: const TextStyle(
                                      color: Color(MyColors.black),
                                      fontSize: 15.0,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    decoration: InputDecoration(
                                      floatingLabelBehavior:
                                          FloatingLabelBehavior.never,
                                      filled: true,
                                      fillColor: const Color(
                                        MyColors.lightSilver,
                                      ),
                                      hoverColor: const Color(
                                        MyColors.lightSilver,
                                      ),
                                      prefixIcon: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: SvgPicture.asset(
                                          "lib/assets/icons/searchIcongray.svg",
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                      hintText: "Search member by name...",
                                      hintStyle: const TextStyle(
                                        fontWeight: FontWeight.w400,
                                        color: Color(MyColors.midGrayColor),
                                        fontSize: 15.0,
                                      ),
                                      labelStyle: const TextStyle(
                                        color: Color(MyColors.midGrayColor),
                                        fontSize: 15.0,
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: const BorderSide(
                                          color: Color(MyColors.grayUnFocus),
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          8.0,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: const BorderSide(
                                          color: Color(MyColors.grayUnFocus),
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          8.0,
                                        ),
                                      ),
                                    ),
                                    onChanged: (value) {
                                      filterStudents(
                                        value,
                                      ); // Add filtering logic in the controller
                                    },
                                  ),
                                ),
                              ),
                              showSuggessions
                                  ? SizedBox(
                                      height:
                                          MediaQuery.of(context).size.height /
                                          2,
                                      width:
                                          MediaQuery.of(context).size.width / 3,
                                      child: buildPosts(filteredStudents),
                                    )
                                  : const SizedBox(),
                            ],
                          ),
                        ),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildPosts(List<Student> students) {
    // ListView Builder to show data in a list
    return Card(
      elevation: 2,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ListView.builder(
          itemCount: filteredStudents.length,
          key: ValueKey(filteredStudents.length),
          itemBuilder: (context, index) {
            final student = students[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: Card(
                elevation: 0,
                color: const Color(MyColors.appbackgroundColor),
                child: Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 9,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  student.localId!,
                                  style: const TextStyle(
                                    fontFamily: 'Poppins',
                                    color: Color(MyColors.black),
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                SizedBox(
                                  height: 36,
                                  width: 36,
                                  child: ClipOval(
                                    child: PhotoViewerImage(
                                      fit: BoxFit.cover,
                                      errorWidget: (p0, p1, p2) {
                                        return const CircleAvatar(
                                          radius: 20,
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
                                const SizedBox(width: 6),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      student.name!,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontFamily: 'Poppins',
                                        color: Color(MyColors.black),
                                        fontSize: 14.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      student.fatherName!,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 12,
                                        color: Color(MyColors.grayColor2),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: InkWell(
                                onTap: () {
                                  if (mounted) {
                                    setState(() {
                                      controller.searchController.value.text =
                                          "";
                                      showSuggessions = false;
                                    });
                                  }
                                  controller.setValueToFeeForm(student);
                                  selectedStudentImage = student.imageUrl ?? "";
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    color: const Color(MyColors.themeColor),
                                  ),
                                  padding: const EdgeInsets.only(
                                    left: 5,
                                    right: 5,
                                    bottom: 3,
                                    top: 3,
                                  ),
                                  child: const Center(
                                    child: Text(
                                      "Submit Fee",
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 13,
                                        color: Color(MyColors.white),
                                      ),
                                    ),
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
              ),
            );
          },
        ),
      ),
    );
  }

  void filterStudents(String query) {
    if (query.isEmpty) {
      if (mounted) {
        setState(() {
          filteredStudents = List.from(aLLStudents);
          showSuggessions = false;
        });
      }
    } else {
      filteredStudents = aLLStudents
          .where(
            (Student) =>
                Student.name!.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
      if (mounted) {
        setState(() {
          showSuggessions = true;
        });
      }
    }
  }

  Future<List<Student>> getListAsFutureList(List<Student> list) async {
    Iterable l = list;
    return list;
  }

  void showMonthBottomSheet() {
    showModalBottomSheet(
      enableDrag: true,
      scrollControlDisabledMaxHeightRatio: 0.7,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ), // Rounded top
      ),
      backgroundColor: Colors.white,
      builder: (BuildContext context) {
        return SizedBox(
          width: 500,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: Color(MyColors.themeColor),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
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
                          text: "Select Month",
                          centerAlign: false,
                          size: 21,
                          color: MyColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: monthDropDitems.length,
                  itemBuilder: (context, index) {
                    final month = monthDropDitems[index];
                    return Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: ListTile(
                        title: HeadingTextW500(
                          text: month,
                          centerAlign: false,
                          size: 18,
                          color: MyColors.black,
                        ),
                        onTap: () {
                          setState(() {
                            monthDropdownvalue = month;
                          });
                          Navigator.pop(context); // Close bottom sheet
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void showYearBottomSheet() {
    showModalBottomSheet(
      enableDrag: true,
      scrollControlDisabledMaxHeightRatio: 0.7,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ), // Rounded top
      ),
      backgroundColor: Colors.white,
      builder: (BuildContext context) {
        return SizedBox(
          width: 500,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: Color(MyColors.themeColor),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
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
                          text: "Select Year",
                          centerAlign: false,
                          size: 21,
                          color: MyColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: yearDropDitems.length,
                  itemBuilder: (context, index) {
                    final year = yearDropDitems[index];
                    return Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: ListTile(
                        title: HeadingTextW500(
                          text: year,
                          centerAlign: false,
                          size: 18,
                          color: MyColors.black,
                        ),
                        onTap: () {
                          setState(() {
                            yearDropDownvalue = year;
                          });
                          Navigator.pop(context); // Close bottom sheet
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
