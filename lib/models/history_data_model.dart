class HistoryDataModel {
  HistoryDataModel({
    required this.id,
    required this.totalPrice,
    required this.createAt,
    required this.outletId,
    required this.product,
  });

  final int? id;
  final int? totalPrice;
  final DateTime? createAt;
  final int? outletId;
  final List<Product> product;

  HistoryDataModel copyWith({
    int? id,
    int? totalPrice,
    DateTime? createAt,
    int? outletId,
    List<Product>? product,
  }) {
    return HistoryDataModel(
      id: id ?? this.id,
      totalPrice: totalPrice ?? this.totalPrice,
      createAt: createAt ?? this.createAt,
      outletId: outletId ?? this.outletId,
      product: product ?? this.product,
    );
  }

  factory HistoryDataModel.fromJson(Map<String, dynamic> json) {
    return HistoryDataModel(
      id: json["id"],
      totalPrice: json["total_price"],
      createAt: DateTime.tryParse(json["create_at"] ?? ""),
      outletId: json["outlet_id"],
      product: json["product"] == null
          ? []
          : List<Product>.from(
              json["product"]!.map((x) => Product.fromJson(x)),
            ),
    );
  }

  @override
  String toString() {
    return "$id, $totalPrice, $createAt, $outletId, $product, ";
  }
}

class Product {
  Product({
    required this.productId,
    required this.quantity,
    required this.price,
    required this.name,
    required this.image,
    required this.description,
  });

  final int? productId;
  final int? quantity;
  final int? price;
  final String? name;
  final String? image;
  final String? description;

  Product copyWith({
    int? productId,
    int? quantity,
    int? price,
    String? name,
    String? image,
    String? description,
  }) {
    return Product(
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
      price: price ?? this.price,
      name: name ?? this.name,
      image: image ?? this.image,
      description: description ?? this.description,
    );
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      productId: json["product_id"],
      quantity: json["quantity"],
      price: json["price"],
      name: json["name"],
      image: json["image"],
      description: json["description"],
    );
  }

  @override
  String toString() {
    return "$productId, $quantity, $name, $description, ";
  }
}
