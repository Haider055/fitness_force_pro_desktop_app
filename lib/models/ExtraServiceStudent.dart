class ExtraServiceStudent {
  String? id;
  String? subscriberId;
  String? studentId;
  String? name;
  String? fathername;
  String? imageUrl;
  String? serviceName;
  String? fee;
  String? lastFeeDate;
  String? comingFeeDate;

  ExtraServiceStudent();

  ExtraServiceStudent.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    subscriberId = json['subscriber_id'];
    studentId = json['student_id'];
    name = json['name'];
    fathername = json['fathername'];
    imageUrl = json['image_url'];
    serviceName = json['service_name'];
    fee = json['fee'];
    lastFeeDate = json['last_fee_date'];
    comingFeeDate = json['coming_fee_date'];
  }
}
