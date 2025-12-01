import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/Texts/Heading2.dart';
import 'package:fitness_force_desktop_app/controllers/AllStudentsController.dart';
import 'package:fitness_force_desktop_app/controllers/CheckFeeRecordsController.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:fitness_force_desktop_app/models/StudentFee.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:photo_viewer/photo_viewer.dart';

class TodayFeePayingStudents extends StatefulWidget {
  const TodayFeePayingStudents({super.key});

  @override
  State<TodayFeePayingStudents> createState() => _TodayFeePayingStudentsState();
}

class _TodayFeePayingStudentsState extends State<TodayFeePayingStudents> {
  Future<List<Student>> studentsFuture = Future(() => []);
  List<Student> studentList = [];
  String todayDate = "";

  final CheckFeeRecordsController controller = Get.put(
    CheckFeeRecordsController(),
  );

  bool isLoading = true;
  String selectedMemberRecords = "";

  String standardFee = "";
  String admFee = "";
  String premiumFee = "";

  @override
  void initState() {
    // it will call when frontend view is ready and shown
    super.initState();
    getStudentsList(); //check if has need to call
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
          child: Column(
            children: [
              // Top Row with Back Button and Heading
              // Member Search and Form
              Expanded(
                child: isLoading
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: Color(MyColors.themeBlueColor),
                        ),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 12.0),
                          Padding(
                            padding: const EdgeInsets.only(left: 28.0),
                            child: Text(
                              selectedMemberRecords,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                color: Color(MyColors.midGrayColor),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16.0),
                          const Padding(
                            padding: EdgeInsets.only(top: 16.0),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Center(
                                    child: HeadingTextW500(
                                      text: "ID",
                                      centerAlign: true,
                                      size: 14,
                                      color: MyColors.grayColor2,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: Padding(
                                    padding: EdgeInsets.only(left: 12.0),
                                    child: HeadingTextW500(
                                      text: "Member",
                                      centerAlign: false,
                                      size: 14,
                                      color: MyColors.grayColor2,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Center(
                                    child: HeadingTextW500(
                                      text: "Due Date",
                                      centerAlign: true,
                                      size: 14,
                                      color: MyColors.grayColor2,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Center(
                                    child: HeadingTextW500(
                                      text: "Last Fee Date",
                                      centerAlign: true,
                                      size: 14,
                                      color: MyColors.grayColor2,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Center(
                                    child: HeadingTextW500(
                                      text: "",
                                      centerAlign: true,
                                      size: 14,
                                      color: MyColors.grayColor2,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Expanded(
                            // <--- KEY: This bounds your ListView
                            child: buildPosts(studentList),
                          ),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildPosts(List<Student> students) {
    // ListView Builder to show data in a list
    return students.isEmpty
        ? const Center(
            child: Padding(
              padding: EdgeInsets.all(18.0),
              child: Text("No Records Found"),
            ),
          )
        : Expanded(
            child: ListView.builder(
              itemCount: students.length,
              itemBuilder: (context, index) {
                final student = students[index];
                return Container(
                  color: index % 2 == 0
                      ? const Color(MyColors.appbackgroundColor)
                      : const Color(MyColors.white),
                  width: double.maxFinite,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: Center(
                            child: Text(
                              student.localId!,
                              style: const TextStyle(
                                color: Colors.black,
                                fontFamily: 'Poppins',
                                fontSize: 16.0,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 3,
                          child: Center(
                            child: Row(
                              children: [
                                student.imageUrl != null
                                    ? SizedBox(
                                        height: 42,
                                        width: 42,
                                        child: ClipOval(
                                          child: CircleAvatar(
                                            radius: 16,
                                            backgroundImage: NetworkImage(
                                              "${Commons.host}/Test/${student.imageUrl!}",
                                            ),
                                          ),
                                        ),
                                      )
                                    : const CircleAvatar(
                                        radius: 16,
                                        backgroundImage: AssetImage(
                                          "lib/assets/images/noProfileimage.jpg",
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
                                        color: Colors.black,
                                        fontFamily: 'Poppins',
                                        fontSize: 15.0,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      student.fatherName!,
                                      style: const TextStyle(
                                        color: Color(MyColors.grayColor2),
                                        fontFamily: 'Poppins',
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Center(
                            child: Text(
                              student.comingFeeDate!,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 14.0,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Center(
                            child: Text(
                              student.lastFeeDate!,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 14.0,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        const Expanded(
                          flex: 2,
                          child: Center(child: SizedBox()),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
  }

  void getStudentsList() async {
    try {
      todayDate = Commons.getCurrentDate();
      studentList = await controller.getTodayFeePayingStudents(
        todayDate,
        context,
      );
      selectedMemberRecords = "Records Found: ${studentList.length}";
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}
