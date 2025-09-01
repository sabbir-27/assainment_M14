class Product {
  final String id;
  final int code;
  final String name;
  final String image;
  final int quantity;
  final int unitPrice;
  final int totalPrice;

  Product({
    required this.id,
    required this.code,
    required this.name,
    required this.image,
    required this.quantity,
    required this.unitPrice,
    required this.totalPrice,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['_id'] ?? '',
      name: json['ProductName'] ?? '',
      code: (json['ProductCode'] is int)
          ? json['ProductCode']
          : int.tryParse(json['ProductCode'].toString()) ?? 0,
      image: json['Img'] ?? '',
      quantity: (json['Qty'] is int)
          ? json['Qty']
          : int.tryParse(json['Qty'].toString()) ?? 0,
      unitPrice: (json['UnitPrice'] is int)
          ? json['UnitPrice']
          : int.tryParse(json['UnitPrice'].toString()) ?? 0,
      totalPrice: (json['TotalPrice'] is int)
          ? json['TotalPrice']
          : int.tryParse(json['TotalPrice'].toString()) ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "ProductName": name,
      "ProductCode": code,
      "Img": image,
      "Qty": quantity,
      "UnitPrice": unitPrice,
      "TotalPrice": totalPrice,
    };
  }
}
