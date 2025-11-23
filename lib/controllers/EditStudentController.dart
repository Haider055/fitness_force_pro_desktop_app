import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/Others/Commons.dart';
import 'package:fitness_force_desktop_app/models/Student.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class EditStudentController extends GetxController {
  final idFieldController = TextEditingController().obs;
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
  final feeFieldController = TextEditingController().obs;
  final firstTimeFeeFieldController = TextEditingController().obs;
  final totalFeeFieldController = TextEditingController().obs;

  Future<String> editStudent(Student student) async {
    try {
      print("object");
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('${Commons.host}/Test/editStudent.php'),
      );

      // Add text fields
      request.fields.addAll({
        'id': student.id!,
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
        'fee': student.fee!,
        'feeFirstTime': student.admissionFee!,
        'total': student.total!,
        'date': student.joiningDate!,
      });

      // if (imageFile != null) {
      //   request.files
      //       .add(await http.MultipartFile.fromPath('image', imageFile.path));
      // }

      final response = await request.send();
      print(student.joiningDate);

      if (response.statusCode == 200) {
        Get.snackbar(
          "Member Updated Successfully",
          "",
          colorText: Colors.white,
          backgroundColor: Colors.green,
        );

        return "Member Updated Successfully";
      } else {
        Get.snackbar(
          "Failed",
          "Oops!, Something went wrong",
          colorText: Colors.white,
          backgroundColor: Colors.red,
        );
        return "failed";
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}
