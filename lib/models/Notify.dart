class Notify{
  String? id;
  String? tite;
  String? message;
  String? dateTime;

  Notify();

  Notify.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    tite = json['title'];
    message = json['message'];
    dateTime = json['date_time'];
  }
}
