import 'package:fitness_force_desktop_app/Others/SubMainScreens/ExtraServicesSubScreen.dart';
import 'package:fitness_force_desktop_app/controllers/AssignServiceController.dart';
import 'package:fitness_force_desktop_app/controllers/ExtarServicesController.dart';
import 'package:fitness_force_desktop_app/models/ExtraService.dart';
import 'package:fitness_force_desktop_app/models/ExtraServiceStudent.dart';
import 'package:fitness_force_desktop_app/views/widgets/HeadingTextW500.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:get/get.dart';
import 'package:photo_viewer/photo_viewer.dart';

class ViewExtraServicesMembersList extends StatefulWidget {
  const ViewExtraServicesMembersList({super.key});

  @override
  State<ViewExtraServicesMembersList> createState() =>
      _ViewExtraServicesState();
}

class _ViewExtraServicesState extends State<ViewExtraServicesMembersList> {
  AssignServiceController controller = Get.put(AssignServiceController());
  List<ExtraServiceStudent> records = [];
  List<ExtraServiceStudent> filteredRecords = [];
  RxBool isLoading = false.obs;

  @override
  void initState() {
    super.initState();
    getRecords();
  }

  void filterStudents(String query) {
    if (mounted) {
      setState(() {
        if (query.isEmpty) {
          filteredRecords.clear();
          filteredRecords.addAll(records);
          // buildPosts(filteredStudents);
        } else {
          filteredRecords = records
              .where(
                (Student) =>
                    Student.name!.toLowerCase().contains(query.toLowerCase()),
              )
              .toList();
          // buildPosts(filteredStudents);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(MyColors.appbackgroundColor),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: SizedBox(
              width: 500,
              child: TextField(
                controller: controller.searchController(),
                cursorColor: const Color(MyColors.black),
                style: const TextStyle(
                  color: Color(MyColors.black),
                  fontSize: 17.0,
                  fontWeight: FontWeight.w500,
                ),
                decoration: InputDecoration(
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Color(MyColors.black),
                  ),
                  labelText: "Search Member By Name",
                  labelStyle: const TextStyle(color: Color(MyColors.black)),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Color(MyColors.black)),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Color(MyColors.black)),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                onChanged: (value) {
                  filterStudents(value);
                },
              ),
            ),
          ),
          Expanded(
            flex: 9,
            child: Padding(
              padding: const EdgeInsets.all(6.0),
              child: Card(
                color: Colors.white,
                child: Column(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 16.0),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: Padding(
                              padding: EdgeInsets.only(left: 8.0),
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
                            child: HeadingTextW500(
                              text: "Member",
                              centerAlign: false,
                              size: 14,
                              color: MyColors.grayColor2,
                            ),
                          ),
                          Expanded(
                            flex: 3,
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
                            flex: 3,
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
                              child: filteredRecords.isEmpty
                                  ? const Center(
                                      child: Text("No Records Found!"),
                                    )
                                  : Padding(
                                      padding: const EdgeInsets.only(top: 12.0),
                                      child: buildList(filteredRecords),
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

  // ✅ Fixed: ExtraService instead of Map<String, dynamic>
  Widget buildList(List<ExtraServiceStudent> results) {
    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final ExtraServiceStudent item = results[index];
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
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0),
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
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      HeadingTextW500(
                        text: item.studentId!,
                        centerAlign: true,
                        size: 14,
                        color: MyColors.black,
                      ),
                      SizedBox(width: 4),
                      item.imageUrl != null
                          ? SizedBox(
                              height: 40,
                              width: 40,
                              child: ClipOval(
                                child: PhotoViewerImage(
                                  fit: BoxFit.cover,
                                  errorWidget: (p0, p1, p2) {
                                    return const CircleAvatar(
                                      radius: 16,
                                      backgroundImage: AssetImage(
                                        "lib/assets/images/noProfileimage.jpg",
                                      ),
                                    );
                                  },
                                  borderRadius: 16,
                                  imageUrl:
                                      "${Commons.host}/Test/${item.imageUrl}",
                                ),
                              ),
                            )
                          : const CircleAvatar(
                              radius: 24,
                              backgroundImage: AssetImage(
                                "lib/assets/images/noProfileimage.jpg",
                              ),
                            ),
                      const SizedBox(width: 10),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name!,
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              color: Color(MyColors.black),
                              fontSize: 15.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            item.fathername!,
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13.5,
                              color: Color(MyColors.grayColor2),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                Expanded(
                  flex: 3,
                  child: Center(
                    child: Text(
                      item.serviceName ?? '',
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
                  flex: 3,
                  child: Center(
                    child: Text(
                      "Rs ${item.fee ?? ''}",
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
                                Text("Remove"),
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
  Future<void> showDeleteDialog(
    BuildContext context,
    ExtraServiceStudent item,
  ) async {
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
                    "Delete Member's Service?",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Are you sure you want to delete ${item.serviceName} service of Member ${item.name}?",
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
                            var res = await controller.deleteService(
                              context,
                              item.id ?? '',
                            );
                            if (res == "done") {
                              filteredRecords.removeAt(index);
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
      isLoading.value = true;
      records = await controller.fetchAssignedExtraServices();
      filteredRecords.addAll(records);
      isLoading.value = false;
      setState(() {});
    } catch (e) {
      isLoading.value = false;
      setState(() {});
    }
  }
}
