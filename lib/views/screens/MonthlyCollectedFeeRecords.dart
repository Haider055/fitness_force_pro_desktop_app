import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:fitness_force_desktop_app/controllers/MonthlyCollectedFeeController.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW600.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/Texts/Heading2.dart';
import 'package:fitness_force_desktop_app/controllers/AllAdminsController.dart';
import 'package:fitness_force_desktop_app/controllers/DailyCollectedFeeController.dart';
import 'package:fitness_force_desktop_app/controllers/MarkAttendanceController.dart';
import 'package:fitness_force_desktop_app/controllers/ResetFeeController.dart';
import 'package:fitness_force_desktop_app/models/Admin.dart';
import 'package:fitness_force_desktop_app/models/StudentFee.dart';
import 'package:fitness_force_desktop_app/views/screens/MainScreen.dart';
import 'package:fitness_force_desktop_app/views/widgets/TextFormField1.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:photo_viewer/photo_viewer.dart';

class MonthlyCollectedFeeRecords extends StatefulWidget {
  const MonthlyCollectedFeeRecords({super.key});

  @override
  State<MonthlyCollectedFeeRecords> createState() =>
      _MonthlyCollectedFeeRecordsState();
}

class _MonthlyCollectedFeeRecordsState
    extends State<MonthlyCollectedFeeRecords> {
  final MonthlyCollectedFeeController controller = Get.put(
    MonthlyCollectedFeeController(),
  );
  String monthDropdownvalue = 'Month';
  var monthDropDitems = [
    'January',
    'Febuary',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  String yearDropDownvalue = 'Year';
  var yearDropDitems = [
    '2025',
    '2026',
    '2027',
    '2028',
    '2029',
    '2030',
    '2031',
    '2032',
    '2033',
    '2034',
    '2035',
    '2036',
    '2037',
    '2038',
    '2039',
    '2040',
    '2041',
    '2042',
    '2043',
    '2044',
    '2045',
    '2046',
    '2047',
    '2048',
    '2049',
    '2050',
  ];

  List<StudentFee> feeList = [];
  RxString adminValue = 'All'.obs;
  var packageDropDitems = ['All'];
  List<Admin> adminsList = [];
  String totalFee = "";
  bool isLoading = true;
  AllAdminsController allAdminsController = Get.put(AllAdminsController());

  final List<DateTime?> _singleDatePickerValueWithDefaultValue = [
    DateTime.now().add(const Duration(days: 1)),
  ];
  final List<DateTime?> _dialogCalendarPickerValue = [
    DateTime(2021, 8, 10),
    DateTime(2021, 8, 13),
  ];

  List<StudentFee> filteredStudents = [];
  void filterStudents(String query) {
    if (query.isEmpty) {
      filteredStudents = List.from(feeList);
    } else {
      if (query == "All") {
        filteredStudents = feeList;
      } else {
        filteredStudents = feeList
            .where(
              (StudentFee) => StudentFee.recievedBy!.toLowerCase().contains(
                query.toLowerCase(),
              ),
            )
            .toList();
      }
    }
    _getTotalFee();
    if (mounted) {
      setState(() {});
    }
  }

  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.offset > 1000) {
        // ignore: avoid_print
        print('scrolling distance: ${_scrollController.offset}');
      }
    });
    getAdmins();
  }

  Future<void> _getTotalFee() async {
    if (filteredStudents.isEmpty) {
      totalFee = "Total Income : Rs 0";
    }
    int total = 0;
    for (int i = 0; i < filteredStudents.length; i++) {
      total += int.parse(filteredStudents.elementAt(i).amount!);
    }
    String res = NumberFormat(
      '#,##0',
    ).format(int.tryParse(total.toString() ?? '0') ?? "0");
    totalFee = "Total Income : Rs $res";
  }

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
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading
          // FIX: Removed Expanded here. Use just Padding + Card
          ? Padding(
              padding: const EdgeInsets.all(6.0),
              child: Card(
                elevation: 0,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Center(
                  child: CircularProgressIndicator(
                    color: Color(MyColors.themeBlueColor),
                  ),
                ),
              ),
            )
          : Column(
              children: [
                Expanded(
                  flex: 9,
                  child: Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: Card(
                      elevation: 0,
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Row(
                                      children: [
                                        Column(
                                          children: [
                                            const HeadingTextW500(
                                              text: "Select Month",
                                              centerAlign: false,
                                              size: 13,
                                              color: MyColors.black,
                                            ),
                                            const SizedBox(height: 5),
                                            GestureDetector(
                                              onTap: () {
                                                showMonthBottomSheet();
                                              },
                                              child: Container(
                                                width: 200,
                                                decoration: BoxDecoration(
                                                  color: const Color(
                                                    MyColors.calenderGrayColor,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(6),
                                                ),
                                                height: 36,
                                                child: Padding(
                                                  padding: const EdgeInsets.all(
                                                    4.0,
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceEvenly,
                                                    children: [
                                                      SvgPicture.asset(
                                                        "lib/assets/icons/overview_icon.svg",
                                                        width: 22,
                                                        height: 22,
                                                      ),
                                                      HeadingTextW500(
                                                        text:
                                                            monthDropdownvalue,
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
                                            ),
                                          ],
                                        ),
                                        const SizedBox(width: 16),
                                        Column(
                                          children: [
                                            const HeadingTextW500(
                                              text: "Select Year",
                                              centerAlign: false,
                                              size: 13,
                                              color: MyColors.black,
                                            ),
                                            const SizedBox(height: 5),
                                            GestureDetector(
                                              onTap: () {
                                                showYearBottomSheet();
                                              },
                                              child: Container(
                                                width: 140,
                                                decoration: BoxDecoration(
                                                  color: const Color(
                                                    MyColors.calenderGrayColor,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(6),
                                                ),
                                                height: 36,
                                                child: Padding(
                                                  padding: const EdgeInsets.all(
                                                    4.0,
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceEvenly,
                                                    children: [
                                                      SvgPicture.asset(
                                                        "lib/assets/icons/overview_icon.svg",
                                                        width: 22,
                                                        height: 22,
                                                      ),
                                                      HeadingTextW500(
                                                        text: yearDropDownvalue,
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
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    const SizedBox(width: 16),
                                    Column(
                                      children: [
                                        const HeadingTextW500(
                                          text: "Filter By Admin",
                                          centerAlign: false,
                                          size: 13,
                                          color: MyColors.black,
                                        ),
                                        const SizedBox(height: 5),
                                        Obx(() {
                                          return GestureDetector(
                                            onTap: () {
                                              showAdminBottomSheet();
                                            },
                                            child: Container(
                                              width: 220,
                                              decoration: BoxDecoration(
                                                color: const Color(
                                                  MyColors.calenderGrayColor,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              height: 36,
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                  4.0,
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceEvenly,
                                                  children: [
                                                    SvgPicture.asset(
                                                      "lib/assets/icons/overview_icon.svg",
                                                      width: 22,
                                                      height: 22,
                                                    ),
                                                    Center(
                                                      child: HeadingTextW500(
                                                        text: adminValue.value,
                                                        centerAlign: false,
                                                        size: 14,
                                                        color: MyColors.white,
                                                      ),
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
                                      ],
                                    ),
                                    const SizedBox(width: 22),
                                    Column(
                                      children: [
                                        const SizedBox(height: 20),
                                        TextButton(
                                          onPressed: () {
                                            if (yearDropDownvalue != "Year" &&
                                                monthDropdownvalue != "Month") {
                                              getRecords();
                                            } else {
                                              Get.snackbar(
                                                "Please select month and year",
                                                "",
                                                colorText: Colors.white,
                                                backgroundColor: Colors.red,
                                              );
                                            }
                                          },
                                          style: TextButton.styleFrom(
                                            backgroundColor: const Color(
                                              MyColors.themeColor,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(6),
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
                                  ],
                                ),
                              ),
                            ],
                          ),

                          /// HEADER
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
                                      text: "Received By",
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
                                      text: "Amount Received",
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
                                      text: "Month",
                                      centerAlign: true,
                                      size: 14,
                                      color: MyColors.grayColor2,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          /// LIST
                          Expanded(
                            child: filteredStudents.isEmpty
                                ? const Center(child: Text("No Records Found!"))
                                : Padding(
                                    padding: const EdgeInsets.only(top: 12.0),
                                    child: ListView.builder(
                                      shrinkWrap: true,
                                      itemCount: filteredStudents.length,
                                      key: ValueKey(filteredStudents.length),
                                      itemBuilder: (context, index) {
                                        final student = filteredStudents[index];
                                        return buildPostsStudentFee(
                                          student,
                                          index,
                                        );
                                      },
                                    ),
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                /// FOOTER TOTAL BAR
                Expanded(
                  flex: 1,
                  child: Center(
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width / 2,
                      height: 55,
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                          side: BorderSide(
                            color: const Color(
                              MyColors.themeColor,
                            ).withOpacity(0.7),
                          ),
                        ),
                        color: Colors.white,
                        elevation: 0,
                        child: Center(
                          child: HeadingTextW500(
                            text: totalFee,
                            centerAlign: false,
                            size: 17.5,
                            color: MyColors.themeColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget buildPostsStudentFee(StudentFee studentFee, int index) {
    // ListView Builder to show data in a list
    // _getTotalFee();
    return Container(
      color: index % 2 == 0
          ? const Color(MyColors.appbackgroundColor)
          : const Color(MyColors.white),
      width: double.maxFinite,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: Center(
                child: Text(
                  studentFee.studentId!,
                  style: const TextStyle(
                    color: Colors.black,
                    fontFamily: 'Poppins',
                    fontSize: 16.0,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Center(
                child: Row(
                  children: [
                    studentFee.image != null
                        ? SizedBox(
                            height: 42,
                            width: 42,
                            child: ClipOval(
                              child: CircleAvatar(
                                radius: 16,
                                backgroundImage: NetworkImage(
                                  "${studentFee.host}/Test/${studentFee.image!}",
                                ),
                              ),
                            ),
                          )
                        : const CircleAvatar(
                            radius: 16,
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
                          studentFee.name!,
                          style: const TextStyle(
                            color: Colors.black,
                            fontFamily: 'Poppins',
                            fontSize: 15.0,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          studentFee.fatherName!,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            color: Color(MyColors.grayColor2),
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Center(
                child: Text(
                  studentFee.recievedBy!,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 14.0,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Center(
                child: Text(
                  studentFee.amount!,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 14.0,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      studentFee.month!,
                      style: const TextStyle(
                        color: Colors.black,
                        fontFamily: 'Poppins',
                        fontSize: 14.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 6.0),
                    Text(
                      studentFee.year!,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<List<StudentFee>> getStudentFeeFutureList(
    List<StudentFee> list,
  ) async {
    Iterable l = list;
    return list;
  }

  void getRecords() async {
    feeList = await controller.getMonthlyCollectedFee(
      monthDropdownvalue,
      yearDropDownvalue,
    );
    adminValue.value = "All";
    filteredStudents = feeList;
    _getTotalFee();
    if (mounted) {
      setState(() {});
    }
  }

  void getAdmins() async {
    try {
      adminsList = await allAdminsController.fetchAdmins();
      for (var i = 0; i < adminsList.length; i++) {
        packageDropDitems.add(adminsList.elementAt(i).name!);
      }
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  void showAdminBottomSheet() {
    showModalBottomSheet(
      enableDrag: true,
      scrollControlDisabledMaxHeightRatio: 0.7,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ), // Rounded top
      ),
      backgroundColor: Colors.white,
      builder: (BuildContext context) {
        return SizedBox(
          width: 500,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: Color(MyColors.themeColor),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Container(
                        width: 40,
                        height: 4,
                        color: const Color(MyColors.white),
                      ),
                    ),
                    const Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: 14.0,
                          top: 20,
                          bottom: 20,
                        ),
                        child: HeadingTextW600(
                          text: "Select Admin",
                          centerAlign: false,
                          size: 21,
                          color: MyColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: packageDropDitems.length,
                  itemBuilder: (context, index) {
                    final admin = packageDropDitems[index];
                    return Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: ListTile(
                        title: HeadingTextW500(
                          text: admin!,
                          centerAlign: false,
                          size: 18,
                          color: MyColors.black,
                        ),
                        onTap: () {
                          setState(() {
                            adminValue.value = admin;
                            filterStudents(adminValue.value);
                          });
                          Navigator.pop(context); // Close bottom sheet
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void showMonthBottomSheet() {
    showModalBottomSheet(
      enableDrag: true,
      scrollControlDisabledMaxHeightRatio: 0.7,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ), // Rounded top
      ),
      backgroundColor: Colors.white,
      builder: (BuildContext context) {
        return SizedBox(
          width: 500,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: Color(MyColors.themeColor),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Container(
                        width: 40,
                        height: 4,
                        color: const Color(MyColors.white),
                      ),
                    ),
                    const Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: 14.0,
                          top: 20,
                          bottom: 20,
                        ),
                        child: HeadingTextW600(
                          text: "Select Month",
                          centerAlign: false,
                          size: 21,
                          color: MyColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: monthDropDitems.length,
                  itemBuilder: (context, index) {
                    final month = monthDropDitems[index];
                    return Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: ListTile(
                        title: HeadingTextW500(
                          text: month,
                          centerAlign: false,
                          size: 18,
                          color: MyColors.black,
                        ),
                        onTap: () {
                          setState(() {
                            monthDropdownvalue = month;
                          });
                          Navigator.pop(context); // Close bottom sheet
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void showYearBottomSheet() {
    showModalBottomSheet(
      enableDrag: true,
      scrollControlDisabledMaxHeightRatio: 0.7,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ), // Rounded top
      ),
      backgroundColor: Colors.white,
      builder: (BuildContext context) {
        return SizedBox(
          width: 500,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: Color(MyColors.themeColor),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Container(
                        width: 40,
                        height: 4,
                        color: const Color(MyColors.white),
                      ),
                    ),
                    const Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: 14.0,
                          top: 20,
                          bottom: 20,
                        ),
                        child: HeadingTextW600(
                          text: "Select Year",
                          centerAlign: false,
                          size: 21,
                          color: MyColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: yearDropDitems.length,
                  itemBuilder: (context, index) {
                    final year = yearDropDitems[index];
                    return Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: ListTile(
                        title: HeadingTextW500(
                          text: year,
                          centerAlign: false,
                          size: 18,
                          color: MyColors.black,
                        ),
                        onTap: () {
                          setState(() {
                            yearDropDownvalue = year;
                          });
                          Navigator.pop(context); // Close bottom sheet
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
