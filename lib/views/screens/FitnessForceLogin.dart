import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/controllers/AdminLoginController.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class FitnessForceLogin extends StatefulWidget {
  const FitnessForceLogin({super.key});

  @override
  State<FitnessForceLogin> createState() => _FitnessForceLoginState();
}

class _FitnessForceLoginState extends State<FitnessForceLogin> {
  bool _isPasswordHidden = true;
  final Adminlogincontroller controller = Get.put(Adminlogincontroller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Row(
        children: [
          // Left Image Section
          Expanded(
            flex: 1,
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("lib/assets/images/loginscreenimage.jpg"),
                  fit: BoxFit
                      .contain, // 👈 This makes the image fill the area nicely
                ),
              ),
            ),
          ),

          // Right Login Section
          Expanded(
            flex: 1,
            child: Stack(
              children: [
                Positioned(
                  left: 0,
                  top: 32,
                  right: 0,
                  child: SvgPicture.asset(
                    "lib/assets/icons/main_icon.svg",
                    height: 70,
                    width: 100,
                    fit: BoxFit.contain,
                  ),
                ),
                Center(
                  child: SizedBox(
                    width: 450,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Logo + Title
                        const SizedBox(height: 20),
                        const Text(
                          "Fitness Force Login",
                          style: TextStyle(
                            fontSize: 22,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Please enter your details to use this application",
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 30),
                        TextField(
                          controller: controller.idFieldController(),
                          decoration: InputDecoration(
                            floatingLabelBehavior: FloatingLabelBehavior.never,
                            labelText: "ID",
                            hintText: "Enter your ID",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        TextField(
                          controller: controller.userNameFieldController(),
                          decoration: InputDecoration(
                            floatingLabelBehavior: FloatingLabelBehavior.never,
                            labelText: "Username",
                            hintText: "Enter your username",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Password Field
                        TextField(
                          controller: controller.passFieldController(),
                          obscureText: _isPasswordHidden,
                          decoration: InputDecoration(
                            suffixIcon: IconButton(
                              icon: Icon(
                                _isPasswordHidden
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                              ),
                              onPressed: () {
                                setState(() {
                                  _isPasswordHidden =
                                      !_isPasswordHidden; // 👈 toggle visibility
                                });
                              },
                            ),
                            floatingLabelBehavior: FloatingLabelBehavior.never,
                            labelText: "Password",
                            hintText: "Enter your password",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),

                        // Login Button
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.purple,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            onPressed: () {
                              if (controller
                                  .idFieldController
                                  .value
                                  .text
                                  .isEmpty) {
                                Get.snackbar(
                                  "ID",
                                  "ID cannot be empty!",
                                  colorText: Colors.white,
                                  backgroundColor: Colors.red,
                                );
                              } else if (controller
                                  .userNameFieldController
                                  .value
                                  .text
                                  .isEmpty) {
                                Get.snackbar(
                                  "Username",
                                  "Username cannot be empty!",
                                  colorText: Colors.white,
                                  backgroundColor: Colors.green,
                                );
                              } else if (controller
                                  .passFieldController
                                  .value
                                  .text
                                  .isEmpty) {
                                Get.snackbar(
                                  "Password",
                                  "Password cannot be empty!",
                                  colorText: Colors.white,
                                  backgroundColor: Colors.red,
                                );
                              } else {
                                Commons.showProgressDialog(context);
                                controller.fitnessForceLoginFunc(context);
                              }
                            },
                            child: const Text(
                              "Login",
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'Poppins',
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
