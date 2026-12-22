import 'dart:ui';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/controllers/AllTrainersController.dart';
import 'package:fitness_force_desktop_app/models/Trainer.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:fitness_force_desktop_app/views/widgets/Headingdescription.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/controllers/AllAdminsController.dart';
import 'package:fitness_force_desktop_app/models/Admin.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class AllTrainers extends StatefulWidget {
  const AllTrainers({super.key});

  @override
  State<AllTrainers> createState() => _AllTrainersState();
}

class _AllTrainersState extends State<AllTrainers> {
  final AllTrainersController controller = Get.put(AllTrainersController());

  List<Trainer> data = [];
  bool isloading = false;
  String total = "";

  @override
  void initState() {
    super.initState();
    getTrainers();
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
                  children: [
                    Expanded(
                      flex: 1,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 16.0, top: 4.0),
                        child: HeadingTextW500(
                          text: "Trainer Name",
                          centerAlign: false,
                          size: 14,
                          color: MyColors.grayColor2,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Align(
                        alignment: Alignment.topRight,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 12.0),
                          child: Headingdescription(
                            text: total,
                            color: MyColors.grayColor2,
                            centerAlign: false,
                            size: 13,
                          ),
                        ),
                      ),
                    ),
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
  Widget buildPosts(List<Trainer> admins) {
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
                  flex: 1,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 16.0, top: 4.0),
                      child: HeadingTextW500(
                        text: admin.name!,
                        centerAlign: true,
                        size: 15,
                        color: MyColors.black,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: PopupMenuButton<String>(
                      icon: const Icon(Icons.more_vert, color: Colors.black),
                      onSelected: (value) async {
                        if (value == "2") {
                          showDeleteDialog(context, admin.id!);
                        } else {}
                      },
                      itemBuilder: (context) => [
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
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void getTrainers() async {
    setState(() => isloading = true);

    data = await controller.fetchTrainers();
    total = "Total: ${data.length}";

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
                  String res = await controller.deleteTrainerPlease(username);
                  if (res == "ok") {
                    Get.back(); // close progress
                    Get.back(); // close dialog
                    getTrainers();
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
