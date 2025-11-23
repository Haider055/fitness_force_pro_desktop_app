
import 'package:hive/hive.dart';
part 'Subscriber.g.dart';

@HiveType(typeId: 1)
class Subscriber {
  @HiveField(0)
  String id;
  @HiveField(1)
  String gymName;
  @HiveField(2)
  String ownerName;
  @HiveField(3)
  String ownerPhone;
  @HiveField(4)
  String ownerCnic;
  @HiveField(5)
  String storeName;
  @HiveField(6)
  String country;
  @HiveField(7)
  String city;
  @HiveField(8)
  String address;
  @HiveField(9)
  String membershipStartDate;
  @HiveField(10)
  String monthlyAmount;
  @HiveField(11)
  String membershipExpiryDate;
  @HiveField(12)
  String status;
  @HiveField(13)
  String username;
  @HiveField(14)
  String password;

  Subscriber({
    required this.id,
    required this.gymName,
    required this.ownerName,
    required this.ownerPhone,
    required this.ownerCnic,
    required this.storeName,
    required this.country,
    required this.city,
    required this.address,
    required this.membershipStartDate,
    required this.monthlyAmount,
    required this.membershipExpiryDate,
    required this.status,
    required this.username,
    required this.password,
  });

  factory Subscriber.fromJson(Map<String, dynamic> json) {
    return Subscriber(
      id: json['id'] ?? '',
      gymName: json['gym_name'] ?? '',
      ownerName: json['owner_name'] ?? '',
      ownerPhone: json['owner_phone'] ?? '',
      ownerCnic: json['owner_cnic'] ?? '',
      storeName: json['store_name'] ?? '',
      country: json['country'] ?? '',
      city: json['city'] ?? '',
      address: json['address'] ?? '',
      membershipStartDate: json['membership_start_date'] ?? '',
      monthlyAmount: json['monthly_amount'] ?? '',
      membershipExpiryDate: json['membership_expriy_date'] ?? '',
      status: json['status'] ?? '',
      username: json['username'] ?? '',
      password: json['password'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'gym_name': gymName,
      'owner_name': ownerName,
      'owner_phone': ownerPhone,
      'owner_cnic': ownerCnic,
      'store_name': storeName,
      'country': country,
      'city': city,
      'address': address,
      'membership_start_date': membershipStartDate,
      'monthly_amount': monthlyAmount,
      'membership_expriy_date': membershipExpiryDate,
      'status': status,
      'username': username,
      'password': password,
    };
  }
}
