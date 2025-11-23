class SaleRecord {
  final String id;
  final String subscriberId;
  final String productName;
  final String productPrice;
  final String productProfit;
  final String month;
  final String year;
  final String date;
  final String adminName;

  SaleRecord({
    required this.id,
    required this.subscriberId,
    required this.productName,
    required this.productPrice,
    required this.productProfit,
    required this.month,
    required this.year,
    required this.date,
    required this.adminName,
  });

  factory SaleRecord.fromJson(Map<String, dynamic> json) {
    return SaleRecord(
      id: json['id'].toString(),
      subscriberId: json['subscriber_id'].toString(),
      productName: json['product_name'] ?? "",
      productPrice: json['product_price'] ?? "0",
      productProfit: json['product_profit'] ?? "0",
      month: json['month'] ?? "",
      year: json['year'] ?? "",
      date: json['date'] ?? "",
      adminName: json['admin_name'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "subscriber_id": subscriberId,
      "product_name": productName,
      "product_price": productPrice,
      "product_profit": productProfit,
      "month": month,
      "year": year,
      "date": date,
      "admin_name": adminName,
    };
  }
}
