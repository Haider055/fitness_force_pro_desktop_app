import 'package:fitness_force_desktop_app/Others/AppTheme.dart';
import 'package:fitness_force_desktop_app/Others/DBFunctions.dart';
import 'package:fitness_force_desktop_app/models/Settings.dart';
import 'package:fitness_force_desktop_app/views/screens/SettingsScreen.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/controllers/AllStudentsController.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:fitness_force_desktop_app/views/widgets/MyButton.dart';
import 'package:get/get.dart';

import 'package:photo_viewer/photo_viewer.dart';

class AllStudents extends StatefulWidget {
  const AllStudents({super.key});

  @override
  State<AllStudents> createState() => _AllStudentsState();
}

class _AllStudentsState extends State<AllStudents> {
  Future<List<Student>> studentsFuture = Future(() => []);
  TextEditingController searchController = TextEditingController();
  final AllStudentsController controller = Get.put(AllStudentsController());
  List<Student> filteredStudents = [];
  bool isLoading = true;
  List<Student> aLLStudents = [];
  int totalRecords = 0;
  bool isGenderSensitive = false;

  Future<List<Student>> getListAsFutureList(List<Student> list) async {
    Iterable l = list;
    return list;
  }

  @override
  void initState() {
    // it will call when frontend view is ready and shown
    super.initState();
    getStudentsList();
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
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: <Widget>[
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                height: MediaQuery.of(context).size.height / 7,
                color: const Color(MyColors.themeBlueColor),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Color(MyColors.white),
                      ),
                      onPressed: () {
                        try {
                          Navigator.pop(context);
                        } catch (e) {
                          throw Exception(e);
                        }
                      },
                    ),
                    const Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Heading1(labelText: "Gym Members"),
                    ),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.only(right: 22.0, top: 8),
                      child: SizedBox(
                        width: 500,
                        child: TextField(
                          controller: searchController,
                          cursorColor: const Color(MyColors.white),
                          style: const TextStyle(
                            color: Color(MyColors.white),
                            fontSize: 17.0,
                            fontWeight: FontWeight.w500,
                          ),
                          decoration: InputDecoration(
                            prefixIcon: const Icon(
                              Icons.search,
                              color: Color(MyColors.white),
                            ),
                            labelText: "Search Member By Name",
                            labelStyle: const TextStyle(
                              color: Color(MyColors.white),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Color(MyColors.white),
                              ),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Color(MyColors.white),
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
              ),
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 32.0, top: 8.0),
                  child: Text(
                    "Records Found: $totalRecords",
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      color: Color(MyColors.midGrayColor),
                    ),
                  ),
                ),
              ),
              isLoading
                  ? const Expanded(
                      child: Center(
                        child: CircularProgressIndicator(
                          color: Color(MyColors.themeBlueColor),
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
                            color: Color(MyColors.black),
                            fontWeight: FontWeight.w500,
                            fontSize: 16.0,
                          ),
                        ),
                      ),
                    )
                  : Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: FutureBuilder<List<Student>>(
                          future: studentsFuture,
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return const Center(
                                child: CircularProgressIndicator(
                                  color: Color(MyColors.themeBlueColor),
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
        ],
      ),
    );
  }

  Widget buildPosts(List<Student> students) {
    // ListView Builder to show data in a list
    return ListView.builder(
      itemCount: students.length,
      reverse: false,
      key: ValueKey(filteredStudents.length),
      itemBuilder: (context, index) {
        final student = students[index];
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 4.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
            boxShadow: AppTheme.cardShadow,
          ),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 5.0),
                              child: Text(
                                "ID: ${student.id!}",
                                style: const TextStyle(
                                  color: Color(MyColors.themeBlueColor),
                                  fontSize: 16.0,
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            const SizedBox(width: 24),
                            student.imageUrl != null
                                ? SizedBox(
                                    height: 42,
                                    width: 42,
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
                                            "${Commons.host}/Apis/${student.imageUrl!}",
                                      ),
                                    ),
                                  )
                                : const CircleAvatar(
                                    radius: 16,
                                    backgroundImage: AssetImage(
                                      "lib/assets/images/noProfileimage.jpg",
                                    ),
                                  ),
                            const SizedBox(width: 16),
                            Text(
                              student.name!,
                              style: const TextStyle(
                                color: Color(MyColors.themeBlueColor),
                                fontSize: 19.0,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(width: 5),
                            const Text(
                              "/",
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                color: Color(MyColors.themeBlueColor),
                              ),
                            ),
                            const SizedBox(width: 5),
                            Text(
                              student.fatherName!,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                color: Color(MyColors.themeBlueColor),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            InkWell(
                              onTap: () {
                                Get.defaultDialog(
                                  backgroundColor: Colors.white,
                                  titleStyle: const TextStyle(fontSize: 30.0),
                                  title: "Member Details",
                                  contentPadding: const EdgeInsets.all(8),
                                  middleText: "You clicked the text!",
                                  content: SizedBox(
                                    height:
                                        MediaQuery.of(context).size.height *
                                        0.7,
                                    child: SingleChildScrollView(
                                      child: Column(
                                        children: <Widget>[
                                          student.imageUrl != null
                                              ? Padding(
                                                  padding: const EdgeInsets.all(
                                                    8.0,
                                                  ),
                                                  child: SizedBox(
                                                    height: 100,
                                                    width: 100,
                                                    child: ClipOval(
                                                      child: PhotoViewerImage(
                                                        fit: BoxFit.cover,
                                                        errorWidget: (p0, p1, p2) {
                                                          return const CircleAvatar(
                                                            radius: 16,
                                                            backgroundImage:
                                                                AssetImage(
                                                                  "lib/assets/images/noProfileimage.jpg",
                                                                ),
                                                          );
                                                        },
                                                        borderRadius: 16,
                                                        imageUrl:
                                                            "${Commons.host}/Apis/${student.imageUrl!}",
                                                      ),
                                                    ),
                                                  ),
                                                )
                                              : const Padding(
                                                  padding: EdgeInsets.all(8.0),
                                                  child: CircleAvatar(
                                                    radius: 16,
                                                    backgroundImage: AssetImage(
                                                      "lib/assets/images/noProfileimage.jpg",
                                                    ),
                                                  ),
                                                ),
                                          Text(
                                            "ID: ${student.id!}",
                                            style: const TextStyle(
                                              fontFamily: 'Poppins',
                                              fontWeight: FontWeight.w500,
                                              fontSize: 20.0,
                                            ),
                                          ),
                                          Text(
                                            student.name!,
                                            style: const TextStyle(
                                              fontFamily: 'Poppins',
                                              fontWeight: FontWeight.w500,
                                              fontSize: 20.0,
                                            ),
                                          ),
                                          Text(
                                            "Father Name:  ${student.fatherName!}",
                                            style: const TextStyle(
                                              fontFamily: 'Poppins',
                                              fontSize: 16.0,
                                            ),
                                          ),
                                          Text(
                                            "Phone:  ${student.phone!}",
                                            style: const TextStyle(
                                              fontFamily: 'Poppins',
                                              fontSize: 16.0,
                                            ),
                                          ),
                                          Text(
                                            "Cnic:  ${student.cnic!}",
                                            style: const TextStyle(
                                              fontFamily: 'Poppins',
                                              fontSize: 16.0,
                                            ),
                                          ),
                                          Text(
                                            "Age:  ${student.age!} years",
                                            style: const TextStyle(
                                              fontSize: 16.0,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                          Text(
                                            "Weight:  ${student.weight!} Kg",
                                            style: const TextStyle(
                                              fontSize: 16.0,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                          Text(
                                            "Arm Size:  ${student.armSize!} inch",
                                            style: const TextStyle(
                                              fontSize: 16.0,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                          Text(
                                            "Chest Size:  ${student.chestSize!} inch",
                                            style: const TextStyle(
                                              fontSize: 16.0,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                          Text(
                                            "Belly Size:  ${student.bellySize!} inch",
                                            style: const TextStyle(
                                              fontSize: 16.0,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                          Text(
                                            "Waist Size:  ${student.waistSize!} inch",
                                            style: const TextStyle(
                                              fontSize: 16.0,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                          Text(
                                            "Monthly Fee:  Rs ${student.fee!}",
                                            style: const TextStyle(
                                              fontSize: 16.0,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                          Text(
                                            "Admission Fee:  Rs ${student.admissionFee!}",
                                            style: const TextStyle(
                                              fontSize: 16.0,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                          Text(
                                            "Total Fee:  Rs ${student.total!}",
                                            style: const TextStyle(
                                              fontSize: 16.0,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                          Text(
                                            "Due Fee:  Rs ${student.dueFee!}",
                                            style: const TextStyle(
                                              fontSize: 16.0,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                          Text(
                                            "Package:  ${student.package!}",
                                            style: const TextStyle(
                                              fontSize: 16.0,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                          Text(
                                            "Next Fee Date:  ${student.comingFeeDate!}",
                                            style: const TextStyle(
                                              fontSize: 16.0,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                          Text(
                                            "Password:  ${student.password!}",
                                            style: const TextStyle(
                                              fontSize: 16.0,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                          Text(
                                            " Admission Date:  ${student.joiningDate!} ${student.joinTime!} ",
                                            style: const TextStyle(
                                              fontSize: 16.0,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  textConfirm: "OK",
                                  confirm: MyButton(
                                    text: "OK",
                                    textColor: MyColors.white,
                                    color: MyColors.themeBlueColor,
                                    onPressed: () {
                                      Get.back(); // Close the dialog
                                    },
                                  ),
                                  confirmTextColor: Colors.white,
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.only(
                                  left: 8,
                                  right: 8,
                                  bottom: 3,
                                  top: 3,
                                ),
                                child: const Text(
                                  "Details",
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    color: Color(MyColors.themeBlueColor),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: InkWell(
                                onTap: () async {
                                  // var res = await Get.to(
                                  //   () => const EditMemberdata(),
                                  //   arguments: student,
                                  // );
                                  // if (res == "update") {
                                  //   aLLStudents.clear();
                                  //   getStudentsList();
                                  // }
                                },
                                child: Container(
                                  padding: const EdgeInsets.only(
                                    left: 8,
                                    right: 8,
                                    bottom: 3,
                                    top: 3,
                                  ),
                                  child: const Text(
                                    "Update",
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      color: Color(MyColors.themeBlueColor),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: InkWell(
                                onTap: () {
                                  Get.defaultDialog(
                                    backgroundColor: Colors.white,
                                    titleStyle: const TextStyle(fontSize: 30.0),
                                    title: "Deleting Member Permanently",
                                    titlePadding: const EdgeInsets.all(12),
                                    content: Container(
                                      child: Text(
                                        "Are you sure to Permanently Remove Member ID ${student.id!} ?",
                                        style: TextStyle(fontFamily: 'Poppins'),
                                      ),
                                    ),
                                    middleTextStyle: const TextStyle(
                                      color: Colors.black87,
                                    ),
                                    textConfirm: "OK",
                                    confirm: MyButton(
                                      text: "OK",
                                      textColor: MyColors.white,
                                      color: MyColors.themeBlueColor,
                                      onPressed: () async {
                                        bool res = await controller
                                            .deleteStudentPlease(
                                              student.id!,
                                              student.imageUrl!,
                                            );
                                        if (res) {
                                          Get.back();
                                          Get.snackbar(
                                            "Member Removed Successfully",
                                            colorText: Colors.white,
                                            "",
                                            backgroundColor: Colors.green,
                                          );
                                          if (mounted) {
                                            setState(() {
                                              aLLStudents.remove(student);
                                              studentsFuture =
                                                  getListAsFutureList(
                                                    aLLStudents,
                                                  );
                                            });
                                          }
                                        } else {}
                                      },
                                    ),
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.only(
                                    left: 8,
                                    right: 8,
                                    bottom: 3,
                                    top: 3,
                                  ),
                                  child: const Text(
                                    "Delete",
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      color: Color(MyColors.themeBlueColor),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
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

  void getStudentsList() async {
    try {
      Settings? settings = await Dbfunctions.getSettings();
      if (settings != null) {
        if (settings.keepGenderSensitive != null) {
          isGenderSensitive = settings.keepGenderSensitive == '1'
              ? true
              : false;
        }
      }
      aLLStudents = await controller.getAllStudentsList();
      aLLStudents = aLLStudents.reversed.toList();
      if (isGenderSensitive) {
        if (Commons.admin.gender == "Male") {
          for (var i = 0; i < aLLStudents.length; i++) {}
        }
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
}
