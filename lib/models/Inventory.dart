class Inventory {
  String? id;
  String? name;
  String? purchasePrice;
  String? sellingPrice;
  String? addedDate;
  String? quantity;

  Inventory();

  Inventory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    purchasePrice = json['purchase_price'];
    sellingPrice = json['selling_price'];
    addedDate = json['added_date'];
    quantity = json['quantity'];
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'purchase_price': purchasePrice,
      'selling_price': sellingPrice,
      'added_date': addedDate,
      'quantity': quantity,
    };
  }
}
