class StudentByFeeRecord {
  String? id;
  String? localId;
  String? name;
  String? fatherName;
  String? fee;
  String? lastFeeDate;
  String? date;
  String? imageUrl;

  bool? feeStatus = false;

  StudentByFeeRecord();

  StudentByFeeRecord.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    localId = json['local_id'];
    name = json['name'];
    fatherName = json['father_name'];
    imageUrl = json['image_url'];
    fee = json['fee'];
    lastFeeDate = json['last_fee_date'];
  }
}
