import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/Texts/Heading2.dart';
import 'package:fitness_force_desktop_app/controllers/AllStudentsController.dart';
import 'package:fitness_force_desktop_app/controllers/NotificationsController.dart';
import 'package:fitness_force_desktop_app/models/Notify.dart';
import 'package:fitness_force_desktop_app/views/screens/MainScreen.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:fitness_force_desktop_app/views/widgets/Headingdescription.dart';
import 'package:fitness_force_desktop_app/views/widgets/MyButton.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:io';
import 'dart:convert';
import 'package:intl/intl.dart';

import 'package:photo_viewer/photo_viewer.dart';

class Notifications extends StatefulWidget {
  const Notifications({super.key});

  @override
  State<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  Future<List<Notify>> studentsFuture = Future(() => []);
  TextEditingController searchController = TextEditingController();
  final NotificationscCntroller controller = Get.put(NotificationscCntroller());
  List<Notify> filteredStudents = [];
  List<Notify> aLLNotifications = [];
  RxInt totalRecords = 0.obs;
  bool update = false;
  RxBool isLoading = true.obs;

  Future<List<Notify>> getListAsFutureList(List<Notify> list) async {
    Iterable l = list;
    return list;
  }

  @override
  void initState() {
    // it will call when frontend view is ready and shown
    super.initState();
    getNotficationsList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: Obx(() {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              flex: 9,
              child: Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: isLoading.value
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: Color(MyColors.themeColor),
                        ),
                      )
                    : Column(
                        children: [
                          Align(
                            alignment: Alignment.topRight,
                            child: Padding(
                              padding: const EdgeInsets.only(
                                right: 16.0,
                                top: 5.0,
                                bottom: 5.0,
                              ),
                              child: Text(
                                "Records Found: ${totalRecords.value}",
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  color: Color(MyColors.midGrayColor),
                                ),
                              ),
                            ),
                          ),
                          Expanded(child: buildPosts(aLLNotifications)),
                        ],
                      ),
              ),
            ),
            Expanded(
              child: Center(
                child: SizedBox(
                  width: 210,
                  height: 40,
                  child: ElevatedButton(
                    onPressed: () async {
                      showDeleteAllDialog(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(MyColors.themeColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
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
            ),
          ],
        );
      }),
    );
  }

  void showDeleteAllDialog(BuildContext context) {
    showDialog(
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
                    "Delete All Notifications",
                    style: TextStyle(
                      fontSize: 20,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "Are you sure to delete All Notifications?",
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
                          onPressed: () async {
                            Get.back();
                          },
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFFE0E0E0)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            backgroundColor: const Color(
                              MyColors.calenderGrayColor,
                            ),
                          ),
                          child: const Text(
                            "Cancel",
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      SizedBox(
                        width: 110,
                        height: 40,
                        child: OutlinedButton(
                          onPressed: () async {
                            try {
                              bool res = await controller
                                  .clearAllNotification();
                              if (res) {
                                update = true;
                                aLLNotifications.clear();
                                // final prefs =
                                //     await SharedPreferences.getInstance();
                                // await prefs.setString('notification_count', "0");

                                totalRecords.value = 0;
                                if (mounted) {
                                  setState(() {});
                                }
                              }
                            } catch (e) {
                              throw Exception(e);
                            }
                          },
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFFE0E0E0)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            backgroundColor: const Color(MyColors.themeColor),
                          ),
                          child: const Text(
                            "Yes",
                            style: TextStyle(
                              fontFamily: 'Poppins',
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

  Widget buildPosts(List<Notify> notifications) {
    // ListView Builder to show data in a list
    return ListView.builder(
      itemCount: aLLNotifications.length,
      itemBuilder: (context, index) {
        final notification = aLLNotifications[index];
        String date = "";
        String time = "";
        String input = notification.dateTime ?? "";
        if (input.isNotEmpty) {
          int lastSpace = input.lastIndexOf(" ");

          date = input.substring(0, lastSpace);
          time = input.substring(lastSpace + 1);
        }

        // Split by space, last part is time, rest is date
        return Container(
          color: index % 2 == 0
              ? const Color(MyColors.appbackgroundColor)
              : const Color(MyColors.white),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  flex: 10,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Text(
                          notification.tite!,
                          textAlign: TextAlign.start,
                          style: const TextStyle(
                            color: Color(MyColors.themeColor),
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),

                      Row(
                        children: [
                          const SizedBox(width: 10),
                          SvgPicture.asset(
                            "lib/assets/icons/bellIconpurple.svg",
                            width: 40,
                            height: 40,
                          ),
                          const SizedBox(width: 12),
                          notification.image != null &&
                                  notification.studentName != null &&
                                  notification.fatherName != null &&
                                  notification.image!.isNotEmpty &&
                                  notification.studentName!.isNotEmpty &&
                                  notification.fatherName!.isNotEmpty
                              ? Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    notification.image != null
                                        ? SizedBox(
                                            height: 55,
                                            width: 55,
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
                                                    "${Commons.host}/Test/${notification.image}",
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          notification.studentName!,
                                          style: const TextStyle(
                                            color: Color(MyColors.black),
                                            fontFamily: 'Poppins',
                                            fontSize: 15.0,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        Text(
                                          notification.fatherName!,
                                          style: const TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 13.5,
                                            color: Color(MyColors.grayColor2),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(width: 12),
                                  ],
                                )
                              : const SizedBox(),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  notification.message!,
                                  textAlign: TextAlign.start,
                                  maxLines: 2,
                                  style: const TextStyle(
                                    color: Color(MyColors.black),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Poppins',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        SvgPicture.asset(
                          "lib/assets/icons/timeIconpurple.svg",
                          width: 26,
                          height: 26,
                        ),
                        const SizedBox(width: 10),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              date,
                              textAlign: TextAlign.start,
                              maxLines: 2,
                              style: const TextStyle(
                                color: Color(MyColors.black),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                fontFamily: 'Poppins',
                              ),
                            ),
                            Text(
                              time,
                              textAlign: TextAlign.start,
                              maxLines: 2,
                              style: const TextStyle(
                                color: Color(MyColors.black),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                fontFamily: 'Poppins',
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
        );
      },
    );
  }

  void getNotficationsList() async {
    try {
      aLLNotifications = await controller.getAllNotfiLicationsst();
      aLLNotifications = aLLNotifications.reversed.toList();
      if (mounted) {
        isLoading.value = false;
        totalRecords.value = aLLNotifications.length;
        Commons.showNotificationIcon.value = false;
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}

class backImg extends StatelessWidget {
  const backImg({super.key});
  @override
  Widget build(BuildContext context) {
    return Image.asset(
      "lib/assets/images/cfc_backimage.jpg",
      fit: BoxFit.fill,
      colorBlendMode: BlendMode.darken,
      color: Colors.black.withOpacity(0.2),
      height: 1000,
      width: MediaQuery.of(context).size.width,
    );
  }
}
