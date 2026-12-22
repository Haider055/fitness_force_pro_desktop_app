class Notify {
  String? id;
  String? studentId;
  String? studentName;
  String? fatherName;
  String? image;
  String? tite;
  String? message;
  String? dateTime;

  Notify();

  Notify.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    studentId = json['student_id'];
    studentName = json['student_name'];
    fatherName = json['fathername'];
    image = json['image_url'];
    tite = json['title'];
    message = json['message'];
    dateTime = json['date_time'];
  }
}
