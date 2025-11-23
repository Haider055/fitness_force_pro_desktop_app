import 'package:fitness_force_desktop_app/Others/Commons.dart';

class Pending {
  String? id;
  String? studentId;
  String? name;
  String? image;
  String? fatherName;
  String? amount;
  String? pendingAmount;
  String? date;
  String? recieveDate;
  String? recievedBy;
  String? regarding;
  String? note;
  String? status;
  String host = Commons.host;

  Pending();

  Pending.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    studentId = json['student_id'];
    name = json['name'];
    image = json['image_url'];
    fatherName = json['father_name'];
    amount = json['total_amount'];
    pendingAmount = json['pending_amount'];
    recievedBy = json['takenBy'];
    date = json['date'];
    recieveDate = json['recieve_date'];
    regarding = json['regarding'];
    status = json['status'] ?? "0";
    note = json['note'] ?? "";
  }
}
