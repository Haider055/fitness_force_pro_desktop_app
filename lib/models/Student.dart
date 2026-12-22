class Student {
  String? id;
  String? localId;
  String? subscriberId;
  String? name;
  String? fatherName;
  String? imageUrl;
  String? phone;
  String? cnic;
  String? age;
  String? weight;
  String? chestSize;
  String? bellySize;
  String? waistSize;
  String? armSize;
  String? package;
  String? purpose;
  String? fee;
  String? lastFeeDate;
  String? admissionFee;
  String? total;
  String? dueFee;
  String? joiningDate;
  String? joinTime;
  String? comingFeeDate;
  String? password;
  String? isActive;
  String? trainerName;
  String? trainerFee;
  String? trainerId;
  String? gender;
  String? fingerprintTemplate;

  Student({
    this.id,
    this.localId,
    this.subscriberId,
    this.name,
    this.fatherName,
    this.imageUrl,
    this.phone,
    this.cnic,
    this.age,
    this.weight,
    this.chestSize,
    this.bellySize,
    this.waistSize,
    this.armSize,
    this.package,
    this.purpose,
    this.fee,
    this.lastFeeDate,
    this.admissionFee,
    this.total,
    this.dueFee,
    this.joiningDate,
    this.joinTime,
    this.comingFeeDate,
    this.password,
    this.isActive,
    this.trainerName,
    this.trainerFee,
    this.trainerId,
    this.gender,
    this.fingerprintTemplate,
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'] ?? '',
      localId: json['local_id'] ?? '',
      subscriberId: json['subscriber_id'] ?? '',
      name: json['name'] ?? '',
      fatherName: json['father_name'] ?? '',
      imageUrl: json['image_url'] ?? '',
      phone: json['phone'] ?? '',
      cnic: json['cnic'] ?? '',
      age: json['age'] ?? '',
      weight: json['weight'] ?? '',
      chestSize: json['chest_size'] ?? '',
      bellySize: json['belly_size'] ?? '',
      waistSize: json['waist_size'] ?? '',
      armSize: json['arm_size'] ?? '',
      package: json['package'] ?? '',
      purpose: json['purpose'] ?? '',
      fee: json['fee'] ?? '',
      lastFeeDate: json['last_fee_date'] ?? '',
      admissionFee: json['admission_fee'] ?? '',
      total: json['total'] ?? '',
      dueFee: json['due_fee'] ?? '',
      joiningDate: json['joining_date'] ?? '',
      joinTime: json['join_time'] ?? '',
      comingFeeDate: json['coming_fee_date'] ?? '',
      password: json['password'] ?? '',
      isActive: json['isActive'] ?? '',
      trainerName: json['trainer_name'] ?? '',
      trainerFee: json['trainer_fee'] ?? '',
      trainerId: json['trainer_id'] ?? 'none',
      gender: json['gender'] ?? '',
      fingerprintTemplate: json['fingerprint_template'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'local_id': localId,
      'subscriber_id': subscriberId,
      'name': name,
      'father_name': fatherName,
      'image_url': imageUrl,
      'phone': phone,
      'cnic': cnic,
      'age': age,
      'weight': weight,
      'chest_size': chestSize,
      'belly_size': bellySize,
      'waist_size': waistSize,
      'arm_size': armSize,
      'package': package,
      'purpose': purpose,
      'fee': fee,
      'last_fee_date': lastFeeDate,
      'admission_fee': admissionFee,
      'total': total,
      'due_fee': dueFee,
      'joining_date': joiningDate,
      'join_time': joinTime,
      'coming_fee_date': comingFeeDate,
      'password': password,
      'isActive': isActive,
      'trainer_name': password,
      'trainer_fee': isActive,
      'trainer_id': trainerId,
      'gender': gender,
      'fingerprint_template': fingerprintTemplate,
    };
  }
}
