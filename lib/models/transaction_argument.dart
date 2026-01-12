import 'package:mypos/models/product_list_model.dart';

class TransactionArgument {
  List<ProductListModel> product;
  int outletId;

  TransactionArgument({required this.product, required this.outletId});

  TransactionArgument copyWith({
    List<ProductListModel>? product,
    int? outletId,
  }) {
    return TransactionArgument(
      product: product ?? this.product,
      outletId: outletId ?? this.outletId,
    );
  }

  @override
  String toString() {
    return "TransactionArgument(product: $product, outletId: $outletId)";
  }
}
