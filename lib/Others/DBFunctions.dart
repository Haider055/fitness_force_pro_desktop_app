import 'package:fitness_force_desktop_app/models/Admin.dart';
import 'package:fitness_force_desktop_app/models/MonthlyFee.dart';
import 'package:fitness_force_desktop_app/models/NotificationCount.dart';
import 'package:fitness_force_desktop_app/models/Subscriber.dart';
import 'package:hive_flutter/adapters.dart';

class Dbfunctions {
  static Future<void> removeSubscriber(String id) async {
    var box = Hive.box<Subscriber>('subscribers');
    await box.delete(id);
    print('🗑️ Subscriber removed: $id');
  }

  static Future<void> clearAllSubscribers() async {
    var box = Hive.box<Subscriber>('subscribers');
    await box.clear();
    print('🔥 All subscribers deleted');
  }

  static Subscriber? getSubscriberById(String id) {
    var box = Hive.box<Subscriber>('subscribers');
    return box.get(id);
  }

  static List<Subscriber> getAllSubscribers() {
    var box = Hive.box<Subscriber>('subscribers');
    return box.values.toList();
  }

  static Future<void> addOrUpdateSubscriber(Subscriber subscriber) async {
    var box = Hive.box<Subscriber>('subscribers');

    // You can use subscriber.id as a key
    await box.put(subscriber.id, subscriber);

    print('✅ Subscriber added/updated: ${subscriber.username}');
  }

  static Future<void> removeAdmin(String id) async {
    var box = Hive.box<Admin>('admins');
    await box.delete(id);
    print('🗑️ Admin removed: $id');
  }

  static Future<void> clearAllAdmins() async {
    var box = Hive.box<Admin>('admins');
    await box.clear();
    print('🔥 All admins deleted');
  }

  static Admin? getAdminsById(String id) {
    var box = Hive.box<Admin>('admins');
    return box.get(id);
  }

  static List<Admin> getAllAdmins() {
    var box = Hive.box<Admin>('admins');
    return box.values.toList();
  }

  static Future<void> addOrUpdateAdmins(Admin admin) async {
    var box = Hive.box<Admin>('admins');

    // You can use subscriber.id as a key
    await box.put(admin.id, admin);

    print('✅ Subscriber added/updated: ${admin.username}');
  }

  static Future<void> addOrUpdateMonthlyFee(MonthlyFee fee) async {
    final box = Hive.box<MonthlyFee>("monthly_fee");
    await box.put(fee.id, fee);
  }

  static List<MonthlyFee> getAllMonthlyFee() {
    var box = Hive.box<MonthlyFee>('monthly_fee');
    return box.values.toList();
  }

  /// Delete the MonthlyFee
  static Future<void> deleteMonthlyFee() async {
    final box = Hive.box<MonthlyFee>("monthly_fee");
    await box.delete('monthly_fee');
  }

  // add NotifictionsCount
  static Future<void> addOrUpdateNotificationCount(
    NotificationCount count,
  ) async {
    final box = Hive.box<NotificationCount>("notifications_count");
    await box.put(count.id, count);
  }

  static List<NotificationCount> getAllNotifictionsCount() {
    var box = Hive.box<NotificationCount>('notifications_count');
    return box.values.toList();
  }

  /// Delete the NotifictionsCount
  static Future<void> deleteNotifictionsCount() async {
    final box = Hive.box<NotificationCount>("notifications_count");
    await box.delete('notifications_count');
  }

  /// Clear all data from all Hive boxes
  static Future<void> clearAllData() async {
    await Hive.close();
    await Hive.deleteFromDisk();
  }
}
