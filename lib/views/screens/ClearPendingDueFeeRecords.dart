import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/Texts/Heading2.dart';
import 'package:fitness_force_desktop_app/controllers/AllStudentsController.dart';
import 'package:fitness_force_desktop_app/controllers/CheckFeeRecordsController.dart';
import 'package:fitness_force_desktop_app/models/Pending.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:fitness_force_desktop_app/models/StudentFee.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:fitness_force_desktop_app/views/widgets/MyButton.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:photo_viewer/photo_viewer.dart';

class ClearPendingDueFeeRecords extends StatefulWidget {
  const ClearPendingDueFeeRecords({super.key});

  @override
  State<ClearPendingDueFeeRecords> createState() =>
      _ClearPendingDueFeeRecordsState();
}

class _ClearPendingDueFeeRecordsState extends State<ClearPendingDueFeeRecords> {
  Future<List<Student>> studentsFuture = Future(() => []);
  List<Pending> studentFeeList = [];
  String selectedMemberId = "";
  String selectedMemberName = "";
  String selectedMemberRecords = "";

  final CheckFeeRecordsController controller = Get.put(
    CheckFeeRecordsController(),
  );

  final AllStudentsController allStudentsController = Get.put(
    AllStudentsController(),
  );

  bool isLoading = true;
  bool isLoadingItems = false;

  @override
  void initState() {
    // it will call when frontend view is ready and shown
    super.initState();
    getPendingDuesList();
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
              isLoading
                  ? const Expanded(
                      child: Center(
                        child: CircularProgressIndicator(
                          color: Color(MyColors.themeBlueColor),
                        ),
                      ),
                    )
                  : Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                  top: 10.0,
                                  left: 16,
                                ),
                                child: SizedBox(
                                  width: 110,
                                  height: 34,
                                  child: ElevatedButton(
                                    onPressed: () async {
                                      if (studentFeeList.isNotEmpty) {
                                        showDeleteAllDialog(context);
                                      } else {}
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(
                                        0xFFAA40E9,
                                      ), // purple color
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      elevation: 0,
                                    ),
                                    child: const Text(
                                      "Clear All",
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(right: 18.0),
                                child: Text(
                                  "Records: ${studentFeeList.length}",
                                  style: const TextStyle(
                                    fontFamily: 'Poppins',
                                    color: Color(MyColors.midGrayColor),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10.0),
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
                                      text: "Receive Date",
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
                                      text: "Regarding",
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
                                      text: "Amount",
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
                                      text: "Received by",
                                      centerAlign: true,
                                      size: 14,
                                      color: MyColors.grayColor2,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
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
                            child: Padding(
                              padding: const EdgeInsets.all(9.0),
                              child: studentFeeList.isEmpty
                                  ? const Expanded(
                                      child: Center(
                                        child: Text(
                                          "No Records Found",
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            color: Color(MyColors.black),
                                            fontWeight: FontWeight.w500,
                                            fontSize: 16.0,
                                          ),
                                        ),
                                      ),
                                    )
                                  : buildPostsStudentFee(studentFeeList),
                            ),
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

  Widget buildPostsStudentFee(List<Pending> list) {
    return isLoadingItems
        ? const Center(
            child: Padding(
              padding: EdgeInsets.all(8.0),
              child: CircularProgressIndicator(
                color: Color(MyColors.themeBlueColor),
              ),
            ),
          )
        : ListView.builder(
            itemCount: studentFeeList.length,
            itemBuilder: (context, index) {
              final record = studentFeeList[index];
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
                          record.image != null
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
                                          "${Commons.host}/Test/${record.image}",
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
                                record.name!,
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  color: Color(MyColors.black),
                                  fontSize: 15.0,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                record.fatherName!,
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
                        text: record.recieveDate!,
                        centerAlign: true,
                        size: 13,
                        color: MyColors.black,
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Center(
                        child: HeadingTextW500(
                          text: record.regarding!,
                          centerAlign: true,
                          size: 13,
                          color: MyColors.black,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: HeadingTextW500(
                        text:
                            "Rs ${record.amount!}/ Rs ${record.pendingAmount!}",
                        centerAlign: true,
                        size: 13,
                        color: MyColors.black,
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Center(
                        child: HeadingTextW500(
                          text: record.recievedBy!,
                          centerAlign: true,
                          size: 13,
                          color: MyColors.black,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: PopupMenuButton<String>(
                        icon: const Icon(Icons.more_vert, color: Colors.black),
                        onSelected: (value) async {
                          // if (value == 'received') {
                          // } else {}
                          showDeleteDialog(context, record);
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
                  ],
                ),
              );
            },
          );
  }

  Future<void> showDeleteAllDialog(BuildContext context) async {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          backgroundColor: Colors.white,
          child: SizedBox(
            width: 400,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Delete all Records?",
                    style: TextStyle(
                      fontSize: 20,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "Are you sure you want to delete all Records?",
                    textAlign: TextAlign.center,

                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 15,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Cancel Button
                      SizedBox(
                        width: 110,
                        height: 40,
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context, false),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFFE0E0E0)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            backgroundColor: Colors.white,
                          ),
                          child: const Text(
                            "Cancel",
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              color: Colors.black87,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Delete Button
                      SizedBox(
                        width: 110,
                        height: 40,
                        child: ElevatedButton(
                          onPressed: () async {
                            Get.back();

                            await controller.deleteAllPendingDueRecord(context);
                            getPendingDuesList();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(
                              MyColors.themeColor,
                            ), // purple color
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            "Confirm",
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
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
    );
  }

  void getPendingDuesList() async {
    try {
      studentFeeList = await controller.getClearPendingDuesRecords(context);
      studentFeeList = studentFeeList.reversed.toList();
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<void> showDeleteDialog(BuildContext context, Pending record) async {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          backgroundColor: Colors.white,
          child: SizedBox(
            width: 400,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Delete Permanently?",
                    style: TextStyle(
                      fontSize: 20,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Are you sure you want to delete this Record of Pending Rs ${record.pendingAmount}?",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 15,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Cancel Button
                      SizedBox(
                        width: 110,
                        height: 40,
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context, false),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFFE0E0E0)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            backgroundColor: Colors.white,
                          ),
                          child: const Text(
                            "Cancel",
                            style: TextStyle(
                              color: Colors.black87,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Delete Button
                      SizedBox(
                        width: 110,
                        height: 40,
                        child: ElevatedButton(
                          onPressed: () async {
                            Get.back();
                            Commons.showProgressDialog(context);
                            await controller.deletePendingDueRecord(
                              context,
                              record.id!,
                              record.studentId!,
                              record.regarding!,
                              record.amount!,
                              record.name!,
                              Commons.admin.name!,
                            );
                            getPendingDuesList();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(
                              MyColors.themeColor,
                            ), // purple color
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            "Delete",
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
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
    );
  }
}
