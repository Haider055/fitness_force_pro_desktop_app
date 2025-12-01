import 'package:hive/hive.dart';

part 'Settings.g.dart';

@HiveType(typeId: 0)
class Settings {
  @HiveField(0)
  int id; // must match adapter

  @HiveField(1)
  String? allowAdminToChangeFee = "0"; // must be nullable and non-final

  Settings(this.id, {this.allowAdminToChangeFee});
}
