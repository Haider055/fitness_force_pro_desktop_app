class Product {
  String? id;
  String? name;
  String? desc;
  String? price;
  String? image;

  Product();

  Product.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    desc = json['description'];
    price = json['price'];
    image = json['image_url'];
  }
}
