import 'package:hive/hive.dart';

part 'MonthlyFee.g.dart'; // required for Hive TypeAdapter generation

@HiveType(typeId: 2) // unique ID for this model
class MonthlyFee extends HiveObject {
  @HiveField(0)
  String? id;

  @HiveField(1)
  String? standardFeeAmount;

  @HiveField(2)
  String? specialTrainingAmount;

  @HiveField(3)
  String? admissionFeeAmount;

  MonthlyFee({
    this.id,
    this.standardFeeAmount,
    this.specialTrainingAmount,
    this.admissionFeeAmount,
  });

  factory MonthlyFee.fromJson(Map<String, dynamic> json) {
    return MonthlyFee(
      id: json['id']?.toString(),
      standardFeeAmount: json['standard_monthly_fee']?.toString(),
      specialTrainingAmount: json['premium_monthly_fee']?.toString(),
      admissionFeeAmount: json['admission_fee']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'standard_monthly_fee': standardFeeAmount,
      'premium_monthly_fee': specialTrainingAmount,
      'admission_fee': admissionFeeAmount,
    };
  }
}
