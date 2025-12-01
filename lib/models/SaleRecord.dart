class SaleRecord {
  final String id;
  final String subscriberId;
  final String name;
  final String purchasePrice;
  final String sellingPrice;
  final String profit;
  final String quantity;
  final String totalBill;
  final String month;
  final String year;
  final String date;
  final String adminName;

  SaleRecord({
    required this.id,
    required this.subscriberId,
    required this.name,
    required this.purchasePrice,
    required this.sellingPrice,
    required this.profit,
    required this.quantity,
    required this.totalBill,
    required this.month,
    required this.year,
    required this.date,
    required this.adminName,
  });

  factory SaleRecord.fromJson(Map<String, dynamic> json) {
    return SaleRecord(
      id: json['id'].toString(),
      subscriberId: json['subscriber_id'].toString(),
      name: json['name'] ?? "",
      purchasePrice: json['purchase_price'] ?? "0",
      sellingPrice: json['selling_price'] ?? "0",
      profit: json['profit'] ?? "0",
      quantity: json['quantity'] ?? "0",
      totalBill: json['total_bill'] ?? "0",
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
      "name": name,
      "purchase_price": purchasePrice,
      "selling_price": sellingPrice,
      "profit": profit,
      "quantity": quantity,
      "total_bill": totalBill,
      "month": month,
      "year": year,
      "date": date,
      "admin_name": adminName,
    };
  }
}
