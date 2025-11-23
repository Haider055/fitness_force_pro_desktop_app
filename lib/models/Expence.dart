class Expence{
  String? id;
  String? name;
  String? amount;
  String? date;
  String? month;
  String? year;

  Expence();

  Expence.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    amount = json['amount'];
    date = json['date'];
    month = json['month'];
    year = json['year'];
  }
}
