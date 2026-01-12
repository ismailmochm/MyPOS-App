class SalesReportModel {
  SalesReportModel({
    required this.outletId,
    required this.outletName,
    required this.totalTransactions,
    required this.totalSales,
  });

  final int? outletId;
  final String? outletName;
  final int? totalTransactions;
  final int? totalSales;

  SalesReportModel copyWith({
    int? outletId,
    String? outletName,
    int? totalTransactions,
    int? totalSales,
  }) {
    return SalesReportModel(
      outletId: outletId ?? this.outletId,
      outletName: outletName ?? this.outletName,
      totalTransactions: totalTransactions ?? this.totalTransactions,
      totalSales: totalSales ?? this.totalSales,
    );
  }

  factory SalesReportModel.fromJson(Map<String, dynamic> json) {
    return SalesReportModel(
      outletId: json["outlet_id"],
      outletName: json["outlet_name"],
      totalTransactions: json["total_transactions"],
      totalSales: json["total_sales"],
    );
  }

  Map<String, dynamic> toJson() => {
    "outlet_id": outletId,
    "outlet_name": outletName,
    "total_transactions": totalTransactions,
    "total_sales": totalSales,
  };

  @override
  String toString() {
    return "$outletId, $outletName, $totalTransactions, $totalSales, ";
  }
}
