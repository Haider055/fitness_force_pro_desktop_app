import 'package:hive/hive.dart';
part 'NotificationCount.g.dart';

@HiveType(typeId: 3)
class NotificationCount extends HiveObject {
  @HiveField(0)
  String? id;
  @HiveField(1)
  String? count;

  NotificationCount(String id, String count) {
    this.id = id;
    this.count = count;
  }
}
