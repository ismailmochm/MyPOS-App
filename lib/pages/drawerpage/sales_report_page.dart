import 'package:flutter/material.dart';
import 'package:mypos/app/app_constants.dart';
import 'package:mypos/data/api_response.dart';
import 'package:mypos/data/api_service.dart';
import 'package:mypos/models/sales_report_model.dart';

class SalesReportPage extends StatefulWidget {
  const SalesReportPage({super.key});

  @override
  State<SalesReportPage> createState() => _SalesReportPageState();
}

class _SalesReportPageState extends State<SalesReportPage> {
  List<SalesReportModel> dataReport = [];

  @override
  void initState() {
    getSalesReport();
    super.initState();
  }

  void getSalesReport() async {
    try {
      ApiResponse response = await ApiService().get(
        AppConstants.apiSalesReport,
        queryParameters: {"start_date": "2025-12-01", "end_date": "2025-12-24"},
      );
      if (response.data != null) {
        final report = response.data as List;
        setState(() {
          dataReport = report.map((e) => SalesReportModel.fromJson(e)).toList();
        });
      }
    } catch (e) {
      print("err ${e}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Column(
        children: [
          ElevatedButton(
            onPressed: () {
              getSalesReport();
            },
            child: Text("Refresh"),
          ),
          DataTable(
            headingRowColor: WidgetStatePropertyAll(Colors.grey.shade200),
            columns: const [
              DataColumn(label: Text('Outlet')),
              DataColumn(label: Text('Transaksi')),
              DataColumn(label: Text('Total Penjualan')),
            ],
            rows: dataReport.map((item) {
              return DataRow(
                cells: [
                  DataCell(Text(item.outletName ?? "")),
                  DataCell(Text(item.totalTransactions.toString())),
                  DataCell(
                    Text(
                      "adad",
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
