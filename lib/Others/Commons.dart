import 'package:audioplayers/audioplayers.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/CupertinoProgressDialog.dart';
import 'package:fitness_force_desktop_app/models/Admin.dart';
import 'package:fitness_force_desktop_app/models/MonthlyFee.dart';
import 'package:fitness_force_desktop_app/models/Subscriber.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class Commons {
  // static String host = "https://grey-spoonbill-449720.hostingersite.com";
  static String host = "https://fitnessforcepro.com";
  static String adminType = "";
  static String expiryDate = "";
  static String lastAddedMemberId = "";
  static late Admin admin;
  static late MonthlyFee monthlyFee;
  static late Subscriber subscriber;
  static RxString headingText = "".obs;
  static RxBool showNotificationIcon = false.obs;

  static String getCurrentDateSimple() {
    String date = "";
    try {
      DateTime dateToday = DateTime.now();
      date = dateToday.toString().substring(0, 10);
      date = DateFormat("dd-mm-yyyy").format(dateToday);
      date ??= "";
    } catch (e) {
      e.toString();
    }
    return date;
  }

  static String getCurrentDate() {
    String date = "";
    try {
      DateTime dateToday = DateTime.now();
      date = dateToday.toString().substring(0, 10);
      date = DateFormat("dd MMM, yyyy").format(dateToday);
      date ??= "";
    } catch (e) {
      e.toString();
    }
    return date;
  }

  static String getCurrentTime() {
    String time = "";
    try {
      final now = DateTime.now();
      time = DateFormat('HH:mm:ss').format(now);
    } catch (e) {
      e.toString();
    }
    return time;
  }

  static String getCurrentTimeHumanRead() {
    String time = "";
    try {
      final now = DateTime.now();
      time = DateFormat('h:mm a').format(now);
    } catch (e) {
      e.toString();
    }
    return time;
  }

  static String convertDateFormat(String dateStr) {
    // Parse the original date string
    DateTime date = DateFormat("dd-MM-yyyy").parse(dateStr);

    // Format it to desired format
    String formattedDate = DateFormat("dd MMM, yyyy").format(date);

    return formattedDate;
  }

  static void showProgressDialog(BuildContext context) {
    Get.dialog(
      WillPopScope(
        onWillPop: () async => false,
        child: const CupertinoProgressDialog(msg: 'Please Wait'),
      ),
      barrierDismissible: false,
    );
  }

  static Future<void> playBuzzer() async {
    final player = AudioPlayer();
    player.stop();
    await player.play(UrlSource('lib/assets/sounds/17571.mp3'), volume: 1.0);
  }

  static void hideProgressDialog() {
    if (Get.isDialogOpen!) {
      Get.back();
    }
  }

  static void showCommonDialog(
    BuildContext context,
    String heading,
    String desc,
  ) {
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
                  Text(
                    heading,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    desc,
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
                          onPressed: () => Navigator.pop(context, false),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFFE0E0E0)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            backgroundColor: const Color(MyColors.themeColor),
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
}
