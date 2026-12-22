import 'dart:async';
import 'dart:ffi';

import 'package:fitness_force_desktop_app/Others/AppTheme.dart';
import 'package:fitness_force_desktop_app/Others/DBFunctions.dart';
import 'package:fitness_force_desktop_app/views/widgets/AppCard.dart';
import 'package:fitness_force_desktop_app/views/widgets/StatCard.dart';
import 'package:fitness_force_desktop_app/Others/SubMainScreens/ExtraServicesSubScreen.dart';
import 'package:fitness_force_desktop_app/Others/SubMainScreens/InventorySubScreen.dart';
import 'package:fitness_force_desktop_app/Others/SubMainScreens/MemberSubScreen.dart';
import 'package:fitness_force_desktop_app/models/DashBoardData.dart';
import 'package:fitness_force_desktop_app/models/NotificationCount.dart';
import 'package:fitness_force_desktop_app/models/Notify.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:fitness_force_desktop_app/views/screens/ContactUsScreen.dart';
import 'package:fitness_force_desktop_app/views/screens/SettingsScreen.dart';
import 'package:fitness_force_desktop_app/views/screens/SubscriptionExpiredScreen.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW600.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW700.dart';
import 'package:fitness_force_desktop_app/views/widgets/Headingdescription.dart';
import 'package:fitness_force_desktop_app/views/widgets/notificatnIconWithBadget.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Buttons/HomeScreenCards.dart';
import 'package:fitness_force_desktop_app/Buttons/MainScreenCards.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/Others/SubMainScreens/AdminSubScreen.dart';
import 'package:fitness_force_desktop_app/Others/SubMainScreens/AttendanceSubScreen.dart';
import 'package:fitness_force_desktop_app/Others/SubMainScreens/ExpencesSubScreen.dart';
import 'package:fitness_force_desktop_app/Others/SubMainScreens/FeeSubScreen.dart';
import 'package:fitness_force_desktop_app/Others/SubMainScreens/ProductSubScreen.dart';
import 'package:fitness_force_desktop_app/controllers/MainScreenController.dart';
import 'package:fitness_force_desktop_app/views/screens/AdminLoginScreen.dart';
import 'package:fitness_force_desktop_app/views/screens/AllStudents.dart';
import 'package:fitness_force_desktop_app/views/screens/Notifications.dart';
import 'package:fitness_force_desktop_app/views/widgets/MyButton.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:photo_viewer/photo_viewer.dart';
import 'package:qr_flutter/qr_flutter.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  String adminName = "";
  String adminType = "";
  bool progress = true;
  String notificationsCount = "0";
  bool isFirstTime = true;
  String newNotificationsCount = "0";
  final MainScreenController controller = Get.put(MainScreenController());
  RxInt selectedOption = 0.obs;
  DashboardData? dashboardData;
  List<DateTime> currentWeek = [];
  int todayDate = 0;
  Widget _rightSideView = const Center(
    child: HeadingTextW500(
      text: "dummy",
      centerAlign: false,
      size: 14,
      color: MyColors.white,
    ),
  );
  RxString totalTrainers = "".obs;
  RxString totalMembers = "".obs;
  RxString addedThisMonth = "".obs;
  RxString todayPresent = "".obs;
  RxBool isActive = true.obs;
  RxString expiryDate = "".obs;
  RxString androidAppLink = "".obs;
  RxString iosAppLink = "".obs;
  RxString topText = "Members".obs;

  Timer? _timer;

  bool onScreen = true;

  void startRepeatingFunction() {
    _timer = Timer.periodic(const Duration(seconds: 60), (timer) {
      if (onScreen) {
        getNotificationsInfo();
        runDashboardData();
      } else {}
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    if (_timer != null) {
      _timer!.cancel();
    }
  }

  @override
  void initState() {
    super.initState();
    runDashboardData();
    getCurrentWeekDates();
    getNotificationsInfo();
    startRepeatingFunction();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(MyColors.appbackgroundColor),
        body: Row(
          children: [
            Expanded(
              flex: 3,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(9),
                    bottomRight: Radius.circular(11),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 14,
                      offset: const Offset(3, 0),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 14),
                    SvgPicture.asset(
                      "lib/assets/icons/main_icon.svg",
                      fit: BoxFit.contain,
                      height: 40,
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            _navItem(
                              index: 0,
                              label: "Overview",
                              iconBuilder: (selected) => SvgPicture.asset(
                                selected
                                    ? "lib/assets/icons/overview_icon.svg"
                                    : "lib/assets/icons/overiewGray.svg",
                              ),
                            ),
                            _navItem(
                              index: 1,
                              label: "Members",
                              iconBuilder: (selected) => SvgPicture.asset(
                                selected
                                    ? "lib/assets/icons/membersWhite.svg"
                                    : "lib/assets/icons/members_icon.svg",
                              ),
                            ),
                            _navItem(
                              index: 2,
                              label: "Fee",
                              iconBuilder: (selected) => SvgPicture.asset(
                                selected
                                    ? "lib/assets/icons/feeIconWhite.svg"
                                    : "lib/assets/icons/fee_icon.svg",
                              ),
                            ),
                            _navItem(
                              index: 3,
                              label: "Attendance",
                              iconBuilder: (selected) => SvgPicture.asset(
                                selected
                                    ? "lib/assets/icons/attendanceIconWhite.svg"
                                    : "lib/assets/icons/attendance_icon.svg",
                              ),
                            ),
                            if (Commons.admin.type == "1")
                              _navItem(
                                index: 4,
                                label: "Admin & Trainer",
                                iconBuilder: (selected) => Icon(
                                  Icons.admin_panel_settings_outlined,
                                  color: selected
                                      ? Colors.white
                                      : Colors.blueGrey,
                                  size: 22,
                                ),
                              ),
                            _navItem(
                              index: 5,
                              label: "Sale and Expence",
                              iconBuilder: (selected) => selected
                                  ? Image.asset(
                                      "lib/assets/icons/expanceIcon.png",
                                      width: 24,
                                      height: 24,
                                    )
                                  : SvgPicture.asset(
                                      "lib/assets/icons/expences_icon.svg",
                                    ),
                            ),
                            if (Commons.admin.type == "1")
                              _navItem(
                                index: 6,
                                label: "Inventory",
                                iconBuilder: (selected) => SvgPicture.asset(
                                  selected
                                      ? "lib/assets/icons/inventoryIconwhite.svg"
                                      : "lib/assets/icons/inventoryIcon.svg",
                                  width: 26,
                                  height: 26,
                                ),
                              ),
                            _navItem(
                              index: 7,
                              label: "Extra Services",
                              iconBuilder: (selected) => selected
                                  ? Image.asset(
                                      "lib/assets/icons/NotificationWhiteicon.png",
                                      width: 24,
                                      height: 24,
                                    )
                                  : SvgPicture.asset(
                                      "lib/assets/icons/bell_icon.svg",
                                    ),
                            ),
                            if (Commons.admin.type == "1")
                              _navItem(
                                index: 8,
                                label: "Notification",
                                iconBuilder: (selected) => selected
                                    ? Image.asset(
                                        "lib/assets/icons/NotificationWhiteicon.png",
                                        width: 24,
                                        height: 24,
                                      )
                                    : SvgPicture.asset(
                                        "lib/assets/icons/bell_icon.svg",
                                      ),
                              ),
                            _navItem(
                              index: 9,
                              label: "Contact us",
                              iconBuilder: (selected) => SvgPicture.asset(
                                "lib/assets/icons/contactus_support.svg",
                                colorFilter: selected
                                    ? const ColorFilter.mode(
                                        Colors.white,
                                        BlendMode.srcIn,
                                      )
                                    : null,
                              ),
                            ),
                            if (Commons.admin.type == "1")
                              _navItem(
                                index: 10,
                                label: "Settings",
                                iconBuilder: (selected) => Icon(
                                  Icons.settings,
                                  size: 22,
                                  color: selected ? Colors.white : Colors.grey,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 10.0,
                        right: 10.0,
                        top: 4.0,
                        bottom: 14.0,
                      ),
                      child: MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GestureDetector(
                          onTap: () {
                            try {
                              Dbfunctions.clearAllAdmins();
                              if (_timer != null && _timer!.isActive) {
                                _timer!.cancel();
                              }
                              Get.to(
                                const AdminLoginScreen(),
                                transition: Transition.rightToLeft,
                                duration: const Duration(milliseconds: 500),
                              );
                            } catch (e) {
                              throw Exception(e);
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 11,
                              horizontal: 14,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(MyColors.appbackgroundColor),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SvgPicture.asset(
                                  "lib/assets/icons/logoutIcon.svg",
                                ),
                                const SizedBox(width: 12),
                                const Headingdescription(
                                  text: "Logout",
                                  centerAlign: false,
                                  size: 16,
                                  color: MyColors.themeColor,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 12,
              child: Obx(() {
                return selectedOption.value == 0
                    ? dashboardView()
                    : Column(
                        children: [
                          Expanded(
                            flex: 1,
                            child: topBar(Commons.headingText.value),
                          ),
                          Expanded(flex: 9, child: _rightSideView),
                        ],
                      );
              }),
            ),
          ],
        ),
      ),
    );
  }

  void updateRightSideView(Widget view) {
    setState(() {
      _rightSideView = view;
    });
  }

  Widget dashboardView() {
    return Obx(() {
      return Column(
        children: [
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    left: 12.0,
                    right: 12.0,
                    top: 3.0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 6),
                          HeadingTextW700(
                            text: Commons.subscriber.gymName,
                            centerAlign: false,
                            size: 27,
                            color: MyColors.black,
                          ),
                          HeadingTextW600(
                            text: "Subscription ID: ${Commons.subscriber.id}",
                            centerAlign: false,
                            size: 17,
                            color: MyColors.black,
                          ),
                          Row(
                            children: [
                              const HeadingTextW600(
                                text: "Hey",
                                centerAlign: false,
                                size: 20,
                                color: MyColors.black,
                              ),
                              HeadingTextW600(
                                text: ", ${Commons.admin.name ?? "N/A"}",
                                centerAlign: false,
                                size: 20,
                                color: MyColors.themeColor,
                              ),
                              const SizedBox(width: 9),
                              HeadingTextW600(
                                text: Commons.admin.type == "1"
                                    ? "(Super-Admin)"
                                    : "(Admin)",
                                centerAlign: false,
                                size: 13,
                                color: MyColors.grayColor2,
                              ),
                            ],
                          ),
                        ],
                      ),
                      AppCard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        child: Row(
                          children: [
                            NotificatnIconWithBadget(
                              itemCount: 3,
                              onPressed: () {
                                try {} catch (e) {
                                  throw Exception(e);
                                }
                              },
                            ),
                            const SizedBox(width: 10),
                            Container(
                              height: 30,
                              color: const Color(MyColors.grayColor2),
                              width: 0.5,
                            ),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 0,
                              children: [
                                HeadingTextW500(
                                  text: Commons.admin.name ?? "N/A",
                                  centerAlign: false,
                                  size: 14,
                                  color: MyColors.themeColor,
                                ),
                                Headingdescription(
                                  text: Commons.admin.username ?? "N/A",
                                  centerAlign: false,
                                  size: 12,
                                  color: MyColors.black,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: AppCard(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(currentWeek.length, (index) {
                  bool val = false;
                  if (currentWeek.elementAt(index).day == todayDate) {
                    val = true;
                  }
                  return Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: Container(
                      width: MediaQuery.of(context).size.width / 10.5,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: val
                            ? const Color(MyColors.themeColor)
                            : const Color(MyColors.appbackgroundColor),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          HeadingTextW600(
                            text: getCurrentMonthName(
                              currentWeek.elementAt(index).month,
                            ),
                            centerAlign: true,
                            size: 22,
                            color: val ? MyColors.white : MyColors.themeColor,
                          ),
                          HeadingTextW700(
                            text: "${currentWeek.elementAt(index).day}",
                            centerAlign: true,
                            size: 28,
                            color: val ? MyColors.white : MyColors.black,
                          ),
                          HeadingTextW600(
                            text: getCurrentWeekDayName(
                              currentWeek.elementAt(index).weekday,
                            ),
                            centerAlign: true,
                            size: 20,
                            color: val ? MyColors.white : MyColors.grayColor2,
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: StatCard(
                        iconAsset: "lib/assets/icons/totalPresentIcon.svg",
                        title: "Today Present",
                        value: todayPresent.value,
                        subtitle: "Marked Attendance",
                        accentColor: MyColors.themeBlueColor,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: StatCard(
                        iconAsset: "lib/assets/icons/totalTrainersIcon.svg",
                        title: "Total Members",
                        value: totalMembers.value,
                        subtitle: "Active Members",
                        accentColor: MyColors.themeColor,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: StatCard(
                        iconAsset: "lib/assets/icons/totalTrainersIcon.svg",
                        title: "New Members",
                        value: addedThisMonth.value,
                        subtitle: "Members Added this Month",
                        accentColor: MyColors.successColor,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: StatCard(
                        iconAsset: "lib/assets/icons/totalMembersIcon.svg",
                        title: "Total Admins",
                        value: totalTrainers.value,
                        subtitle: "Admins",
                        accentColor: MyColors.themeBlueColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 4.0, left: 4.0),
                    child: AppCard(
                      padding: EdgeInsets.zero,
                      child: Stack(
                        children: [
                          Positioned(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    "lib/assets/icons/subscriptionStatusIcon.svg",
                                    width: 30,
                                    height: 30,
                                  ),
                                  SizedBox(width: 10),
                                  HeadingTextW700(
                                    text: "Subscription Status",
                                    centerAlign: false,
                                    size: 18,
                                    color: MyColors.black,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 4.0),
                                      child: SvgPicture.asset(
                                        isActive.value
                                            ? "lib/assets/icons/active_green_icon.svg"
                                            : "lib/assets/icons/inactiveIcon.svg",
                                        height: 14,
                                        width: 14,
                                      ),
                                    ),
                                    SizedBox(width: 6),
                                    HeadingTextW600(
                                      text: isActive.value
                                          ? "Active"
                                          : "Expired",
                                      centerAlign: false,
                                      size: 20,
                                      color: MyColors.black,
                                    ),
                                  ],
                                ),
                                HeadingTextW600(
                                  text: "Expiry date: ${expiryDate.value}",
                                  centerAlign: false,
                                  size: 14,
                                  color: MyColors.grayColor2,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 4.0, right: 4.0),
                    child: AppCard(
                      padding: EdgeInsets.zero,
                      child: Stack(
                        children: [
                          Positioned(
                            top: 0,
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Column(
                                children: [
                                  HeadingTextW600(
                                    text:
                                        "Download Now \nFitness Force Member App",
                                    centerAlign: false,
                                    size: 14,
                                    color: MyColors.grayColor1,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Column(
                                children: [
                                  HeadingTextW600(
                                    text: "Attendance QR",
                                    centerAlign: true,
                                    size: 15,
                                    color: MyColors.black,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(6.0),
                                    child: Row(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            showAttendanceQRDialog(context);
                                          },
                                          child: SvgPicture.asset(
                                            "lib/assets/images/scanhereimage.svg",
                                            height: 40,
                                            width: 100,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Positioned(
                            right: 0,
                            child: Row(
                              children: [
                                Column(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.all(5.0),
                                      child: SizedBox(
                                        height: 120,
                                        width: 120,
                                        child: QrImageView(
                                          data: androidAppLink
                                              .value, // your text, URL, or ID
                                          version: QrVersions.auto,
                                          backgroundColor: Colors.white,
                                        ),
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        HeadingTextW500(
                                          text: "ANDROID",
                                          centerAlign: false,
                                          size: 13,
                                          color: MyColors.black,
                                        ),
                                        SizedBox(width: 4),
                                        SvgPicture.asset(
                                          "lib/assets/icons/androidIcon.svg",
                                          height: 30,
                                          width: 30,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.all(5.0),
                                      child: SizedBox(
                                        height: 120,
                                        width: 120,
                                        child: QrImageView(
                                          data: iosAppLink
                                              .value, // your text, URL, or ID
                                          version: QrVersions.auto,
                                          backgroundColor: Colors.white,
                                        ),
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        HeadingTextW500(
                                          text: "IOS",
                                          centerAlign: false,
                                          size: 13,
                                          color: MyColors.black,
                                        ),
                                        SizedBox(width: 4),
                                        SvgPicture.asset(
                                          "lib/assets/icons/iosIcon.svg",
                                          height: 30,
                                          width: 30,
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
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    });
  }

  Widget topBar(String pageName) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 12.0,
        right: 12.0,
        top: 3.0,
        bottom: 1.0,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const SizedBox(width: 12),
              HeadingTextW600(
                text: pageName,
                centerAlign: false,
                size: 24,
                color: MyColors.black,
              ),
            ],
          ),
          AppCard(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                NotificatnIconWithBadget(
                  itemCount: 0,
                  onPressed: () {
                    try {} catch (e) {
                      throw Exception(e);
                    }
                  },
                ),
                const SizedBox(width: 10),
                Container(
                  height: 30,
                  color: const Color(MyColors.grayColor2),
                  width: 0.5,
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 0,
                  children: [
                    HeadingTextW500(
                      text: Commons.admin.name ?? "N/A",
                      centerAlign: false,
                      size: 14,
                      color: MyColors.themeColor,
                    ),
                    Headingdescription(
                      text: Commons.admin.username ?? "N/A",
                      centerAlign: false,
                      size: 12,
                      color: MyColors.black,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<DateTime> getCurrentWeekDates() {
    final now = DateTime.now();

    // Find Monday of the current week
    final monday = now.subtract(Duration(days: now.weekday - 1));
    todayDate = now.day ?? 0;

    // Generate list of 7 dates (Mon → Sun)
    currentWeek = List.generate(7, (i) => monday.add(Duration(days: i)));
    return currentWeek;
  }

  void getNotificationsInfo() async {
    try {
      notificationsCount = await controller.getNotificationsCount();
      print(notificationsCount);
      String savedNotificationCount = "0";
      if (Dbfunctions.getAllNotifictionsCount().isNotEmpty) {
        savedNotificationCount =
            Dbfunctions.getAllNotifictionsCount().first.count!;
      }

      if (isFirstTime) {
        NotificationCount count = NotificationCount("0", notificationsCount);
        Dbfunctions.addOrUpdateNotificationCount(count);
        isFirstTime = false;
      }

      if (int.parse(savedNotificationCount) < int.parse(notificationsCount)) {
        NotificationCount count = NotificationCount("0", notificationsCount);
        Dbfunctions.addOrUpdateNotificationCount(count);
        Commons.showNotificationIcon.value = true;

        showNewNotificationDialog(context);
      }
      if (mounted) {
        setState(() {});
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Widget _navItem({
    required int index,
    required String label,
    required Widget Function(bool selected) iconBuilder,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () => onOptionClick(index),
          child: Obx(() {
            final bool selected = selectedOption.value == index;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOut,
              padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 14),
              decoration: BoxDecoration(
                color: selected
                    ? const Color(MyColors.themeColor)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 22,
                    width: 22,
                    child: Center(child: iconBuilder(selected)),
                  ),
                  const SizedBox(width: 12),
                  Headingdescription(
                    text: label,
                    centerAlign: false,
                    size: 16,
                    color: selected ? MyColors.white : MyColors.black,
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }

  void onOptionClick(int pos) {
    try {
      if (!isActive.value) {
        return;
      }
      if (pos == 1) {
        Commons.headingText.value = "Members";
        _rightSideView = MemberSubScreen(onScreenChange: updateRightSideView);
      } else if (pos == 2) {
        Commons.headingText.value = "Fee";
        _rightSideView = FeeSubScreen(onScreenChange: updateRightSideView);
      } else if (pos == 3) {
        Commons.headingText.value = "Attendance";
        _rightSideView = AttendanceSubScreen(
          onScreenChange: updateRightSideView,
        );
      } else if (pos == 4) {
        Commons.headingText.value = "Admin";
        _rightSideView = AdminSubScreen(onScreenChange: updateRightSideView);
      } else if (pos == 5) {
        Commons.headingText.value = "Sale and Expence";
        _rightSideView = ExpencesSubScreen(onScreenChange: updateRightSideView);
      } else if (pos == 6) {
        Commons.headingText.value = "Inventory";
        _rightSideView = InventorySubScreen(
          onScreenChange: updateRightSideView,
        );
      } else if (pos == 7) {
        Commons.headingText.value = "Extra Services";
        _rightSideView = ExtraServicesSubScreen(
          onScreenChange: updateRightSideView,
        );
      } else if (pos == 8) {
        Commons.headingText.value = "Notification";
        _rightSideView = const Notifications();
      } else if (pos == 9) {
        Commons.headingText.value = "Contact Us";
        _rightSideView = const ContactUsScreen();
      } else if (pos == 10) {
        Commons.headingText.value = "Settings";
        _rightSideView = const SettingsScreen();
      }
      selectedOption.value = pos;
    } catch (e) {
      throw Exception(e);
    }
  }

  String getCurrentMonthName(int month) {
    try {
      const months = [
        "Jan",
        "Feb",
        "Mar",
        "April",
        "May",
        "June",
        "July",
        "August",
        "Sep",
        "Oct",
        "Nov",
        "Dec",
      ];
      return months[month - 1];
    } catch (e) {
      return "Invalid month";
    }
  }

  String getCurrentWeekDayName(int day) {
    try {
      const dayNames = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
      return dayNames[day - 1];
    } catch (e) {
      return "N/A";
    }
  }

  void runDashboardData() async {
    try {
      dashboardData = await controller.runDashBoardApi();

      if (dashboardData != null) {
        totalMembers.value = dashboardData!.totalStudents.toString();
        totalTrainers.value = dashboardData!.totalAdmins.toString();
        addedThisMonth.value = dashboardData!.addedThisMonth.toString();
        todayPresent.value = dashboardData!.totalStudentsPresent.toString();
        androidAppLink.value = dashboardData!.qrData!.androidAppLink.toString();
        iosAppLink.value = dashboardData!.qrData!.iosAppLink.toString();
        expiryDate.value = dashboardData!.subscriber!.membershipExpiryDate;

        String currentDate = dashboardData!.date!;
        print("👉 Raw currentDate from server: $currentDate");
        print("👉 Raw expiryDate: ${expiryDate.value}");

        // Detect correct format first
        final format = DateFormat("dd-MM-yyyy HH:mm:ss");
        final format1 = DateFormat("dd MMM, yyyy HH:mm:ss");

        // Parse safely with logs
        DateTime serverUtc = format.parse(currentDate, true).toLocal();
        expiryDate.value = "${expiryDate.value} 00:00:00";
        DateTime expiry = format1.parse(expiryDate.value, true).toLocal();

        print("✅ Parsed server date: $serverUtc");
        print("✅ Parsed expiry date: $expiry");

        // Compare
        isActive.value = !expiry.isBefore(serverUtc);

        expiryDate.value = expiryDate.value.substring(0, 12);
        if (!isActive.value) {
          selectedOption.value = -1;
          Commons.expiryDate = expiryDate.value;
          _rightSideView = SubscriptionExpiredScreen();
        }
        if (selectedOption.value == -1 && isActive.value) {
          selectedOption.value = 0;
        }
        setState(() {});
      }
    } catch (e, s) {
      print("❌ ERROR in runDashboardData: $e");
      print("STACKTRACE:\n$s");
    }
  }

  void showNewNotificationDialog(BuildContext context) async {
    Notify? lastNotification = await controller.getLastNotification();
    if (lastNotification != null) {
      String id = lastNotification.studentId ?? "0";
      if (id != null && id != "0") {
        Student? student = await controller.getStudentById(id);
        if (student != null) {
          showNewNotificationDialogWithStudentInfo(
            context,
            student,
            lastNotification,
          );
        } else {
          showNewNotificationDialogSimple(context);
        }
      } else {
        showNewNotificationDialogSimple(context);
      }
    } else {
      showNewNotificationDialogSimple(context);
    }
  }

  void showNewNotificationDialogWithStudentInfo(
    BuildContext context,
    Student student,
    Notify notify,
  ) {
    print("successs");

    Commons.playBuzzer();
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
                    "New Notification",
                    style: TextStyle(
                      fontSize: 20,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    notify.tite!,
                    style: TextStyle(
                      fontSize: 18.5,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  student.imageUrl != null
                      ? Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 120,
                            width: 120,
                            child: ClipOval(
                              child: Image.network(
                                "${Commons.host}/Test/${student.imageUrl!}",
                                fit: BoxFit.cover,
                                loadingBuilder:
                                    (context, child, loadingProgress) {
                                      if (loadingProgress == null) return child;
                                      return const CircleAvatar(
                                        radius: 16,
                                        backgroundImage: AssetImage(
                                          "lib/assets/images/noProfileimage.jpg",
                                        ),
                                      );
                                    },
                                errorBuilder: (context, error, stackTrace) {
                                  return const CircleAvatar(
                                    radius: 16,
                                    backgroundImage: AssetImage(
                                      "lib/assets/images/noProfileimage.jpg",
                                    ),
                                  );
                                },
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
                    "ID: ${student.localId!}",
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      fontSize: 18.0,
                    ),
                  ),
                  Text(
                    student.name!,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                      fontSize: 17.0,
                    ),
                  ),
                  Text(
                    "${student.fatherName!}",
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14.0,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "${notify.message}",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 17.0,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 110,
                        height: 42,
                        child: MyButton(
                          text: "OK",
                          color: MyColors.themeColor,
                          textColor: MyColors.white,
                          onPressed: () => Get.back(),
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

  void showNewNotificationDialogSimple(BuildContext context) {
    Commons.playBuzzer();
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
                    "New Notification",
                    style: TextStyle(
                      fontSize: 20,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "New Notification has been Received, please check.",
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
                      SizedBox(
                        width: 110,
                        height: 42,
                        child: MyButton(
                          text: "OK",
                          color: MyColors.themeColor,
                          textColor: MyColors.white,
                          onPressed: () => Get.back(),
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

  void showAttendanceQRDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          backgroundColor: Colors.white,
          insetPadding: const EdgeInsets.all(50),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Profile image
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: HeadingTextW700(
                      text: "Attendance QR",
                      centerAlign: false,
                      size: 20,
                      color: MyColors.black,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(AppTheme.radius),
                      border: Border.all(
                        color: const Color(MyColors.borderColor),
                      ),
                    ),
                    child: SizedBox(
                      height: 260,
                      width: 260,
                      child: QrImageView(
                        data:
                            "${Commons.host}/Test/markStudentAttendance.php", // your text, URL, or ID
                        version: QrVersions.auto,
                        backgroundColor: Colors.white,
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
