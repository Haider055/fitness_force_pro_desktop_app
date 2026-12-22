import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/Others/DBFunctions.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/Texts/Heading2.dart';
import 'package:fitness_force_desktop_app/controllers/AllStudentsController.dart';
import 'package:fitness_force_desktop_app/controllers/CheckFeeRecordsController.dart';
import 'package:fitness_force_desktop_app/controllers/ExtarServicesController.dart';
import 'package:fitness_force_desktop_app/models/AssignedServiceFee.dart';
import 'package:fitness_force_desktop_app/models/ExtraServiceStudent.dart';
import 'package:fitness_force_desktop_app/models/Pending.dart';
import 'package:fitness_force_desktop_app/models/Settings.dart';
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
import 'package:pdf/pdf.dart';
import 'dart:convert';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:photo_viewer/photo_viewer.dart';
import 'package:printing/printing.dart';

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
  final ExtraServicesController extraServiceController = Get.put(
    ExtraServicesController(),
  );

  final CheckFeeRecordsController controller = Get.put(
    CheckFeeRecordsController(),
  );

  final AllStudentsController allStudentsController = Get.put(
    AllStudentsController(),
  );

  List<Student> filteredStudents = [];
  bool showSuggessions = false;
  List<Student> aLLStudents = [];
  List<AssignedServiceFee> extraServiceFeeRecords = [];
  bool isLoading = true;
  bool isLoadingItems = false;
  bool keepGenderSensitive = false;

  Future<void> getAlltudentsFunc() async {
    Settings? settings = await Dbfunctions.getSettings();
    if (settings != null) {
      keepGenderSensitive = settings.keepGenderSensitive == "1";
    }

    controller.searchController.value.text = "";
    aLLStudents = await allStudentsController.getAllStudentsList();
    if (keepGenderSensitive) {
      await runGenderQuery();
    }

    filteredStudents.addAll(aLLStudents);
    if (mounted) {
      setState(() {
        isLoading = false;
      });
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

  String standardFee = "";
  String admFee = "";
  String premiumFee = "";

  @override
  void initState() {
    super.initState();
    getAlltudentsFunc();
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
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Card(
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
                              fillColor: const Color(MyColors.lightSilver),
                              hoverColor: const Color(MyColors.lightSilver),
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
                            : SingleChildScrollView(
                                // 👈 wrap both lists
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // ── Section 1 ──
                                    const Padding(
                                      padding: EdgeInsets.symmetric(
                                        vertical: 8.0,
                                        horizontal: 4,
                                      ),
                                      child: Text(
                                        "Monthly Fee",
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                    buildPostsStudentFee(studentFeeList),

                                    const SizedBox(height: 20),

                                    // ── Section 2 ──
                                    const Padding(
                                      padding: EdgeInsets.symmetric(
                                        vertical: 8.0,
                                        horizontal: 4,
                                      ),
                                      child: Text(
                                        "Others Fee",
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                    buildExtraServicesFeeList(
                                      extraServiceFeeRecords,
                                    ),
                                  ],
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget buildExtraServicesFeeList(List<AssignedServiceFee> list) {
    if (list.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(8.0),
        child: Text(
          "No extra service records found",
          style: TextStyle(
            fontFamily: 'Poppins',
            color: Colors.black45,
            fontSize: 14,
          ),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final record = list[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 3.0),
          child: Card(
            color: index % 2 == 0
                ? const Color(MyColors.appbackgroundColor)
                : const Color(MyColors.white),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    flex: 3,
                    child: Row(
                      children: [
                        Text(
                          "${record.month ?? "Service"} ",
                          style: const TextStyle(
                            //    to match your model
                            fontFamily: 'Poppins',
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          "${record.year ?? "Service"}",
                          style: const TextStyle(
                            //    to match your model
                            fontFamily: 'Poppins',
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Row(
                      children: [
                        Text(
                          "Service: ",
                          style: const TextStyle(
                            //    to match your model
                            fontFamily: 'Poppins',
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          "${record.serviceName ?? "Service"}",
                          style: const TextStyle(
                            //    to match your model
                            fontFamily: 'Poppins',
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Row(
                      children: [
                        const Text(
                          "Amount: ",
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          "Rs ${record.amount ?? "0"}", // 👈 adjust to your model
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Row(
                      children: [
                        const Text(
                          "Date: ",
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          record.receiveDate ?? "",
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Center(
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            "lib/assets/icons/paidpurplebox.svg",
                            width: 100,
                            height: 29,
                          ),
                          PopupMenuButton<String>(
                            icon: const Icon(
                              Icons.more_vert,
                              color: Colors.black,
                            ),
                            onSelected: (value) async {
                              List<Pending> pendingslist = await controller
                                  .getPendingofFeeRecord(record.id!, context);
                              String pending = "0";
                              if (pendingslist.isNotEmpty) {
                                if (pendingslist.length > 1) {
                                  for (
                                    int i = 0;
                                    i < pendingslist.length;
                                    i++
                                  ) {
                                    if (pendingslist.elementAt(i).regarding !=
                                        null) {
                                      if (pendingslist.elementAt(i).regarding !=
                                              'Monthly Fee Pending' &&
                                          pendingslist.elementAt(i).regarding !=
                                              "Admission Fee Pending") {
                                        pending = int.parse(
                                          pendingslist
                                              .elementAt(i)
                                              .pendingAmount!,
                                        ).toString();
                                        break;
                                      }
                                    }
                                  }
                                } else {
                                  pending = pendingslist
                                      .elementAt(0)
                                      .pendingAmount!;
                                }
                              }
                              showFeeSubmittedDialog(
                                context,
                                record.id!,
                                record.studentId!,
                                record.name!,
                                record.fatherName!,
                                record.amount!,
                                record.month!,
                                record.year!,
                                record.receiveDate!,
                                record.receiveDate!,
                                pending,
                              );
                            },
                            itemBuilder: (BuildContext context) =>
                                <PopupMenuEntry<String>>[
                                  const PopupMenuItem<String>(
                                    value: 'print',
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.print,
                                          color: Color(MyColors.themeColor),
                                        ),
                                        SizedBox(width: 8),
                                        Text("View Slip"),
                                      ],
                                    ),
                                  ),
                                ],
                          ),
                        ],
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

  Widget buildPosts(List<Student> students) {
    // ListView Builder to show data in a list
    return Card(
      elevation: 2,
      color: const Color(MyColors.white),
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
                                    color: Color(MyColors.black),
                                    fontFamily: 'Poppins',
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
                                        context,
                                      );
                                  extraServiceFeeRecords =
                                      await extraServiceController
                                          .getMemberExtraServicesFeeRecords(
                                            student.localId!,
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
                                  child: const Center(
                                    child: Text(
                                      "view",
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

  Widget buildPostsStudentFee(List<StudentFee> studentFeeList) {
    studentFeeList = studentFeeList.reversed.toList();
    return ListView.builder(
      itemCount: studentFeeList.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      key: ValueKey(studentFeeList.length),
      itemBuilder: (context, index) {
        final student = studentFeeList[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 3.0),
          child: Card(
            color: index % 2 == 0
                ? const Color(MyColors.appbackgroundColor)
                : const Color(MyColors.white),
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
                                fontFamily: 'Poppins',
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
                                    fontFamily: 'Poppins',
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 6.0),
                                Text(
                                  student.year!,
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontFamily: 'Poppins',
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
                            "Amount: ",
                            style: TextStyle(
                              color: Colors.black,
                              fontFamily: 'Poppins',
                              fontSize: 14.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              "Rs ${student.amount!}",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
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
                            "date: ",
                            style: TextStyle(
                              color: Colors.black,
                              fontFamily: 'Poppins',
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
                                fontFamily: 'Poppins',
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
                              fontFamily: 'Poppins',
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
                                fontFamily: 'Poppins',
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
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            "lib/assets/icons/paidpurplebox.svg",
                            width: 100,
                            height: 29,
                          ),
                          PopupMenuButton<String>(
                            icon: const Icon(
                              Icons.more_vert,
                              color: Colors.black,
                            ),
                            onSelected: (value) async {
                              List<Pending> pendingslist = await controller
                                  .getPendingofFeeRecord(student.id!, context);
                              String pending = "0";
                              if (pendingslist.isNotEmpty) {
                                if (pendingslist.length > 1) {
                                  for (
                                    int i = 0;
                                    i < pendingslist.length;
                                    i++
                                  ) {
                                    if (pendingslist.elementAt(i).regarding !=
                                        null) {
                                      if (pendingslist.elementAt(i).regarding ==
                                              'Monthly Fee Pending' ||
                                          pendingslist.elementAt(i).regarding ==
                                              "Admission Fee Pending") {
                                        pending = int.parse(
                                          pendingslist
                                              .elementAt(i)
                                              .pendingAmount!,
                                        ).toString();
                                        break;
                                      }
                                    }
                                  }
                                } else {
                                  pending = pendingslist
                                      .elementAt(0)
                                      .pendingAmount!;
                                }
                              } else {}
                              showFeeSubmittedDialog(
                                context,
                                student.id!,
                                student.studentId!,
                                student.name!,
                                student.fatherName!,
                                student.amount!,
                                student.month!,
                                student.year!,
                                student.recieveDate!,
                                student.recievedBy!,
                                pending,
                              );
                            },
                            itemBuilder: (BuildContext context) =>
                                <PopupMenuEntry<String>>[
                                  const PopupMenuItem<String>(
                                    value: 'print',
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.print,
                                          color: Color(MyColors.themeColor),
                                        ),
                                        SizedBox(width: 8),
                                        Text("View Slip"),
                                      ],
                                    ),
                                  ),
                                ],
                          ),
                        ],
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
    String receiveBy,
    String pending,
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
                    "Fee Submitted",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),

                  const SizedBox(height: 20),

                  // Form Fields (Read-Only Style)
                  _infoCard("Fee ID", recordId),
                  _infoCard("Member ID", id),
                  _infoCard("Member Name", name),
                  _infoCard("Father Name", fName),
                  _infoCard("Month", "$month $year"),
                  _infoCard("Amount", "Rs. $fee"),
                  _infoCard("Pending Amount", "Rs. $pending"),
                  _infoCard("Date", date),
                  _infoCard("Admin", receiveBy),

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
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 16,
                              color: Colors.white,
                            ),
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
                              pending,
                              month,
                              year,
                              date,
                              Commons.admin.name ?? "N/A",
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
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 16,
                              color: Colors.white,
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
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 15,
              color: Colors.black87,
            ),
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
    String pending,
    String month,
    String year,
    String date,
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
                'Fee Slip',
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
              _detailRow("Pending", pending),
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
}
