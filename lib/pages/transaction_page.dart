import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mypos/app/app_constants.dart';
import 'package:mypos/app/app_routing.dart';
import 'package:mypos/app/app_size.dart';
import 'package:mypos/data/api_response.dart';
import 'package:mypos/data/api_service.dart';
import 'package:mypos/helpers/extension_helper.dart';
import 'package:mypos/models/transaction_argument.dart';

class TransactionPage extends StatefulWidget {
  final TransactionArgument? transactionArgument;
  const TransactionPage({super.key, required this.transactionArgument});

  @override
  State<TransactionPage> createState() => _TransactionPageState();
}

class _TransactionPageState extends State<TransactionPage> {
  bool isLoading = false;

  void postTransactionPay() async {
    setState(() {
      isLoading = true;
    });
    try {
      final product = widget.transactionArgument?.product ?? [];

      if (product.isEmpty) {
        context.showSnackBar('No products to process.');
        return;
      }
      final List<Map<String, dynamic>> result = widget
          .transactionArgument!
          .product
          .map((e) => {"product_id": e.id, "qty": e.qty})
          .toList();
      ApiResponse response = await ApiService().post(
        AppConstants.apiTransactionPay,
        data: {
          "outlet_id": widget.transactionArgument?.outletId,
          "product": result,
        },
      );

      setState(() {
        isLoading = false;
      });

      if (response.data != null) {
        if (!mounted) return;
        context.push(AppRouting.success);
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      if (!mounted) return;
      context.showSnackBar('Failed to process transaction. $e');
    }
    // You can process the products list here as needed
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transaction'), centerTitle: false),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(AppSize.size16.r),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: AppSize.size15.h,
                      children: [
                        Text(
                          "Detail Produk",
                          style: context.textSemiBold.copyWith(
                            fontSize: AppSize.textSize16,
                          ),
                        ),
                        Builder(
                          builder: (context) {
                            final products =
                                widget.transactionArgument?.product ?? [];
                            return Column(
                              children: products.map((product) {
                                return ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: Image(
                                    image: NetworkImage(product.image ?? ""),
                                  ),
                                  title: Text(product.name ?? ""),
                                  subtitle: Text('Qty: ${product.qty}'),
                                  trailing: Text('Price: ${product.price}'),
                                );
                              }).toList(),
                            );
                          },
                        ),

                        Text(
                          "Detail Pembayaran",
                          style: context.textSemiBold.copyWith(
                            fontSize: AppSize.textSize16,
                          ),
                        ),

                        Row(
                          children: [
                            Text("Total Amount: "),
                            Spacer(),
                            Text("Rp. 100.000"),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                Container(
                  padding: EdgeInsets.all(AppSize.size16.r),
                  width: double.infinity,
                  height: AppSize.size75.h,
                  child: ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.green),
                    ),
                    onPressed: () {
                      postTransactionPay();
                    },
                    child: Text(
                      "Proceed to Payment",
                      style: context.textSemiBold.copyWith(
                        color: Colors.white,
                        fontSize: AppSize.textSize16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
