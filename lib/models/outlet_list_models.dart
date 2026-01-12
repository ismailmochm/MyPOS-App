class OutletListModels {
  OutletListModels({
    required this.id,
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.distance,
  });

  final int? id;
  final String? name;
  final String? address;
  final String? latitude;
  final String? longitude;
  final double? distance;

  OutletListModels copyWith({
    int? id,
    String? name,
    String? address,
    String? latitude,
    String? longitude,
    double? distance,
  }) {
    return OutletListModels(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      distance: distance ?? this.distance,
    );
  }

  factory OutletListModels.fromJson(Map<String, dynamic> json) {
    return OutletListModels(
      id: json["id"],
      name: json["name"],
      address: json["address"],
      latitude: json["latitude"],
      longitude: json["longitude"],
      distance: json["distance"],
    );
  }

  @override
  String toString() {
    return "$id, $name, $address, $latitude, $longitude, $distance, ";
  }
}
