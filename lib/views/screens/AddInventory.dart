import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/controllers/InventoryController.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/views/widgets/TextFormField1.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AddInventory extends StatefulWidget {
  const AddInventory({super.key});

  @override
  State<AddInventory> createState() => _AddInventoryState();
}

class _AddInventoryState extends State<AddInventory> {
  InventoryController controller = Get.put(InventoryController());
  bool isLoading = false;
  String monthDropdownvalue = 'Month';
  String yearDropDownvalue = 'Year';

  @override
  void initState() {
    super.initState();
    getValues();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: Padding(
        padding: const EdgeInsets.all(6.0),
        child: SizedBox.expand(
          // ⭐ FIX: Replace Expanded with this
          child: Card(
            elevation: 0,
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
                        fieldController: controller
                            .purchaseAmountFieldController(),
                      ),
                    ),

                    const SizedBox(height: 17.0),
                    SizedBox(
                      width: 500,
                      child: Textformfield1(
                        labelText: "Product Selling Price",
                        readOnly: false,
                        fieldController: controller
                            .sellingAmountFieldController(),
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
                                  await controller.addInventoryItem(
                                    context,
                                    controller.nameFieldController.value.text,
                                    controller
                                        .purchaseAmountFieldController
                                        .value
                                        .text,
                                    controller
                                        .sellingAmountFieldController
                                        .value
                                        .text,
                                    controller
                                        .quantityFieldController
                                        .value
                                        .text,
                                    controller.dateFieldController.value.text,
                                  );
                                } else {
                                  Commons.showCommonDialog(
                                    context,
                                    "Purchase price is high",
                                    "Purchase price must be lower than selling price",
                                  );
                                }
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
                            backgroundColor: const Color(MyColors.themeColor),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                            side: BorderSide(color: Colors.grey.shade300),
                            padding: const EdgeInsets.symmetric(
                              vertical: 8,
                              horizontal: 20,
                            ),
                          ),
                          child: const Text(
                            "Add Inventory",
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 16,
                              color: Color(MyColors.white),
                            ),
                          ),
                        ),
                      ),
                    ),

                    isLoading
                        ? const Center(
                            child: Padding(
                              padding: EdgeInsets.all(8.0),
                              child: CircularProgressIndicator(
                                color: Color(MyColors.themeBlueColor),
                              ),
                            ),
                          )
                        : const SizedBox(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void getValues() {
    // controller.
    controller.dateFieldController.value.text = Commons.getCurrentDate();
    DateTime now = DateTime.now();
    monthDropdownvalue = DateFormat('MMMM').format(now);
    yearDropDownvalue = DateFormat('yyyy').format(now);
  }
}
