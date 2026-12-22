class AssignedServiceFee {
  String? id;
  String? subscriberId;
  String? studentId;
  String? name;
  String? fatherName;
  String? serviceName;
  String? amount;
  String? receiveDate;
  String? month;
  String? year;
  String? takenBy;

  AssignedServiceFee();

  AssignedServiceFee.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    subscriberId = json['subscriber_id'];
    studentId = json['student_id'];
    name = json['name'];
    fatherName = json['father_name'];
    serviceName = json['service_name'];
    amount = json['amount'];
    receiveDate = json['recieve_date'];
    month = json['month'];
    year = json['year'];
    takenBy = json['takenBy'];
  }
}
