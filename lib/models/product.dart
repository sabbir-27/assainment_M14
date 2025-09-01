class Product {
  late String id;
  late String name;
  late int code;
  late String image;
  late int quantity;
  late int unitPrice;
  late int totalPrice;

  Product({
    required this.id,
    required this.name,
    required this.code,
    required this.image,
    required this.quantity,
    required this.unitPrice,
    required this.totalPrice,
  });

  // From JSON
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['_id'] ?? '',
      name: json['ProductName'] ?? '',
      code: json['ProductCode'] ?? 0,
      image: json['Img'] ?? '',
      quantity: json['Qty'] ?? 0,
      unitPrice: json['UnitPrice'] ?? 0,
      totalPrice: json['TotalPrice'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "ProductName": name,
      "ProductCode": code,
      "Img": image,
      "Qty": quantity,
      "UnitPrice": unitPrice,
      "TotalPrice": totalPrice,
    };
  }
}
