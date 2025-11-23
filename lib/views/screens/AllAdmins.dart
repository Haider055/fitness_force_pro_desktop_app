import 'dart:io';
import 'dart:ui';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/controllers/AllAdminsController.dart';
import 'package:fitness_force_desktop_app/models/Admin.dart';
import 'package:fitness_force_desktop_app/views/screens/EditMemberData.dart';
import 'package:fitness_force_desktop_app/views/screens/MainScreen.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AllAdmins extends StatefulWidget {
  const AllAdmins({super.key});

  @override
  State<AllAdmins> createState() => _AllAdminsState();
}

class _AllAdminsState extends State<AllAdmins> {
  final AllAdminsController controller = Get.put(AllAdminsController());

  List<Admin> data = [];
  bool isloading = false;

  Future<List<Admin>> getListAsFutureList(List<Admin> list) async {
    Iterable l = list;
    return list;
  }

  @override
  void initState() {
    // it will call when frontend view is ready and shown
    super.initState();
    getAdmins();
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
            borderRadius: BorderRadiusGeometry.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              isloading
                  ? Expanded(
                      child: const Center(
                        child: CircularProgressIndicator(
                          color: Color(MyColors.themeColor),
                        ),
                      ),
                    )
                  : Expanded(
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 16.0),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Center(
                                    child: HeadingTextW500(
                                      text: "Admin",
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
                                      text: "Type",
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
                                      text: "Username",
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
                          Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: buildPosts(data),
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

  Widget buildPosts(List<Admin> admins) {
    // ListView Builder to show data in a list
    return Expanded(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: admins.length,
        key: ValueKey(admins.length),
        itemBuilder: (context, index) {
          final admin = admins[index];
          return Card(
            color: index % 2 == 0
                ? Color(MyColors.appbackgroundColor)
                : Color(MyColors.white),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(0),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Center(
                      child: HeadingTextW500(
                        text: admin.name!,
                        centerAlign: false,
                        size: 15,
                        color: MyColors.black,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Center(
                      child: HeadingTextW500(
                        text: admin.type! == "1" ? "Super-Admin" : "Admin",
                        centerAlign: true,
                        size: 14,
                        color: MyColors.black,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Center(
                      child: HeadingTextW500(
                        text: admin.username!,
                        centerAlign: true,
                        size: 14,
                        color: MyColors.black,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: PopupMenuButton<String>(
                      icon: const Icon(Icons.more_vert, color: Colors.black),
                      onSelected: (value) async {
                        if (value == "1") {
                          showPaswordDialog(
                            context,
                            admin.name!,
                            admin.password!,
                          );
                        } else {
                          showDeleteDialog(context, admin.username!);
                        }
                      },
                      itemBuilder: (BuildContext context) =>
                          <PopupMenuEntry<String>>[
                            const PopupMenuItem<String>(
                              value: '1',
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.password_outlined,
                                    color: Color(MyColors.themeColor),
                                  ),
                                  SizedBox(width: 8),
                                  Text("Show Password"),
                                ],
                              ),
                            ),
                            if (admin.type == "0")
                              PopupMenuItem<String>(
                                value: '2',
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
            ),

            //  Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: Stack(
            //     children: [
            //       Column(
            //         children: <Widget>[
            //           Align(
            //             alignment: Alignment.topLeft,
            //             child: Text(
            //               admin.name!,
            //               style: const TextStyle(
            //                 color: Colors.black,
            //                 fontFamily: 'Poppins',
            //                 fontSize: 25.0,
            //                 fontWeight: FontWeight.w500,
            //               ),
            //             ),
            //           ),
            //           const SizedBox(height: 5),
            //           Align(
            //             alignment: Alignment.topLeft,
            //             child: Text(
            //               "Type: ${admin.type!}",
            //               style: const TextStyle(
            //                 color: Colors.black,
            //                 fontFamily: 'Poppins',
            //               ),
            //             ),
            //           ),
            //           const SizedBox(height: 5),
            //           Align(
            //             alignment: Alignment.topLeft,
            //             child: Text(
            //               "Username: ${admin.username!}",
            //               style: const TextStyle(
            //                 color: Colors.black,
            //                 fontFamily: 'Poppins',
            //               ),
            //             ),
            //           ),
            //           const SizedBox(height: 5),
            //           Align(
            //             alignment: Alignment.topLeft,
            //             child: Text(
            //               "Password: ${admin.password!}",
            //               style: const TextStyle(
            //                 color: Colors.black,
            //                 fontFamily: 'Poppins',
            //               ),
            //             ),
            //           ),
            //         ],
            //       ),
            //       admin.type! == "Sub-Admin"
            //           ? Positioned(
            //               right: 1.0,
            //               child: Padding(
            //                 padding: const EdgeInsets.all(4.0),
            //                 child: InkWell(
            //                   onTap: () {
            // Get.defaultDialog(
            //   titleStyle: const TextStyle(fontSize: 30.0),
            //   title: "Deleting Member",
            //   content: Text(
            //     "Are you sure to delete Member ${admin.username!} ?",
            //   ),
            //   middleTextStyle: const TextStyle(
            //     color: Colors.black87,
            //   ),
            //   textConfirm: "Yes",
            //   textCancel: "No",
            //   onCancel: () {},
            //   onConfirm: () async {
            //     String res = await controller
            //         .deleteAdminPlease(admin.username!);
            //     if (res == "ok") {
            //       if (mounted) {
            //         setState(() {
            //           admins.removeAt(index);
            //         });
            //       }
            //       Get.back();
            //     }
            //   },
            // );
            //                   },
            //                   child: Container(
            //                     padding: const EdgeInsets.only(
            //                       left: 8,
            //                       right: 8,
            //                       bottom: 3,
            //                       top: 3,
            //                     ),
            //                     decoration: const BoxDecoration(
            //                       color: Colors.red,
            //                       borderRadius: BorderRadius.all(
            //                         Radius.circular(12.0),
            //                       ),
            //                     ),
            //                     child: const Text(
            //                       "Delete Admin",
            //                       style: TextStyle(color: Colors.white),
            //                     ),
            //                   ),
            //                 ),
            //               ),
            //             )
            //           : const SizedBox(),
            //     ],
            //   ),
            // ),
          );
        },
      ),
    );
  }

  void showDeleteDialog(BuildContext context, String username) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          backgroundColor: Colors.white,
          child: Container(
            width: 400,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Delete Admin",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Are you sure to delete Member $username ?",
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 15, color: Colors.black87),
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
                          onPressed: () async {
                            String res = await controller.deleteAdminPlease(
                              username,
                            );
                            if (res == "ok") {
                              if (mounted) {
                                setState(() {});
                              }
                              Get.back();
                              getAdmins();
                            }
                          },
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFFE0E0E0)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            backgroundColor: Color(MyColors.themeColor),
                          ),
                          child: const Text(
                            "Ok",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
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

  void getAdmins() async {
    try {
      if (mounted) {
        setState(() {
          isloading = true;
        });
      }
      data = await controller.fetchAdmins(); //check if has need to call
      if (mounted) {
        setState(() {
          isloading = false;
        });
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  void showPaswordDialog(
    BuildContext context,
    String username,
    String password,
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
                  SizedBox(height: 10),
                  const Text(
                    "Login Details",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),

                  const SizedBox(height: 20),

                  // Form Fields (Read-Only Style)
                  _infoCard("Username", username),
                  _infoCard("Password", password),

                  const SizedBox(height: 10),

                  // OK Button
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
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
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
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 15, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
