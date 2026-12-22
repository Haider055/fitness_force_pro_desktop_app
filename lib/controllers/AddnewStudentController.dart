import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class AddNewStudentController extends GetxController {
  final nameFieldController = TextEditingController().obs;
  final fatherNameFieldController = TextEditingController().obs;
  final phoneFieldController = TextEditingController().obs;
  final ageFieldController = TextEditingController().obs;
  final cnicFieldController = TextEditingController().obs;
  final weightFieldController = TextEditingController().obs;
  final chestFieldController = TextEditingController().obs;
  final bellyFieldController = TextEditingController().obs;
  final waisttFieldController = TextEditingController().obs;
  final armFieldController = TextEditingController().obs;
  final packageFieldController = TextEditingController().obs;
  final purposeFieldController = TextEditingController().obs;
  final feeFieldController = TextEditingController().obs;
  final trainerFieldController = TextEditingController(text: "").obs;
  final trainerFeeFieldController = TextEditingController(text: "0").obs;
  final remainingAmountFieldController = TextEditingController(text: "0").obs;
  final firstTimeFeeFieldController = TextEditingController().obs;
  final totalFeeFieldController = TextEditingController().obs;
  final joiningdateFieldController = TextEditingController(
    text: Commons.getCurrentDate(),
  ).obs;
  RxString gender = 'Male'.obs;

  Future<String> addStudentData(
    Student student,
    File imageFile,
    BuildContext context,
  ) async {
    try {
      DateTime now = DateTime.now();
      String pass = now.millisecondsSinceEpoch.toString();
      String admin = Commons.admin.name!;
      String gymId = Commons.subscriber.id;

      final request = http.MultipartRequest(
        'POST',
        Uri.parse('${Commons.host}/Test/addStudent.php'),
      );

      // Add text fields
      request.fields.addAll({
        'gymId': gymId,
        'name': student.name!,
        'fathername': student.fatherName!,
        'phone': student.phone!,
        'cnic': student.cnic!,
        'weight': student.weight!,
        'chest': student.chestSize!,
        'belly': student.bellySize!,
        'waist': student.waistSize!,
        'arm': student.armSize!,
        'age': student.age!,
        'package': student.package!,
        'purpose': student.purpose!,
        'fee': student.fee!,
        'feeFirstTime': student.admissionFee!,
        'total': student.total!,
        'joinDate': student.joiningDate!,
        'joinTime': Commons.getCurrentTime() ?? "N/A",
        'remainingAmount': student.dueFee!,
        'password': pass.substring(7),
        'admin': admin,
        'trainer_id': student.trainerId!,
        'trainer_name': student.trainerName!,
        'trainer_fee': student.trainerFee!,
        'gender': gender.value,
        'fingerprint_template': student.fingerprintTemplate ?? '',
      });

      // Add image
      request.files.add(
        await http.MultipartFile.fromPath('image', imageFile.path),
      );

      final response = await request.send();
      final responseBody = await response.stream.bytesToString();
      final jsonData = jsonDecode(responseBody);
      print(responseBody);
      Commons.hideProgressDialog();

      if (response.statusCode == 200) {
        Commons.lastAddedMemberId = jsonData['id'].toString();
        Get.snackbar(
          "New Member has added Successfully",
          "",
          colorText: Colors.white,
          backgroundColor: Colors.green,
        );

        nameFieldController.value.text = "";
        fatherNameFieldController.value.text = "";
        phoneFieldController.value.text = "";
        ageFieldController.value.text = "";
        cnicFieldController.value.text = "";
        weightFieldController.value.text = "";
        chestFieldController.value.text = "";
        bellyFieldController.value.text = "";
        waisttFieldController.value.text = "";
        armFieldController.value.text = "";
        packageFieldController.value.text = "";
        trainerFeeFieldController.value.text = "";

        // Future.delayed(const Duration(seconds: 2), () {
        // });
        return "User Created Successfully";
      } else {
        Commons.showCommonDialog(context, "Error", jsonData['message']);
        return "failed";
      }
    } catch (e) {
      Commons.hideProgressDialog();
      Commons.showCommonDialog(context, "Error", e.toString());
      throw Exception(e);
    }
  }

  Future<String> editStudent(Student student, File? imageFile) async {
    try {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('${Commons.host}/Test/editStudent.php'),
      );

      String gymId = Commons.subscriber.id;

      request.fields.addAll({
        'id': student.localId ?? '',
        'gymId': gymId,
        'name': student.name ?? '',
        'fathername': student.fatherName ?? '',
        'phone': student.phone ?? '',
        'cnic': student.cnic ?? '',
        'weight': student.weight ?? '',
        'chest': student.chestSize ?? '',
        'belly': student.bellySize ?? '',
        'waist': student.waistSize ?? '',
        'arm': student.armSize ?? '',
        'age': student.age ?? '',
        'package': student.package ?? '',
        'fee': student.fee ?? '',
        'feeFirstTime': student.admissionFee ?? '',
        'total': student.total ?? '',
        'date': student.joiningDate ?? '',
        'isActive': student.isActive ?? '1',
        'trainer_id': student.trainerId ?? '', // ✅
        'trainer_name': student.trainerName ?? '', // ✅
        'trainer_fee': student.trainerFee ?? '0', // ✅
        'gender': student.gender ?? 'Male', // ✅
        'fingerprint_template': student.fingerprintTemplate ?? '',
      });

      if (imageFile != null) {
        request.files.add(
          await http.MultipartFile.fromPath('image', imageFile.path),
        );
      }

      final response = await request.send();
      Commons.hideProgressDialog();

      final responseBody = await response.stream.bytesToString();

      if (responseBody.isEmpty) {
        Get.snackbar(
          "Error",
          "Server returned empty response",
          colorText: Colors.white,
          backgroundColor: Colors.red,
        );
        return "failed";
      }

      final decoded = jsonDecode(responseBody);
      print("📦 Response: $decoded");

      if (decoded['status'] == 200) {
        Get.back(result: "update");
        Get.snackbar(
          "Success",
          decoded['message'] ?? "Member Updated Successfully",
          colorText: Colors.white,
          backgroundColor: Colors.green,
        );
        return "success";
      } else {
        Get.snackbar(
          "Failed",
          decoded['message'] ?? "Oops! Something went wrong",
          colorText: Colors.white,
          backgroundColor: Colors.red,
        );
        return "failed";
      }
    } catch (e) {
      Commons.hideProgressDialog();
      print("❌ Error: $e");
      Get.snackbar(
        "Error",
        "Something went wrong: $e",
        colorText: Colors.white,
        backgroundColor: Colors.red,
      );
      return "failed"; // ✅ return instead of throw
    }
  }
}
