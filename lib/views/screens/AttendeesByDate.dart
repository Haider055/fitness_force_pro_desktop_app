import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/controllers/AllStudentsController.dart';
import 'package:fitness_force_desktop_app/controllers/AttendanceRecordController.dart';
import 'package:fitness_force_desktop_app/models/Attendance.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:photo_viewer/photo_viewer.dart';

class AttendeesByDate extends StatefulWidget {
  const AttendeesByDate({super.key});

  @override
  State<AttendeesByDate> createState() => _AttendeesByDateState();
}

class _AttendeesByDateState extends State<AttendeesByDate> {
  DateTime? _selectedDate;
  final AllStudentsController allStudentsController = Get.put(
    AllStudentsController(),
  );
  bool isLoading = true;
  bool isLoadingData = false;

  AttendanceRecordController controller = Get.put(AttendanceRecordController());
  List<Student> allStudentslist = [];
  List<Attendance> attendanceList = [];
  RxString dateValue = "".obs;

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
      dateValue.value = "${picked.day}-${picked.month}-${picked.year}";
      dateValue.value = Commons.convertDateFormat(dateValue.value);
    }
  }

  @override
  void initState() {
    super.initState();
    getAlltudentsFunc();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: isLoading
          ? const Expanded(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: CircularProgressIndicator(
                    color: Color(MyColors.themeBlueColor),
                  ),
                ),
              ),
            )
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: Card(
                    elevation: 0,
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          const HeadingTextW500(
                            text: "Pick Date",
                            centerAlign: false,
                            size: 15,
                            color: MyColors.grayColor1,
                          ),
                          const SizedBox(width: 10),
                          Obx(() {
                            return GestureDetector(
                              onTap: () {
                                _pickDate();
                              },
                              child: Container(
                                width: 200,
                                decoration: BoxDecoration(
                                  color: const Color(
                                    MyColors.calenderGrayColor,
                                  ),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                height: 36,
                                child: Padding(
                                  padding: const EdgeInsets.all(4.0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      SvgPicture.asset(
                                        "lib/assets/icons/overview_icon.svg",
                                        width: 22,
                                        height: 22,
                                      ),
                                      HeadingTextW500(
                                        text: dateValue.value,
                                        centerAlign: false,
                                        size: 14,
                                        color: MyColors.white,
                                      ),
                                      const Icon(
                                        Icons.arrow_drop_down,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                          const Spacer(),
                          TextButton(
                            onPressed: () {
                              if (dateValue.isNotEmpty) {
                                setState(() {
                                  isLoadingData = true;
                                });
                                getAttendanceList();
                              }
                              ;
                            },
                            style: TextButton.styleFrom(
                              backgroundColor: const Color(MyColors.themeColor),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                              ),
                            ),
                            child: const Text(
                              "Show",
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                color: Color(MyColors.white),
                                fontSize: 14.0,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Card(
                      elevation: 0,
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                      ),
                      child: Column(
                        children: [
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
                                      text: "Date",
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
                                      text: "Time",
                                      centerAlign: true,
                                      size: 14,
                                      color: MyColors.grayColor2,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          isLoadingData
                              ? Expanded(
                                  child: isLoadingData
                                      ? Center(
                                          child: CircularProgressIndicator(),
                                        )
                                      : buildPostsAttendance(attendanceList),
                                )
                              : attendanceList.isEmpty
                              ? const Expanded(
                                  child: Center(
                                    child: Text("No Records Found"),
                                  ),
                                )
                              : Expanded(
                                  child: buildPostsAttendance(attendanceList),
                                ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Future<void> getAlltudentsFunc() async {
    allStudentslist = await allStudentsController.getAllStudentsList();
    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  void getAttendanceList() async {
    try {
      attendanceList.clear();
      attendanceList = await controller.getAttendanceByDate(
        context,
        dateValue.value,
      );
      isLoadingData = false;
      if (mounted) {
        setState(() {});
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Widget buildPostsAttendance(List<Attendance> attendanceList) {
    // ListView Builder to show data in a list
    return ListView.builder(
      itemCount: attendanceList.length,
      reverse: false,
      itemBuilder: (context, index) {
        final student = getStudentObject(
          attendanceList[index].studentId.toString(),
        );
        final record = attendanceList[index];
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 7),
          width: double.maxFinite,
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: Center(
                  child: HeadingTextW500(
                    text: record.studentId!,
                    centerAlign: true,
                    size: 14,
                    color: MyColors.black,
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    student.imageUrl != null
                        ? SizedBox(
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
                                    "${Commons.host}/Test/${student.imageUrl}",
                              ),
                            ),
                          )
                        : const CircleAvatar(
                            radius: 24,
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
                            color: Color(MyColors.black),
                            fontFamily: 'Poppins',
                            fontSize: 15.0,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          student.fatherName!,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 13.5,
                            color: Color(MyColors.grayColor2),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 2,
                child: HeadingTextW500(
                  text: record.date!,
                  centerAlign: true,
                  size: 13,
                  color: MyColors.black,
                ),
              ),
              Expanded(
                flex: 2,
                child: Center(
                  child: HeadingTextW500(
                    text: record.time!,
                    centerAlign: true,
                    size: 13,
                    color: MyColors.black,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String convertToHumanTime(String timeString) {
    // Parse the input string
    final DateTime parsedTime = DateFormat("HH:mm:ss").parse(timeString);
    // Format to human-readable 12-hour format with AM/PM
    final String formattedTime = DateFormat.jm().format(parsedTime);
    return formattedTime;
  }

  Student getStudentObject(String id) {
    Student student;
    try {
      student = allStudentslist.firstWhere((student) => student.localId == id);
      return student;
    } catch (e) {
      throw Exception(e);
    }
  }
}
