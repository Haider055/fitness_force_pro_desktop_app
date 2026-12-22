import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/controllers/ExtarServicesController.dart';
import 'package:fitness_force_desktop_app/models/ExtraService.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW600.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/views/widgets/TextFormField1.dart';
import 'package:get/get.dart';

class AddExtraService extends StatefulWidget {
  const AddExtraService({super.key});

  @override
  State<AddExtraService> createState() => _AddExtraServiceState();
}

class _AddExtraServiceState extends State<AddExtraService> {
  ExtraServicesController controller = Get.put(ExtraServicesController());
  bool isLoading = false;
  List<ExtraService> records = [];

  @override
  void initState() {
    super.initState();
    getRecords();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: Padding(
        padding: const EdgeInsets.all(6.0),
        child: SizedBox.expand(
          child: Card(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(10),
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    SizedBox(
                      width: 500,
                      child: Textformfield1(
                        labelText: "Service Name",
                        readOnly: false,
                        fieldController: controller.nameFieldController(),
                      ),
                    ),
                    SizedBox(height: 10),

                    SizedBox(
                      width: 500,
                      child: Textformfield1(
                        labelText: "Monthly Fee",
                        readOnly: false,
                        fieldController: controller.monthlyFeeFieldController(),
                      ),
                    ),
                    const SizedBox(height: 32.0),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 28.0),
                      child: SizedBox(
                        width: 200.0,
                        height: 40.0,
                        child: ElevatedButton(
                          onPressed: () async {
                            if (controller
                                    .nameFieldController
                                    .value
                                    .text
                                    .isNotEmpty &&
                                controller
                                    .monthlyFeeFieldController
                                    .value
                                    .text
                                    .isNotEmpty) {
                              if (!controller
                                  .monthlyFeeFieldController
                                  .value
                                  .text
                                  .isNumericOnly) {
                                Commons.showCommonDialog(
                                  context,
                                  "Invalid Fee",
                                  "Monthly fee must be numbers only",
                                );
                                return;
                              }

                              Commons.showProgressDialog(context);
                              String res = await controller.addExtraService(
                                context,
                                controller.nameFieldController.value.text,
                                controller
                                    .monthlyFeeFieldController
                                    .value
                                    .text, // ✅ added
                              );
                              if (res == "success") {
                                getRecords();
                              }
                            } else {
                              Commons.showCommonDialog(
                                context,
                                "Fill All Fields",
                                "Service name and monthly fee cannot be empty",
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(MyColors.themeColor),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            side: BorderSide(color: Colors.grey.shade300),
                            padding: const EdgeInsets.symmetric(
                              vertical: 8,
                              horizontal: 20,
                            ),
                          ),
                          child: const Text(
                            "Add Service",
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 16,
                              color: Color(MyColors.white),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 12.0, bottom: 6),
                        child: HeadingTextW600(
                          text: "Extra Services",
                          centerAlign: false,
                          size: 20,
                          color: MyColors.black,
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(top: 16.0),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: Center(
                              child: HeadingTextW500(
                                text: "No.",
                                centerAlign: false,
                                size: 14,
                                color: MyColors.grayColor2,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 5,
                            child: Center(
                              child: HeadingTextW500(
                                text: "Service Name",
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
                                text: "Monthly Fee",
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
                    isLoading
                        ? const Expanded(
                            child: Center(
                              child: CircularProgressIndicator(
                                color: Color(MyColors.themeColor),
                              ),
                            ),
                          )
                        : Expanded(
                            child: records.isEmpty
                                ? const Center(child: Text("No Records Found!"))
                                : Padding(
                                    padding: const EdgeInsets.only(top: 12.0),
                                    child: buildList(records),
                                  ),
                          ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ✅ Fixed: ExtraService instead of Map<String, dynamic>
  Widget buildList(List<ExtraService> results) {
    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final ExtraService item = results[index];
        return Container(
          color: index % 2 == 0
              ? const Color(MyColors.appbackgroundColor)
              : const Color(MyColors.white),
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Center(
                    child: Text(
                      "${index + 1}",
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
                  flex: 5,
                  child: Center(
                    child: Text(
                      item.name ?? '', // ✅ Fixed
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        color: Colors.black,
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Text(
                      "Rs ${item.monthlyFee ?? ''}",
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        color: Colors.black,
                        fontSize: 16.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: PopupMenuButton<String>(
                    icon: const Icon(Icons.more_vert, color: Colors.black),
                    onSelected: (value) async {
                      if (value == 'delete') {
                        showDeleteDialog(context, item);
                      }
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
          ),
        );
      },
    );
  }

  // ✅ Fixed: ExtraService instead of Map<String, dynamic>
  Future<void> showDeleteDialog(BuildContext context, ExtraService item) async {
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
                    "Delete Extra Service?",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Are you sure you want to delete '${item.name}'?", // ✅ Fixed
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
                      SizedBox(
                        width: 110,
                        height: 40,
                        child: ElevatedButton(
                          onPressed: () async {
                            Get.back();
                            int index = records.indexWhere(
                              (r) => r.id == item.id, // ✅ Fixed
                            );
                            Commons.showProgressDialog(context);
                            var res = await controller.deleteExtraService(
                              context,
                              item.id ?? '', // ✅ Fixed
                            );
                            if (res == "done") {
                              records.removeAt(index);
                              setState(() {});
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(MyColors.themeColor),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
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

  void getRecords() async {
    try {
      records.clear();
      isLoading = true;
      records = await controller.fetchExtraServices();
      isLoading = false;
      setState(() {});
    } catch (e) {
      print(e.toString());
      isLoading = false;
      setState(() {});
    }
  }
}
