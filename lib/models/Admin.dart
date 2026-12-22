import 'package:hive/hive.dart';
part 'Admin.g.dart';

@HiveType(typeId: 0)
class Admin extends HiveObject {
  @HiveField(0)
  String? id;
  @HiveField(1)
  String? subscriber_id;
  @HiveField(2)
  String? name;
  @HiveField(3)
  String? type;
  @HiveField(4)
  String? username;
  @HiveField(5)
  String? password;
  @HiveField(6)
  String? gender;

  Admin();

  Admin.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    subscriber_id = json['subscriber_id'];
    name = json['name'] ?? "";
    type = json['type'] ?? "";
    username = json['username'] ?? "";
    password = json['password'] ?? "";
    gender = json['gender'] ?? "";
  }
}
