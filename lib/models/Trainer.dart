class Trainer {
  String? id;
  String? gymId;
  String? name;

  Trainer();

  Trainer.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    gymId = json['subscriber_id'];
    name = json['name'];
  }
}
