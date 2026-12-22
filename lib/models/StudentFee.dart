import 'package:fitness_force_desktop_app/Others/Commons.dart';

class StudentFee {
  String? id;
  String? studentId;
  String? name;
  String? image;
  String? fatherName;
  String? amount;
  String? pendingAmount;
  String? recieveDate;
  String? month;
  String? year;
  String? recievedBy;
  String? trainerName;
  String? trainerFee;
  String host = Commons.host;

  StudentFee();

  StudentFee.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    studentId = json['student_id'];
    name = json['name'];
    image = json['image_url'];
    fatherName = json['father_name'];
    amount = json['amount'];
    pendingAmount = json['remaining_amount'];
    recieveDate = json['recieve_date'];
    month = json['month'];
    year = json['year'];
    recievedBy = json['takenBy'];
    trainerName = json['trainer_name'];
    trainerFee = json['trainer_fee'];
  }
}
