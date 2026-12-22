import 'dart:ui';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/controllers/AllAdminsController.dart';
import 'package:fitness_force_desktop_app/models/Admin.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class AllAdmins extends StatefulWidget {
  const AllAdmins({super.key});

  @override
  State<AllAdmins> createState() => _AllAdminsState();
}

class _AllAdminsState extends State<AllAdmins> {
  final AllAdminsController controller = Get.put(AllAdminsController());

  List<Admin> data = [];
  bool isloading = false;

  @override
  void initState() {
    super.initState();
    getAdmins();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Card(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER ROW
              Padding(
                padding: const EdgeInsets.only(top: 16.0, left: 10, right: 10),
                child: Row(
                  children: const [
                    Expanded(
                      flex: 2,
                      child: Center(
                        child: HeadingTextW500(
                          text: "Admin",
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
                          text: "Type",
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
                          text: "Username",
                          centerAlign: true,
                          size: 14,
                          color: MyColors.grayColor2,
                        ),
                      ),
                    ),
                    Expanded(flex: 1, child: SizedBox()),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // MAIN CONTENT (LIST)
              Expanded(
                child: isloading
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: Color(MyColors.themeColor),
                        ),
                      )
                    : buildPosts(data),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // FIXED LIST
  Widget buildPosts(List<Admin> admins) {
    return ListView.builder(
      itemCount: admins.length,
      itemBuilder: (context, index) {
        final admin = admins[index];

        return Card(
          color: index.isEven
              ? const Color(MyColors.appbackgroundColor)
              : const Color(MyColors.white),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Center(
                    child: HeadingTextW500(
                      text: admin.name!,
                      centerAlign: true,
                      size: 15,
                      color: MyColors.black,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: HeadingTextW500(
                      text: admin.type == "1" ? "Super-Admin" : "Admin",
                      size: 14,
                      centerAlign: true,
                      color: MyColors.black,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: HeadingTextW500(
                      centerAlign: true,
                      text: admin.username!,
                      size: 14,
                      color: MyColors.black,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: PopupMenuButton<String>(
                    icon: const Icon(Icons.more_vert, color: Colors.black),
                    onSelected: (value) async {
                      if (value == "1") {
                        showPasswordDialog(
                          context,
                          admin.name!,
                          admin.password!,
                        );
                      } else {
                        showDeleteDialog(context, admin.username!);
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: '1',
                        child: Row(
                          children: [
                            Icon(
                              Icons.password_outlined,
                              color: Color(MyColors.themeColor),
                            ),
                            SizedBox(width: 8),
                            Text("Show Password"),
                          ],
                        ),
                      ),
                      const PopupMenuItem(
                        value: '2',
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

  void getAdmins() async {
    setState(() => isloading = true);

    data = await controller.fetchAdmins();

    setState(() => isloading = false);
  }

  // ------------------------
  // DIALOG FUNCTIONS
  // ------------------------
  void showPasswordDialog(
    BuildContext context,
    String username,
    String password,
  ) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: SizedBox(
          width: 400,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  "lib/assets/icons/main_icon.svg",
                  width: 80,
                  height: 20,
                ),
                const SizedBox(height: 10),
                const Text(
                  "Login Details",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                _infoCard("Username", username),
                _infoCard("Password", password),
                const SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () => Get.back(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                  ),
                  child: const Text("OK"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showDeleteDialog(BuildContext context, String username) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Delete Admin",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              const SizedBox(height: 12),
              Text("Are you sure to delete member $username ?"),
              const SizedBox(height: 25),
              ElevatedButton(
                onPressed: () async {
                  Commons.showProgressDialog(context);
                  String res = await controller.deleteAdminPlease(username);
                  if (res == "ok") {
                    Get.back(); // close progress
                    Get.back(); // close dialog
                    getAdmins();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(MyColors.themeColor),
                ),
                child: const Text("OK"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoCard(String title, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.grey.shade100,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
          ),
          Text(value, style: const TextStyle(fontSize: 15)),
        ],
      ),
    );
  }
}
