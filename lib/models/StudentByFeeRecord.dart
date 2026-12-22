class StudentByFeeRecord {
  String? id;
  String? localId;
  String? name;
  String? fatherName;
  String? fee;
  String? lastFeeDate;
  String? comingFeeDate;
  String? date;
  String? imageUrl;
  String? gender;

  bool? feeStatus = false;

  StudentByFeeRecord();

  StudentByFeeRecord.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    localId = json['local_id'];
    name = json['name'];
    fatherName = json['father_name'];
    imageUrl = json['image_url'];
    fee = json['fee'];
    comingFeeDate = json['coming_fee_date'];
    lastFeeDate = json['last_fee_date'];
    gender = json['gender'];
  }
}
