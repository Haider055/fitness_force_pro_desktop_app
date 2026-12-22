import 'dart:math';

import 'package:autocomplete_textfield/autocomplete_textfield.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/controllers/AllTrainersController.dart';
import 'package:fitness_force_desktop_app/controllers/AssignServiceController.dart';
import 'package:fitness_force_desktop_app/controllers/CheckFeeRecordsController.dart';
import 'package:fitness_force_desktop_app/controllers/ExtarServicesController.dart';
import 'package:fitness_force_desktop_app/models/ExtraService.dart';
import 'package:fitness_force_desktop_app/models/Pending.dart';
import 'package:fitness_force_desktop_app/models/Trainer.dart';
import 'package:fitness_force_desktop_app/views/screens/CheckFeeRecords.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW600.dart';
import 'package:fitness_force_desktop_app/views/widgets/MyButton.dart';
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

class AssignServiceToMember extends StatefulWidget {
  const AssignServiceToMember({super.key});

  @override
  State<AssignServiceToMember> createState() => _AssignServiceToMemberState();
}

class _AssignServiceToMemberState extends State<AssignServiceToMember> {
  GlobalKey<AutoCompleteTextFieldState<String>> key = GlobalKey();
  SimpleAutoCompleteTextField? textField;
  final AllStudentsController allStudentsController = Get.put(
    AllStudentsController(),
  );
  final ExtraServicesController extraServicesController = Get.put(
    ExtraServicesController(),
  );
  RxString extraServiceDropDvalue = 'Select Extra Service'.obs;
  ExtraService selectedService = ExtraService();
  var extraServiceDropDitems = [];
  List<ExtraService> extraServicesList = [];

  List<Student> filteredStudents = [];
  bool showSuggessions = false;
  List<Student> aLLStudents = [];
  Student? selectedMember;
  final _formKey = GlobalKey<FormState>();
  bool isLoading = true;
  String selectedStudentImage = "";
  AssignServiceController controller = Get.put(AssignServiceController());

  Future<void> getData() async {
    aLLStudents = await allStudentsController.getAllStudentsList();
    extraServicesList = await extraServicesController.fetchExtraServices();
    for (var i = 0; i < extraServicesList.length; i++) {
      extraServiceDropDitems.add(extraServicesList[i].name);
    }
    filteredStudents.addAll(aLLStudents);
    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    getData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(6),
        child: Card(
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
                            selectedMember != null &&
                                    selectedService.monthlyFee != null
                                ? Center(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        const SizedBox(height: 12),
                                        SizedBox(
                                          height: 85,
                                          width: 85,
                                          child: ClipOval(
                                            child: PhotoViewerImage(
                                              fit: BoxFit.cover,
                                              errorWidget: (p0, p1, p2) {
                                                return const CircleAvatar(
                                                  radius: 20,
                                                  backgroundImage: NetworkImage(
                                                    "lib/assets/images/noProfileimage.jpg",
                                                  ),
                                                );
                                              },
                                              borderRadius: 16,
                                              imageUrl:
                                                  "${Commons.host}/Test/${selectedMember!.imageUrl}",
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        HeadingTextW600(
                                          text: selectedMember!.name!,
                                          centerAlign: true,
                                          size: 17,
                                          color: MyColors.themeBlueColor,
                                        ),
                                        HeadingTextW500(
                                          text: selectedMember!.fatherName!,
                                          centerAlign: true,
                                          size: 12,
                                          color: MyColors.themeBlueColor,
                                        ),
                                        HeadingTextW600(
                                          text:
                                              "ID: ${selectedMember!.localId!}",
                                          centerAlign: true,
                                          size: 15,
                                          color: MyColors.themeBlueColor,
                                        ),
                                        const SizedBox(height: 30),
                                        HeadingTextW600(
                                          text:
                                              "${extraServiceDropDvalue.value}",
                                          centerAlign: true,
                                          size: 28,
                                          color: MyColors.themeBlueColor,
                                        ),
                                        HeadingTextW500(
                                          text:
                                              "Monthly Fee Rs: ${selectedService.monthlyFee!}",
                                          centerAlign: true,
                                          size: 14,
                                          color: MyColors.themeBlueColor,
                                        ),
                                        SizedBox(height: 30),
                                        MyButton(
                                          text: "Save",
                                          textColor: MyColors.white,
                                          color: MyColors.themeColor,
                                          onPressed: () {
                                            try {
                                              Commons.showProgressDialog(
                                                context,
                                              );
                                              controller
                                                  .assignExtraServiceToStudent(
                                                    context,
                                                    selectedMember!,
                                                    selectedService,
                                                  );
                                            } catch (e) {
                                              print(e.toString());
                                            }
                                          },
                                        ),
                                      ],
                                    ),
                                  )
                                : const SizedBox(),
                          ],
                        ),
                        Center(
                          child: Row(
                            children: [
                              Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: SizedBox(
                                      width:
                                          MediaQuery.of(context).size.width / 3,
                                      child: TextField(
                                        controller: controller
                                            .searchController(),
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
                                              color: Color(
                                                MyColors.grayUnFocus,
                                              ),
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8.0,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: const BorderSide(
                                              color: Color(
                                                MyColors.grayUnFocus,
                                              ),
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
                                              MediaQuery.of(
                                                context,
                                              ).size.height /
                                              2,
                                          width:
                                              MediaQuery.of(
                                                context,
                                              ).size.width /
                                              3,
                                          child: buildPosts(filteredStudents),
                                        )
                                      : const SizedBox(),
                                ],
                              ),
                              Obx(() {
                                return GestureDetector(
                                  onTap: () {
                                    _openServiceBottomSheet();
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
                                              text:
                                                  extraServiceDropDvalue.value,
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
                                      selectedMember = student;
                                      controller.searchController.value.text =
                                          "";
                                      showSuggessions = false;
                                    });
                                  }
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
                                      "Select",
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

  void _openServiceBottomSheet() {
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
                          text: "Select Service",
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
                itemCount: extraServiceDropDitems.length,
                separatorBuilder: (_, __) =>
                    Divider(height: 0.5, color: Colors.grey.withOpacity(0.7)),
                itemBuilder: (context, index) {
                  final item = extraServiceDropDitems[index];
                  return InkWell(
                    onTap: () {
                      extraServiceDropDvalue.value = item;
                      controller.serviceFieldController.value.text =
                          extraServiceDropDvalue.value;
                      selectedService = extraServicesList[index];
                      Get.back();
                      setState(() {});
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          HeadingTextW500(
                            text: extraServiceDropDitems[index],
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
}
