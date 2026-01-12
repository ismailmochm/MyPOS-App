class ProductListModel {
  ProductListModel({
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
    required this.description,
    required this.image,
    required this.createdAt,
    required this.createBy,
    this.qty = 0,
  });

  final int? id;
  final String? name;
  final int? price;
  final int? stock;
  final String? description;
  final String? image;
  final DateTime? createdAt;
  final String? createBy;
  int qty = 0;

  ProductListModel copyWith({
    int? id,
    String? name,
    int? price,
    int? stock,
    String? description,
    String? image,
    DateTime? createdAt,
    String? createBy,
    int? qty,
  }) {
    return ProductListModel(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      stock: stock ?? this.stock,
      description: description ?? this.description,
      image: image ?? this.image,
      createdAt: createdAt ?? this.createdAt,
      createBy: createBy ?? this.createBy,
      qty: qty ?? this.qty,
    );
  }

  factory ProductListModel.fromJson(Map<String, dynamic> json) {
    return ProductListModel(
      id: json["id"],
      name: json["name"],
      price: json["price"],
      stock: json["stock"],
      description: json["description"],
      image: json["image"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      createBy: json["create_by"],
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "price": price,
    "stock": stock,
    "description": description,
    "image": image,
    "created_at": createdAt?.toIso8601String(),
    "create_by": createBy,
  };

  @override
  String toString() {
    return "$id, $name, $price, $stock, $description, $image, $createdAt, $createBy, ";
  }
}
