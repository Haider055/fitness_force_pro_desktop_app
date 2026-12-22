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
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW600.dart';
import 'package:fitness_force_desktop_app/views/widgets/MyButton.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:photo_viewer/photo_viewer.dart';

class PendingDueFeeRecords extends StatefulWidget {
  const PendingDueFeeRecords({super.key});

  @override
  State<PendingDueFeeRecords> createState() => _PendingDueFeeRecordsState();
}

class _PendingDueFeeRecordsState extends State<PendingDueFeeRecords> {
  Future<List<Student>> studentsFuture = Future(() => []);
  List<Pending> studentFeeList = [];
  List<Pending> filteredList = [];
  TextEditingController searchController = TextEditingController();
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
  void filterByName(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredList = List.from(studentFeeList);
      } else {
        filteredList = studentFeeList
            .where((r) => r.name!.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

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
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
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
                          // ✅ Add this Row before the header row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Spacer(),
                              Padding(
                                padding: const EdgeInsets.only(
                                  right: 22.0,
                                  top: 8,
                                ),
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
                                      labelText: "Search by Member Name",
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
                                    onChanged: (value) => filterByName(value),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Align(
                            alignment: Alignment.topRight,
                            child: Padding(
                              padding: const EdgeInsets.only(right: 18.0),
                              child: Text(
                                "Total Records: ${studentFeeList.length}",
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  color: Color(MyColors.midGrayColor),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 10.0),

                          // ---- HEADER ROW ----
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
                                      text: "Total Amount",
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
                                      text: "Pending Amount",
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

                          // ---- LIST AREA ----
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(9.0),
                              child: studentFeeList.isEmpty
                                  ? const Center(
                                      child: Text(
                                        "No Records Found",
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          color: Color(MyColors.black),
                                          fontWeight: FontWeight.w500,
                                          fontSize: 16.0,
                                        ),
                                      ),
                                    )
                                  : buildPostsStudentFee(filteredList),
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
            itemCount: list.length,
            itemBuilder: (context, index) {
              final record = list[index];
              return Container(
                color: index % 2 == 0
                    ? const Color(MyColors.appbackgroundColor)
                    : const Color(MyColors.white),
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
                                  color: Color(MyColors.black),
                                  fontFamily: 'Poppins',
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
                        text: "Rs ${record.amount!}",
                        centerAlign: true,
                        size: 13,
                        color: MyColors.black,
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Center(
                        child: HeadingTextW500(
                          text: "Rs ${record.pendingAmount!}",
                          centerAlign: true,
                          size: 13,
                          color: MyColors.redColor,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: PopupMenuButton<String>(
                        icon: const Icon(Icons.more_vert, color: Colors.black),
                        onSelected: (value) async {
                          if (value == 'received') {
                            showClearDialog(context, record);
                          } else {
                            showDeleteDialog(context, record);
                          }
                        },
                        itemBuilder: (BuildContext context) =>
                            <PopupMenuEntry<String>>[
                              const PopupMenuItem<String>(
                                value: 'received',
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.receipt,
                                      color: Color(MyColors.themeColor),
                                    ),
                                    SizedBox(width: 8),
                                    Text("Mark as Received"),
                                  ],
                                ),
                              ),
                              if (Commons.admin.type! == "1")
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
                              record.fatherName!,
                              record.image!,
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
                          ),
                          child: const Text(
                            "Delete",
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'Poppins',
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

  Future<void> showClearDialog(BuildContext context, Pending record) async {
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
                    "Receive Pending Payment",
                    style: TextStyle(
                      fontSize: 20,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Are you sure you want to Clear this Record of Pending Rs ${record.pendingAmount}?",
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
                            bool val = await controller.clearPendingDueRecord(
                              context,
                              record.id!,
                              record.studentId!,
                              record.regarding!,
                              record.pendingAmount!,
                              record.name!,
                              record.fatherName!,
                              record.image!,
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
                          ),
                          child: const Text(
                            "Yes",
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'Poppins',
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
      studentFeeList = await controller.fetchPendingDuesFeeRecords(context);
      studentFeeList = studentFeeList.reversed.toList();
      filteredList.addAll(studentFeeList);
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
