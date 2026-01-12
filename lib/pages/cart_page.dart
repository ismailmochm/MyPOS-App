import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mypos/app/app_routing.dart';
import 'package:mypos/app/app_size.dart';
import 'package:mypos/helpers/device_helper.dart';
import 'package:mypos/helpers/extension_helper.dart';
import 'package:mypos/models/transaction_argument.dart';

class CartPage extends StatefulWidget {
  final TransactionArgument transactionArgument;
  const CartPage({super.key, required this.transactionArgument});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  List<int> quantities = [];

  @override
  void initState() {
    quantities = widget.transactionArgument.product.map((e) => e.qty).toList();
    super.initState();
  }

  void plusQuantity(int index) {
    setState(() {
      quantities[index]++;
    });
  }

  void minusQuantity(int index) {
    if (quantities[index] > 0) {
      setState(() {
        quantities[index]--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cart")),
      body: Column(
        children: [
          Expanded(
            child: Builder(
              builder: (context) {
                if (widget.transactionArgument.product.isEmpty) {
                  return Center(child: Text("Product Not Availbale"));
                }

                final dataProducts = widget.transactionArgument.product;
                return GridView.builder(
                  padding: EdgeInsets.all(AppSize.size16),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: DeviceHelper.isTablet(context) ? 3 : 1,
                    crossAxisSpacing: 12.w,
                    mainAxisSpacing: 12.h,
                    childAspectRatio:
                        1.6.h, // sesuaikan agar tidak terlalu tinggi
                  ),
                  itemCount: dataProducts.length,
                  itemBuilder: (context, index) {
                    final product = dataProducts[index];
                    final GlobalKey itemKey = GlobalKey();
                    return Container(
                      key: itemKey,
                      padding: EdgeInsets.all(AppSize.size12.r),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Column(
                        spacing: AppSize.size5.h,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            spacing: AppSize.size10.w,
                            crossAxisAlignment: .start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8.r),
                                child: Image.network(
                                  product.image ?? '',
                                  width: 80.w,
                                  height: 80.w,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, _, _) => Container(
                                    width: 80.w,
                                    height: 80.w,
                                    color: Colors.grey[300],
                                    child: const Icon(Icons.image),
                                  ),
                                ),
                              ),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: .start,
                                  children: [
                                    Text(
                                      product.name ?? '',
                                      style: context.textMedium,
                                    ),
                                    SizedBox(height: AppSize.size8.h),
                                    Text(
                                      'Price: \$${product.price?.toStringAsFixed(2) ?? '0.00'}',
                                      style: context.textRegular,
                                    ),
                                    SizedBox(height: AppSize.size4.h),
                                    Text(
                                      'Stock: ${product.stock ?? 0}',
                                      style: context.textRegular,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          Row(
                            spacing: AppSize.size10.w,
                            children: [
                              IconButton(
                                onPressed: () => minusQuantity(index),
                                icon: const Icon(Icons.remove),
                              ),
                              Expanded(
                                child: Text(
                                  "${quantities[index]}", // Replace with actual quantity
                                  style: context.textRegular,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              IconButton(
                                onPressed: () => plusQuantity(index),
                                icon: const Icon(Icons.add),
                              ),
                            ],
                          ),

                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ButtonStyle(
                                backgroundColor: WidgetStatePropertyAll(
                                  Colors.red.shade500,
                                ),
                              ),
                              onPressed: () {},
                              child: Text(
                                "Remove",
                                style: context.textSemiBold.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),

          Container(
            padding: EdgeInsets.all(AppSize.size16),
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                context.push(
                  AppRouting.transaction,
                  arguments: TransactionArgument(
                    product: [],
                    outletId: widget.transactionArgument.outletId,
                  ),
                );
              },
              child: Text("Pay"),
            ),
          ),
        ],
      ),
    );
  }
}
