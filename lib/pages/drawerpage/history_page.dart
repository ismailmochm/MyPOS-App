import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mypos/app/app_constants.dart';
import 'package:mypos/app/app_size.dart';
import 'package:mypos/data/api_response.dart';
import 'package:mypos/data/api_service.dart';
import 'package:mypos/helpers/extension_helper.dart';
import 'package:mypos/models/history_data_model.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  List<HistoryDataModel>? transactionHistory;
  bool isLoading = false;

  @override
  void initState() {
    getTransactionHistory();
    super.initState();
  }

  void getTransactionHistory() async {
    setState(() {
      isLoading = true;
    });
    try {
      ApiResponse response = await ApiService().get(
        AppConstants.apiTransactionPay,
      );
      setState(() {
        isLoading = false;
      });
      if (response.data != null) {
        List<dynamic> data = response.data;
        setState(() {
          transactionHistory = data
              .map((e) => HistoryDataModel.fromJson(e))
              .toList();
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      if (!mounted) return;
      context.showSnackBar('Error fetching transaction history: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(AppSize.size16),
      child: Builder(
        builder: (context) {
          if (isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (transactionHistory?.isEmpty ?? true) {
            return const Center(
              child: Text('No transaction history available.'),
            );
          }

          return ListView.builder(
            itemCount: transactionHistory!.length,
            itemBuilder: (context, index) {
              final history = transactionHistory![index];
              return Card(
                margin: EdgeInsets.only(bottom: AppSize.size20),
                child: Column(
                  children: [
                    ListTile(
                      title: Text('Transaction ID: ${history.id}'),
                      subtitle: Text(
                        'Total Price: \$${history.totalPrice}\nDate: ${history.createAt}',
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(bottom: AppSize.size10),
                      child: ExpansionTile(
                        title: const Text('Products'),
                        children: history.product.map((product) {
                          return ListTile(
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(8.r),
                              child: Image.network(
                                product.image ?? '',
                                width: AppSize.size40.w,
                                height: AppSize.size40.w,
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) => Container(
                                  width: AppSize.size40.w,
                                  height: AppSize.size40.w,
                                  color: Colors.grey[300],
                                  child: const Icon(Icons.image),
                                ),
                              ),
                            ),
                            title: Column(
                              crossAxisAlignment: .start,
                              spacing: AppSize.size10,
                              children: [
                                Text(product.name ?? 'Unknown Product'),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text("Qty: ${product.quantity}x"),
                                    ),
                                    Expanded(
                                      child: Text(
                                        "Price: ${product.price}",
                                        textAlign: TextAlign.end,
                                      ),
                                    ),
                                  ],
                                ),
                                Text("${product.description}"),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
