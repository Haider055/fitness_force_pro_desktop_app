import 'dart:io';
import 'dart:ui';
import 'package:file_picker/file_picker.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/controllers/AddnewProductController.dart';
import 'package:fitness_force_desktop_app/views/screens/AdminLoginScreen.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/views/screens/MainScreen.dart';
import 'package:fitness_force_desktop_app/views/widgets/MyButton.dart';
import 'package:fitness_force_desktop_app/views/widgets/TextFormField1.dart';
import 'package:fitness_force_desktop_app/Texts/Heading1.dart';
import 'package:fitness_force_desktop_app/controllers/AddnewStudentController.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  AddNewProductController controller = Get.put(AddNewProductController());
  File? _selectedImage;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
  }

  Future<void> pickImage() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
    );

    if (result != null && result.files.single.path != null) {
      if (mounted) {
        setState(() {
          _selectedImage = File(result.files.single.path!);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.white),
      body: Stack(
        children: <Widget>[
          Column(
            children: [
              Container(
                height: MediaQuery.of(context).size.height / 7,
                color: const Color(MyColors.themeBlueColor),
                child: Row(
                  children: <Widget>[
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Color(MyColors.white),
                      ),
                      onPressed: () {
                        Get.back();
                      },
                    ),
                    const SizedBox(width: 18.0),
                    const Heading1(labelText: "Add Product"),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Form(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: <Widget>[
                          _selectedImage != null
                              ? CircleAvatar(
                                  radius: 70,
                                  backgroundImage: FileImage(_selectedImage!),
                                )
                              : const CircleAvatar(
                                  radius: 70,
                                  foregroundImage: AssetImage(
                                    'lib/assets/images/noproductfoundimage.png',
                                  ),
                                ),
                          const SizedBox(height: 20),
                          ElevatedButton(
                            onPressed: pickImage,
                            child: const Text("Pick Image"),
                          ),
                          const SizedBox(height: 20.0),
                          SizedBox(
                            width: 700,
                            child: Textformfield1(
                              labelText: "Product Name",
                              readOnly: false,
                              fieldController: controller.nameFieldController(),
                            ),
                          ),
                          const SizedBox(height: 20.0),
                          SizedBox(
                            width: 700,
                            child: Textformfield1(
                              labelText: "Product Description",
                              readOnly: false,
                              fieldController: controller.descFieldController(),
                            ),
                          ),
                          const SizedBox(height: 20.0),
                          SizedBox(
                            width: 700,
                            child: Textformfield1(
                              labelText: "Product Price",
                              readOnly: false,
                              fieldController: controller
                                  .priceFieldController(),
                            ),
                          ),
                          const SizedBox(height: 30.0),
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
                                            .descFieldController
                                            .value
                                            .text
                                            .isNotEmpty &&
                                        controller
                                            .priceFieldController
                                            .value
                                            .text
                                            .isNotEmpty &&
                                        _selectedImage != null) {
                                      bool res = await controller.addProduct(
                                        _selectedImage!,
                                      );
                                      if (res) {}
                                    } else {
                                      Get.snackbar(
                                        "Error",
                                        "Field cannot be empty, please fill all fields",
                                        backgroundColor: const Color(
                                          MyColors.themeBlueColor,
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
                                    MyColors.themeBlueColor,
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
                                  "Add Product",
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
            ],
          ),
        ],
      ),
    );
  }
}
