import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/AppTheme.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/controllers/AdminLoginController.dart';
import 'package:fitness_force_desktop_app/views/widgets/MyButton.dart';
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

  InputDecoration _decoration({
    required String label,
    required String hint,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      floatingLabelBehavior: FloatingLabelBehavior.never,
      labelText: label,
      hintText: hint,
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: const Color(MyColors.appbackgroundColor),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
        borderSide: const BorderSide(color: Color(MyColors.borderColor)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
        borderSide: const BorderSide(
          color: Color(MyColors.themeColor),
          width: 1.4,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: Row(
        children: [
          // Left Image Section
          Expanded(
            flex: 1,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Container(
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        "lib/assets/images/loginscreenimage.jpg",
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        const Color(
                          MyColors.themeColor,
                        ).withValues(alpha: 0.35),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Right Login Section
          Expanded(
            flex: 1,
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: Container(
                  width: 440,
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
                    boxShadow: AppTheme.cardShadow,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SvgPicture.asset(
                        "lib/assets/icons/main_icon.svg",
                        height: 46,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        "Fitness Force Login",
                        style: TextStyle(
                          fontSize: 24,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "Please enter your details to use this application",
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 28),
                      TextField(
                        controller: controller.idFieldController(),
                        decoration: _decoration(
                          label: "ID",
                          hint: "Enter your ID",
                        ),
                      ),
                      const SizedBox(height: 18),

                      TextField(
                        controller: controller.userNameFieldController(),
                        decoration: _decoration(
                          label: "Username",
                          hint: "Enter your username",
                        ),
                      ),
                      const SizedBox(height: 18),

                      // Password Field
                      TextField(
                        controller: controller.passFieldController(),
                        obscureText: _isPasswordHidden,
                        decoration: _decoration(
                          label: "Password",
                          hint: "Enter your password",
                          suffixIcon: IconButton(
                            icon: Icon(
                              _isPasswordHidden
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: const Color(MyColors.grayColor2),
                            ),
                            onPressed: () {
                              setState(() {
                                _isPasswordHidden = !_isPasswordHidden;
                              });
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),

                      // Login Button
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: MyButton(
                          text: "Login",
                          color: MyColors.themeColor,
                          textColor: MyColors.white,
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
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
