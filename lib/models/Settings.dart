import 'package:hive/hive.dart';

part 'Settings.g.dart';

@HiveType(typeId: 4)
class Settings {
  @HiveField(0)
  int id;

  @HiveField(1)
  String? allowAdminToChangeFee;

  @HiveField(2)
  String? allowAdminToAssignTrainer;

  @HiveField(3)
  String? allowAdminToInputTrainerFee;
  @HiveField(4)
  String? keepGenderSensitive;
  @HiveField(5)
  String? checkExtraServicesWhenAddFee;

  Settings(
    this.id, {
    this.allowAdminToChangeFee,
    this.allowAdminToAssignTrainer,
    this.allowAdminToInputTrainerFee,
    this.keepGenderSensitive,
    this.checkExtraServicesWhenAddFee,
  });
}
