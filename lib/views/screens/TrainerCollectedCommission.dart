import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/controllers/AllTrainersController.dart';
import 'package:fitness_force_desktop_app/controllers/TrainerCommisionController.dart';
import 'package:fitness_force_desktop_app/models/Admin.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:fitness_force_desktop_app/models/StudentFee.dart';
import 'package:fitness_force_desktop_app/models/Trainer.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW600.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class TrainerCollectedCommission extends StatefulWidget {
  const TrainerCollectedCommission({super.key});

  @override
  State<TrainerCollectedCommission> createState() =>
      _TrainerCollectedCommissionState();
}

class _TrainerCollectedCommissionState
    extends State<TrainerCollectedCommission> {
  final TrainerCommisionController controller = Get.put(
    TrainerCommisionController(),
  );
  final AllTrainersController allTrainersController = Get.put(
    AllTrainersController(),
  );

  String monthDropdownvalue = 'Month';
  String yearDropDownvalue = 'Year';
  String selectedTrainerId = '';
  String selectedTrainerName = 'Select Trainer'; // ✅ for display

  var monthDropDitems = [
    'January',
    'February',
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
  ];

  List<StudentFee> feeList = [];
  List<StudentFee> filteredList = [];
  List<Trainer> trainersList = [];
  String totalFee = "Total Commission : Rs 0";
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getTrainers();
  }

  void getTrainers() async {
    try {
      trainersList = await allTrainersController.fetchTrainers();
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  void getRecords() async {
    if (selectedTrainerId.isEmpty) {
      Get.snackbar(
        "Please select a trainer",
        "",
        colorText: Colors.white,
        backgroundColor: Colors.red,
      );
      return;
    }
    if (monthDropdownvalue == 'Month' || yearDropDownvalue == 'Year') {
      Get.snackbar(
        "Please select month and year",
        "",
        colorText: Colors.white,
        backgroundColor: Colors.red,
      );
      return;
    }

    // ✅ Call correct function
    Commons.showProgressDialog(Get.context!);
    feeList = await controller.getTrainerCollectedCommision(
      context,
      selectedTrainerId,
      monthDropdownvalue,
      yearDropDownvalue,
    );
    filteredList = feeList;
    _getTotalFee();
    if (mounted) setState(() {});
  }

  void _getTotalFee() {
    if (filteredList.isEmpty) {
      totalFee = "Total Commission : Rs 0";
      return;
    }
    int total = 0;
    for (var item in filteredList) {
      total +=
          int.tryParse(item.trainerFee ?? '0') ?? 0; // ✅ trainerFee not amount
    }
    String res = NumberFormat('#,##0').format(total);
    totalFee = "Total Commission : Rs $res";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: isLoading
          ? Padding(
              padding: const EdgeInsets.all(6.0),
              child: Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Center(
                  child: CircularProgressIndicator(
                    color: Color(MyColors.themeColor),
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
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        children: [
                          // ✅ Filters row
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // Trainer dropdown
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const HeadingTextW500(
                                      text: "Select Trainer",
                                      centerAlign: false,
                                      size: 13,
                                      color: MyColors.black,
                                    ),
                                    const SizedBox(height: 5),
                                    GestureDetector(
                                      onTap: () => showTrainerBottomSheet(),
                                      child: Container(
                                        width: 200,
                                        height: 36,
                                        decoration: BoxDecoration(
                                          color: const Color(
                                            MyColors.calenderGrayColor,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                        ),
                                        padding: const EdgeInsets.all(4),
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
                                              text: selectedTrainerName,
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
                                  ],
                                ),

                                const SizedBox(width: 16),

                                // Month dropdown
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const HeadingTextW500(
                                      text: "Select Month",
                                      centerAlign: false,
                                      size: 13,
                                      color: MyColors.black,
                                    ),
                                    const SizedBox(height: 5),
                                    GestureDetector(
                                      onTap: () => showMonthBottomSheet(),
                                      child: Container(
                                        width: 160,
                                        height: 36,
                                        decoration: BoxDecoration(
                                          color: const Color(
                                            MyColors.calenderGrayColor,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                        ),
                                        padding: const EdgeInsets.all(4),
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
                                              text: monthDropdownvalue,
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
                                  ],
                                ),

                                const SizedBox(width: 16),

                                // Year dropdown
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const HeadingTextW500(
                                      text: "Select Year",
                                      centerAlign: false,
                                      size: 13,
                                      color: MyColors.black,
                                    ),
                                    const SizedBox(height: 5),
                                    GestureDetector(
                                      onTap: () => showYearBottomSheet(),
                                      child: Container(
                                        width: 120,
                                        height: 36,
                                        decoration: BoxDecoration(
                                          color: const Color(
                                            MyColors.calenderGrayColor,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                        ),
                                        padding: const EdgeInsets.all(4),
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
                                  ],
                                ),

                                const SizedBox(width: 16),

                                // Show button
                                Column(
                                  children: [
                                    const SizedBox(height: 20),
                                    TextButton(
                                      onPressed: () {
                                        getRecords();
                                      },
                                      style: TextButton.styleFrom(
                                        backgroundColor: const Color(
                                          MyColors.themeColor,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 20,
                                        ),
                                      ),
                                      child: const Text(
                                        "Show",
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          color: Colors.white,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // Header
                          const Padding(
                            padding: EdgeInsets.only(top: 16.0),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: HeadingTextW500(
                                    text: "ID",
                                    centerAlign: true,
                                    size: 14,
                                    color: MyColors.grayColor2,
                                  ),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: HeadingTextW500(
                                    text: "Member",
                                    centerAlign: false,
                                    size: 14,
                                    color: MyColors.grayColor2,
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Center(
                                    child: HeadingTextW500(
                                      text: "Fee Amount",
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
                                      text: "Trainer Commission",
                                      centerAlign: true,
                                      size: 14,
                                      color: MyColors.grayColor2,
                                    ),
                                  ),
                                ), // ✅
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
                              ],
                            ),
                          ),

                          // List
                          Expanded(
                            child: filteredList.isEmpty
                                ? const Center(child: Text("No Records Found!"))
                                : ListView.builder(
                                    itemCount: filteredList.length,
                                    itemBuilder: (context, index) {
                                      return buildRow(
                                        filteredList[index],
                                        index,
                                      );
                                    },
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Footer total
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

  Widget buildRow(StudentFee studentFee, int index) {
    return Container(
      color: index % 2 == 0
          ? const Color(MyColors.appbackgroundColor)
          : const Color(MyColors.white),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: Center(
                child: Text(
                  studentFee.studentId ?? '',
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Row(
                children: [
                  ClipOval(
                    child:
                        studentFee.image != null && studentFee.image!.isNotEmpty
                        ? CircleAvatar(
                            radius: 20,
                            backgroundImage: NetworkImage(
                              "${Commons.host}/Test/${studentFee.image}",
                            ),
                          )
                        : const CircleAvatar(
                            radius: 20,
                            backgroundImage: AssetImage(
                              "lib/assets/images/noProfileimage.jpg",
                            ),
                          ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        studentFee.name ?? '',
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        studentFee.fatherName ?? '',
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13,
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
              child: Center(
                child: Text(
                  "Rs ${studentFee.amount ?? ''}",
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Center(
                child: Text(
                  "Rs ${studentFee.trainerFee ?? ''}",
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    color: Colors.green,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Center(
                child: Text(
                  studentFee.recievedBy ?? '', // ✅ trainer commission
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ✅ Trainer bottom sheet
  void showTrainerBottomSheet() {
    showModalBottomSheet(
      enableDrag: true,
      scrollControlDisabledMaxHeightRatio: 0.7,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      backgroundColor: Colors.white,
      builder: (context) => SizedBox(
        width: 500,
        child: Column(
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
                    child: Container(width: 40, height: 4, color: Colors.white),
                  ),
                  const Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: EdgeInsets.only(left: 14, top: 20, bottom: 20),
                      child: HeadingTextW600(
                        text: "Select Trainer",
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
                itemCount: trainersList.length,
                itemBuilder: (context, index) {
                  final trainer = trainersList[index];
                  return ListTile(
                    title: HeadingTextW500(
                      text: trainer.name ?? '',
                      centerAlign: false,
                      size: 18,
                      color: MyColors.black,
                    ),
                    onTap: () {
                      setState(() {
                        selectedTrainerId = trainer.id ?? '';
                        selectedTrainerName = trainer.name ?? '';
                      });
                      Navigator.pop(context);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showMonthBottomSheet() {
    showModalBottomSheet(
      enableDrag: true,
      scrollControlDisabledMaxHeightRatio: 0.7,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      backgroundColor: Colors.white,
      builder: (context) => SizedBox(
        width: 500,
        child: Column(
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
                    padding: const EdgeInsets.all(6),
                    child: Container(width: 40, height: 4, color: Colors.white),
                  ),
                  const Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: EdgeInsets.only(left: 14, top: 20, bottom: 20),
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
                itemCount: monthDropDitems.length,
                itemBuilder: (context, index) => ListTile(
                  title: HeadingTextW500(
                    text: monthDropDitems[index],
                    centerAlign: false,
                    size: 18,
                    color: MyColors.black,
                  ),
                  onTap: () {
                    setState(() => monthDropdownvalue = monthDropDitems[index]);
                    Navigator.pop(context);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showYearBottomSheet() {
    showModalBottomSheet(
      enableDrag: true,
      scrollControlDisabledMaxHeightRatio: 0.7,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      backgroundColor: Colors.white,
      builder: (context) => SizedBox(
        width: 500,
        child: Column(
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
                    padding: const EdgeInsets.all(6),
                    child: Container(width: 40, height: 4, color: Colors.white),
                  ),
                  const Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: EdgeInsets.only(left: 14, top: 20, bottom: 20),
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
                itemCount: yearDropDitems.length,
                itemBuilder: (context, index) => ListTile(
                  title: HeadingTextW500(
                    text: yearDropDitems[index],
                    centerAlign: false,
                    size: 18,
                    color: MyColors.black,
                  ),
                  onTap: () {
                    setState(() => yearDropDownvalue = yearDropDitems[index]);
                    Navigator.pop(context);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
