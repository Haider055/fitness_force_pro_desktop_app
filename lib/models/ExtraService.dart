class ExtraService {
  String? id;
  String? name;
  String? monthlyFee;

  ExtraService();

  ExtraService.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    monthlyFee = json['monthly_fee'];
  }
}