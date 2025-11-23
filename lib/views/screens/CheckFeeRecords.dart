import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/Texts/Heading2.dart';
import 'package:fitness_force_desktop_app/controllers/AllStudentsController.dart';
import 'package:fitness_force_desktop_app/controllers/CheckFeeRecordsController.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:fitness_force_desktop_app/models/StudentFee.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW600.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW700.dart';
import 'package:fitness_force_desktop_app/views/widgets/Headingdescription.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:photo_viewer/photo_viewer.dart';

class CheckFeeRecords extends StatefulWidget {
  const CheckFeeRecords({super.key});

  @override
  State<CheckFeeRecords> createState() => _CheckFeeRecordsState();
}

class _CheckFeeRecordsState extends State<CheckFeeRecords> {
  Future<List<Student>> studentsFuture = Future(() => []);
  List<StudentFee> studentFeeList = [];
  int studentFeeListSize = 0;
  RxString selectedMemberId = "".obs;
  RxString selectedMemberName = "".obs;
  RxString selectedMemberFather = "".obs;
  String selectedMemberRecords = "";
  RxString selectedMemberImage = "".obs;

  final CheckFeeRecordsController controller = Get.put(
    CheckFeeRecordsController(),
  );

  final AllStudentsController allStudentsController = Get.put(
    AllStudentsController(),
  );

  List<Student> filteredStudents = [];
  bool showSuggessions = false;
  List<Student> aLLStudents = [];
  bool isLoading = true;
  bool isLoadingItems = false;

  Future<void> getAlltudentsFunc() async {
    controller.searchController.value.text = "";
    aLLStudents = await allStudentsController.getAllStudentsList();
    filteredStudents.addAll(aLLStudents);
    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  String standardFee = "";
  String admFee = "";
  String premiumFee = "";

  @override
  void initState() {
    // it will call when frontend view is ready and shown
    super.initState();
    getAlltudentsFunc(); //check if has need to call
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
      selectedMemberId.value = "";
      selectedMemberName.value = "";
      selectedMemberFather.value = "";
      selectedMemberRecords = "";
      selectedMemberImage.value = "";
      if (studentFeeList.isNotEmpty) {
        studentFeeList.clear();
      }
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(MyColors.appbackgroundColor),
      body: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: isLoading
              ? const Center(
                  child: CircularProgressIndicator(
                    color: Color(MyColors.themeBlueColor),
                  ),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🔍 Search Bar
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: SizedBox(
                          height: 45,
                          width: 440,
                          child: TextField(
                            controller: controller.searchController(),
                            cursorColor: const Color(MyColors.black),
                            style: const TextStyle(
                              color: Color(MyColors.black),
                              fontSize: 15.0,
                              fontWeight: FontWeight.w500,
                            ),
                            decoration: InputDecoration(
                              floatingLabelBehavior:
                                  FloatingLabelBehavior.never,
                              filled: true,
                              fillColor: Color(MyColors.lightSilver),
                              hoverColor: Color(MyColors.lightSilver),
                              prefixIcon: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: SvgPicture.asset(
                                  "lib/assets/icons/searchIcongray.svg",
                                  fit: BoxFit.contain,
                                ),
                              ),
                              labelText: "Member Name...",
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
                                controller.searchController.value.text,
                              );
                            },
                          ),
                        ),
                      ),
                    ),

                    // 🔍 Suggestions list
                    if (showSuggessions)
                      Center(
                        child: SizedBox(
                          height: MediaQuery.of(context).size.height / 2,
                          width: MediaQuery.of(context).size.width / 2.9,
                          child: buildPosts(filteredStudents),
                        ),
                      ),

                    const SizedBox(height: 20),

                    // 👤 Selected Member Info
                    Obx(() {
                      return selectedMemberImage.isNotEmpty
                          ? Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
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
                                        imageUrl: selectedMemberImage.value,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      HeadingTextW700(
                                        text: selectedMemberId.value,
                                        centerAlign: false,
                                        size: 18,
                                        color: MyColors.black,
                                      ),
                                      HeadingTextW600(
                                        text: selectedMemberName.value,
                                        centerAlign: false,
                                        size: 16,
                                        color: MyColors.black,
                                      ),
                                      Headingdescription(
                                        text: selectedMemberFather.value,
                                        centerAlign: false,
                                        size: 12.5,
                                        color: MyColors.calenderGrayColor,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            )
                          : const SizedBox();
                    }),

                    const SizedBox(height: 10),

                    // 💰 Fee Records
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(9.0),
                        child: showSuggessions
                            ? const SizedBox()
                            : isLoadingItems
                            ? const Center(
                                child: CircularProgressIndicator(
                                  color: Color(MyColors.themeBlueColor),
                                ),
                              )
                            : studentFeeListSize == 0
                            ? const Center(
                                child: Text(
                                  "Search Member Name to see Fee Records",
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    color: Colors.black45,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16.0,
                                  ),
                                ),
                              )
                            : buildPostsStudentFee(studentFeeList),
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
    return Card(
      elevation: 2,
      color: Color(MyColors.white),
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
                                  "${student.localId!}",
                                  style: const TextStyle(
                                    color: Color(MyColors.black),
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(width: 16),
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
                                onTap: () async {
                                  controller.searchController.value.text = "";
                                  if (mounted) {
                                    setState(() {
                                      studentFeeListSize = -1;
                                      showSuggessions = false;
                                      isLoadingItems = true;
                                    });
                                  }
                                  studentFeeList = await controller
                                      .fetchFeeRecords(
                                        student.localId!,
                                        student.name!,
                                      );
                                  isLoadingItems = false;
                                  if (mounted) {
                                    setState(() {
                                      selectedMemberName.value = student.name!;
                                      selectedMemberFather.value =
                                          student.fatherName!;
                                      selectedMemberImage.value =
                                          "${Commons.host}/Test/${student.imageUrl!}";
                                      selectedMemberId.value =
                                          "ID: ${student.localId!}";
                                      studentFeeListSize =
                                          studentFeeList.length;
                                      selectedMemberRecords =
                                          "Records Found: ${studentFeeList.length}";
                                      if (studentFeeList.isNotEmpty) {
                                      } else {
                                        selectedMemberRecords = "Records: 0";
                                      }
                                    });
                                  }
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
                                  child: Center(
                                    child: const Text(
                                      "view",
                                      style: TextStyle(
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

  Widget buildPostsStudentFee(List<StudentFee> studentFeeList) {
    studentFeeList = studentFeeList.reversed.toList();
    return ListView.builder(
      itemCount: studentFeeList.length,
      key: ValueKey(studentFeeList.length),
      itemBuilder: (context, index) {
        final student = studentFeeList[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 3.0),
          child: Card(
            color: index % 2 == 0
                ? Color(MyColors.appbackgroundColor)
                : Color(MyColors.white),
            elevation: 0,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    flex: 2,
                    child: Container(
                      child: student.month!.isEmpty
                          ? const Text(
                              "Admission Fee",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14.0,
                                fontWeight: FontWeight.w600,
                              ),
                            )
                          : Row(
                              children: [
                                Text(
                                  student.month!,
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 6.0),
                                Text(
                                  student.year!,
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Amount Recieved: ",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 14.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              student.amount!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 14.0,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Submitted at: ",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 14.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              student.recieveDate!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 14.0,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Recieved by: ",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 14.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              student.recievedBy!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 14.0,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Center(
                      child: SvgPicture.asset(
                        "lib/assets/icons/paidpurplebox.svg",
                        width: 100,
                        height: 29,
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
}
