import 'package:fitness_force_desktop_app/controllers/InventoryController.dart';
import 'package:fitness_force_desktop_app/controllers/ProductSaleController.dart';
import 'package:fitness_force_desktop_app/models/Inventory.dart';
import 'package:fitness_force_desktop_app/models/SaleRecord.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW600.dart';
import 'package:fitness_force_desktop_app/views/widgets/TextFormField1.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/controllers/ExpensesController.dart';
import 'package:fitness_force_desktop_app/controllers/ShowPendingFeeController.dart';
import 'package:fitness_force_desktop_app/models/Expence.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:fitness_force_desktop_app/models/StudentByFeeRecord.dart';
import 'package:fitness_force_desktop_app/models/StudentFee.dart';
import 'package:fitness_force_desktop_app/views/screens/AllStudents.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:intl/intl.dart';

import 'package:photo_viewer/photo_viewer.dart';

class ViewInventory extends StatefulWidget {
  const ViewInventory({super.key});

  @override
  State<ViewInventory> createState() => _ViewInventoryState();
}

class _ViewInventoryState extends State<ViewInventory> {
  InventoryController controller = Get.put(InventoryController());
  List<Inventory> records = [];
  RxBool isLoading = false.obs;
  int total = 0;

  @override
  void initState() {
    super.initState();
    getRecords();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: Column(
        children: [
          Expanded(
            flex: 9,
            child: Padding(
              padding: const EdgeInsets.all(6.0),
              child: Card(
                elevation: 0,
                color: Colors.white,
                child: Column(
                  children: [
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
                            flex: 3,
                            child: Center(
                              child: HeadingTextW500(
                                text: "Product Name",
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
                                text: "Purchase Price",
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
                                text: "Selling Price",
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
                                text: "Items Left",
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
                                text: "Added Date",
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
                    Obx(() {
                      return isLoading.value
                          ? const Expanded(
                              child: Center(
                                child: CircularProgressIndicator(
                                  color: Color(MyColors.themeColor),
                                ),
                              ),
                            )
                          : Expanded(
                              child: records.isEmpty
                                  ? const Center(
                                      child: Text("No Records Found!"),
                                    )
                                  : Padding(
                                      padding: const EdgeInsets.only(top: 12.0),
                                      child: buildPosts(records),
                                    ),
                            );
                    }),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildPosts(List<Inventory> results) {
    // ListView Builder to show data in a list
    return ListView.builder(
      itemCount: results.length,
      // key: ValueKey(filteredStudents.length),
      itemBuilder: (context, index) {
        final item = results[index];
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
                  flex: 3,
                  child: Center(
                    child: Text(
                      maxLines: 3,
                      item.name!,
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
                      item.purchasePrice!,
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
                  flex: 2,
                  child: Center(
                    child: Text(
                      item.sellingPrice!,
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
                  flex: 1,
                  child: Center(
                    child: item.quantity == "0"
                        ? const Text(
                            "Out of Stock",
                            style: TextStyle(
                              color: Colors.red,
                              fontFamily: 'Poppins',
                              fontSize: 13.0,
                              fontWeight: FontWeight.w500,
                            ),
                          )
                        : Text(
                            item.quantity!,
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
                  flex: 2,
                  child: Center(
                    child: Text(
                      item.addedDate!,
                      style: const TextStyle(
                        color: Colors.black,
                        fontFamily: 'Poppins',
                        fontSize: 15.0,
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
                      } else {
                        showUpdateInventoryDialog(context, item);
                      }
                    },
                    itemBuilder: (BuildContext context) =>
                        <PopupMenuEntry<String>>[
                          const PopupMenuItem<String>(
                            value: 'update',
                            child: Row(
                              children: [
                                Icon(
                                  Icons.update,
                                  color: Color(MyColors.themeColor),
                                ),
                                SizedBox(width: 8),
                                Text("Update"),
                              ],
                            ),
                          ),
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

  void showUpdateInventoryDialog(BuildContext context, Inventory item) async {
    var res = await Get.dialog(
      Dialog(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(8),
        ),
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.all(32),
        child: UpdateInventory(item: item),
      ),
    );
    if (res == "update") {
      getRecords();
    }
  }

  Future<void> showDeleteDialog(BuildContext context, Inventory item) async {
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
                    "Delete Inventory Record?",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Are you sure you want to delete this Inventory ${item.name}?",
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
                            int index = records.indexWhere(
                              (Inventory) => Inventory.id == item.id,
                            );
                            Commons.showProgressDialog(context);
                            var res = await controller.deleteInventory(
                              context,
                              item.id!,
                            );
                            if (res == "done") {
                              records.removeAt(index);
                              setState(() {});
                            } else {}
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

  void getRecords() async {
    try {
      isLoading.value = true;
      records = await controller.fetchInventoryRecords();
      isLoading.value = false;
      setState(() {});
    } catch (e) {
      throw Exception(e);
    }
  }
}

class UpdateInventory extends StatefulWidget {
  final Inventory item;
  const UpdateInventory({super.key, required this.item});

  @override
  State<UpdateInventory> createState() => _UpdateInventoryState();
}

class _UpdateInventoryState extends State<UpdateInventory> {
  InventoryController controller = Get.put(InventoryController());
  bool isLoading = false;
  late Inventory item;
  @override
  void initState() {
    super.initState();
    item = widget.item;
    controller.nameFieldController.value.text = item.name!;
    controller.purchaseAmountFieldController.value.text = item.purchasePrice!;
    controller.sellingAmountFieldController.value.text = item.sellingPrice!;
    controller.quantityFieldController.value.text = item.quantity!;
    controller.dateFieldController.value.text = item.addedDate!;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(12),
      ),
      child: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(),
                    const HeadingTextW600(
                      text: "Update Inventory Item",
                      centerAlign: true,
                      size: 25,
                      color: MyColors.black,
                    ),
                    InkWell(
                      onTap: () {
                        Get.back(result: "update");
                      },
                      child: const Padding(
                        padding: EdgeInsets.all(3.0),
                        child: Icon(Icons.close),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: 500,
                  child: Textformfield1(
                    labelText: "Product Name",
                    readOnly: false,
                    fieldController: controller.nameFieldController(),
                  ),
                ),
                const SizedBox(height: 17.0),
                SizedBox(
                  width: 500,
                  child: Textformfield1(
                    labelText: "Product Purchase Price",
                    readOnly: false,
                    fieldController: controller.purchaseAmountFieldController(),
                  ),
                ),
                const SizedBox(height: 17.0),
                SizedBox(
                  width: 500,
                  child: Textformfield1(
                    labelText: "Product Selling Price",
                    readOnly: false,
                    fieldController: controller.sellingAmountFieldController(),
                  ),
                ),
                const SizedBox(height: 17.0),
                SizedBox(
                  width: 500,
                  child: Textformfield1(
                    labelText: "Product Quantity",
                    readOnly: false,
                    fieldController: controller.quantityFieldController(),
                  ),
                ),
                const SizedBox(height: 17.0),
                SizedBox(
                  width: 500,
                  child: Textformfield1(
                    labelText: "Date",
                    readOnly: true,
                    fieldController: controller.dateFieldController(),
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
                        try {
                          if (controller
                                  .nameFieldController
                                  .value
                                  .text
                                  .isNotEmpty &&
                              controller
                                  .purchaseAmountFieldController
                                  .value
                                  .text
                                  .isNotEmpty &&
                              controller
                                  .sellingAmountFieldController
                                  .value
                                  .text
                                  .isNotEmpty &&
                              controller
                                  .quantityFieldController
                                  .value
                                  .text
                                  .isNotEmpty) {
                            if (!controller
                                .purchaseAmountFieldController
                                .value
                                .text
                                .isNumericOnly) {
                              Commons.showCommonDialog(
                                context,
                                "Purchase price can be Number Only",
                                "Please input correct data in numbers only",
                              );
                              return;
                            }
                            if (!controller
                                .sellingAmountFieldController
                                .value
                                .text
                                .isNumericOnly) {
                              Commons.showCommonDialog(
                                context,
                                "Selling price can be Number Only",
                                "Please input correct data in numbers only",
                              );
                              return;
                            }

                            if (!controller
                                .quantityFieldController
                                .value
                                .text
                                .isNumericOnly) {
                              Commons.showCommonDialog(
                                context,
                                "Quantity can be Number Only",
                                "Please input correct data in numbers only",
                              );
                              return;
                            }
                            if (int.parse(
                                  controller
                                      .purchaseAmountFieldController
                                      .value
                                      .text,
                                ) <
                                int.parse(
                                  controller
                                      .sellingAmountFieldController
                                      .value
                                      .text,
                                )) {
                              Commons.showProgressDialog(context);
                              String res = await controller.updateInventoryItem(
                                context,
                                item.id!,
                                controller.nameFieldController.value.text,
                                controller
                                    .purchaseAmountFieldController
                                    .value
                                    .text,
                                controller
                                    .sellingAmountFieldController
                                    .value
                                    .text,
                                controller.quantityFieldController.value.text,
                                controller.dateFieldController.value.text,
                              );
                            } else {
                              Commons.showCommonDialog(
                                context,
                                "Purchase price is high",
                                "Purchase price must be lower than selling price",
                              );
                            }

                            // if (res) {}
                          } else {
                            Commons.showCommonDialog(
                              context,
                              "Fill All Fields",
                              "Field cannot be empty, please fill all fields",
                            );
                          }
                        } catch (e) {
                          e.toString();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(
                          MyColors.themeColor,
                        ), // White background
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            10,
                          ), // Border radius 9
                        ),
                        side: BorderSide(
                          color: Colors.grey.shade300,
                        ), // Optional border
                        padding: const EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 20,
                        ),
                      ),
                      child: const Text(
                        "Update Inventory",
                        style: TextStyle(
                          fontSize: 16,
                          fontFamily: 'Poppins',
                          color: Color(MyColors.white),
                        ),
                      ),
                    ),
                  ),
                ),
                // isLoading
                //     ? const Center(
                //         child: Padding(
                //           padding: EdgeInsets.all(8.0),
                //           child: CircularProgressIndicator(
                //             color: Color(MyColors.themeBlueColor),
                //           ),
                //         ),
                //       )
                //     : const SizedBox(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
