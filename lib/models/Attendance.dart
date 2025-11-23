class Attendance {
  String? id;
  String? studentId;
  String? month;
  String? year;
  String? date;
  String? time;

  Attendance();

  Attendance.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    studentId = json['student_id'];
    month = json['month'];
    year = json['year'];
    date = json['date'];
    time = json['time'];
  }
}
