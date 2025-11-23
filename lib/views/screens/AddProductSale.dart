import 'dart:io';
import 'dart:ui';
import 'package:file_picker/file_picker.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/controllers/AddnewProductController.dart';
import 'package:fitness_force_desktop_app/controllers/ExpensesController.dart';
import 'package:fitness_force_desktop_app/controllers/ProductSaleController.dart';
import 'package:fitness_force_desktop_app/views/screens/AdminLoginScreen.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW600.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/views/screens/MainScreen.dart';
import 'package:fitness_force_desktop_app/views/widgets/MyButton.dart';
import 'package:fitness_force_desktop_app/views/widgets/TextFormField1.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/controllers/AddnewStudentController.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';

class AddProductSale extends StatefulWidget {
  const AddProductSale({super.key});

  @override
  State<AddProductSale> createState() => _AddProductSaleState();
}

class _AddProductSaleState extends State<AddProductSale> {
  ProductSaleController controller = Get.put(ProductSaleController());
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
        child: Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(10),
          ),
          child: Expanded(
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
                        labelText: "Product Sale Price",
                        readOnly: false,
                        fieldController: controller
                            .productAmountFieldController(),
                      ),
                    ),
                    const SizedBox(height: 17.0),
                    SizedBox(
                      width: 500,
                      child: Textformfield1(
                        labelText: "Product Profit",
                        readOnly: false,
                        fieldController: controller.profitFieldController(),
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
                    const SizedBox(height: 17.0),
                    SizedBox(
                      width: 500,
                      child: Textformfield1(
                        labelText: "Admin",
                        readOnly: true,
                        fieldController: controller.adminFieldController(),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [],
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
                                      .productAmountFieldController
                                      .value
                                      .text
                                      .isNotEmpty) {
                                String res = await controller.addProductSale(
                                  context,
                                  controller.nameFieldController.value.text,
                                  controller
                                      .productAmountFieldController
                                      .value
                                      .text,
                                  controller.profitFieldController.value.text,
                                  monthDropdownvalue,
                                  yearDropDownvalue,
                                  controller.dateFieldController.value.text,
                                  controller.adminFieldController.value.text,
                                );
                                // if (res) {}
                              } else {
                                Get.snackbar(
                                  "Error",
                                  "Field cannot be empty, please fill all fields",
                                  backgroundColor: const Color(
                                    MyColors.themeColor,
                                  ),
                                  colorText: const Color(MyColors.white),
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
                            "Add Product Sale",
                            style: TextStyle(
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
    controller.adminFieldController.value.text = Commons.admin.name!;
    controller.dateFieldController.value.text = Commons.getCurrentDate();
    DateTime now = DateTime.now();
    monthDropdownvalue = DateFormat('MMMM').format(now);
    yearDropDownvalue = DateFormat('yyyy').format(now);
  }
}
