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
import 'package:intl/intl.dart';

import 'package:photo_viewer/photo_viewer.dart';

class OverdueMonthsScreen extends StatefulWidget {
  const OverdueMonthsScreen({super.key});

  @override
  State<OverdueMonthsScreen> createState() => _OverdueMonthsScreenState();
}

class _OverdueMonthsScreenState extends State<OverdueMonthsScreen> {
  Future<List<Student>> studentsFuture = Future(() => []);
  List<Student> studentList = [];
  List<int> months = [];
  String todayDate = "";

  final AllStudentsController controller = Get.put(AllStudentsController());

  bool isLoading = true;
  String selectedMemberRecords = "";

  String standardFee = "";
  String admFee = "";
  String premiumFee = "";

  @override
  void initState() {
    super.initState();
    getStudentsList();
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
                                color: Color(MyColors.midGrayColor),
                                fontFamily: 'Poppins',
                              ),
                            ),
                          ),

                          const SizedBox(height: 16.0),

                          // Header Row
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
                                      text: "Late By Months",
                                      centerAlign: true,
                                      size: 14,
                                      color: MyColors.grayColor2,
                                    ),
                                  ),
                                ),
                                Expanded(flex: 1, child: SizedBox()),
                              ],
                            ),
                          ),

                          // FIXED: ListView must be wrapped in Expanded ONLY HERE
                          Expanded(child: buildPosts(studentList)),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// FIXED VERSION – NO Expanded INSIDE THIS FUNCTION
  Widget buildPosts(List<Student> students) {
    return students.isEmpty
        ? const Center(
            child: Padding(
              padding: EdgeInsets.all(18.0),
              child: Text("No Records Found"),
            ),
          )
        : ListView.builder(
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
                              fontSize: 16.0,
                              fontFamily: 'Poppins',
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
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    student.name!,
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 15.0,
                                      fontFamily: 'Poppins',
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    student.fatherName!,
                                    style: const TextStyle(
                                      fontFamily: 'Poppins',
                                      color: Color(MyColors.grayColor2),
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
                      Expanded(
                        flex: 2,
                        child: Center(
                          child: Text(
                            student.comingFeeDate!,
                            style: const TextStyle(
                              color: Colors.black,
                              fontFamily: 'Poppins',
                              fontSize: 14.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Center(
                          child: Text(
                            months.elementAt(index) == 0
                                ? "Clear"
                                : "${months.elementAt(index)} Month ago",
                            style: TextStyle(
                              color: months.elementAt(index) == 0
                                  ? Colors.green
                                  : Colors.red,
                              fontSize: 14.0,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: Expanded(
                            flex: 1,
                            child: PopupMenuButton<String>(
                              icon: const Icon(
                                Icons.more_vert,
                                color: Colors.black,
                              ),
                              onSelected: (value) async {
                                showDeleteDialog(
                                  student.localId!,
                                  student.imageUrl!,
                                );
                              },
                              itemBuilder: (BuildContext context) =>
                                  <PopupMenuEntry<String>>[
                                    const PopupMenuItem<String>(
                                      value: 'delete',
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.delete,
                                            color: Color(MyColors.themeColor),
                                          ),
                                          SizedBox(width: 8),
                                          Text("Delete"),
                                        ],
                                      ),
                                    ),
                                  ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
  }

  void getStudentsList() async {
    try {
      todayDate = Commons.getCurrentDate();
      studentList = await controller.getAllStudentsList();
      selectedMemberRecords = "Records Found: ${studentList.length}";
      months.clear();
      for (var i = 0; i < studentList.length; i++) {
        if (studentList.elementAt(i).lastFeeDate != null) {
          int val = await calculateLateMonths(
            studentList.elementAt(i).lastFeeDate!,
          );
          months.add(val);
        }
      }
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  int calculateLateMonths(String lastDateString) {
    DateTime lastFeeDate = DateFormat("dd MMM, yyyy").parse(lastDateString);
    DateTime now = DateTime.now();

    int months =
        (now.year - lastFeeDate.year) * 12 + (now.month - lastFeeDate.month);

    if (now.day < lastFeeDate.day) {
      months -= 1;
    }

    if (months < 0) return 0;
    return months;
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
              fontFamily: 'Poppins',
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            "Are you sure you want to delete Mmber id $id Permanently?",
            style: const TextStyle(
              fontFamily: 'Poppins',
              color: Colors.black54,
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
}
