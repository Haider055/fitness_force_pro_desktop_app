import 'package:fitness_force_desktop_app/models/Subscriber.dart';

class DashboardData {
  final int? status;
  final String? message;
  final String? date;
  final int? totalStudents;
  final int? totalStudentsPresent;
  final int? addedThisMonth;
  final int? totalAdmins;
  final QrData? qrData;
  final Subscriber? subscriber;

  DashboardData({
    this.status,
    this.message,
    this.date,
    this.totalStudents,
    this.totalStudentsPresent,
    this.addedThisMonth,
    this.totalAdmins,
    this.qrData,
    this.subscriber,
  });

  factory DashboardData.fromJson(Map<String, dynamic> json) {
    return DashboardData(
      status: json['status'],
      message: json['message'],
      date: json['date'],
      totalStudents: json['total_students'],
      totalStudentsPresent: json['total_students_present'],
      addedThisMonth: json['added_this_month'],
      totalAdmins: json['total_admins'],
      qrData: json['qr_Data'] != null ? QrData.fromJson(json['qr_Data']) : null,
      subscriber: json['subscriber'] != null
          ? Subscriber.fromJson(json['subscriber'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'message': message,
      'date': date,
      'total_students': totalStudents,
      'total_students_present': totalStudentsPresent,
      'added_this_month': addedThisMonth,
      'total_admins': totalAdmins,
      'qr_Data': qrData?.toJson(),
      'subscriber': subscriber?.toJson(),
    };
  }
}

class QrData {
  final String? id;
  final String? androidAppLink;
  final String? iosAppLink;

  QrData({this.id, this.androidAppLink, this.iosAppLink});

  factory QrData.fromJson(Map<String, dynamic> json) {
    return QrData(
      id: json['id'],
      androidAppLink: json['android_app_link'],
      iosAppLink: json['ios_app_link'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'android_app_link': androidAppLink,
      'ios_app_link': iosAppLink,
    };
  }
}
