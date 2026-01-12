import 'package:flutter/material.dart';
import 'package:mypos/app/app_constants.dart';
import 'package:mypos/app/app_routing.dart';
import 'package:mypos/data/api_service.dart';
import 'package:mypos/helpers/extension_helper.dart';
import 'package:mypos/helpers/shared_prefs_helper.dart';
import 'package:mypos/pages/drawerpage/dashboard_page.dart';
import 'package:mypos/pages/drawerpage/history_page.dart';
import 'package:mypos/pages/drawerpage/sales_report_page.dart';
import 'package:mypos/widgets/app_drawer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndexPage = 0;
  bool isLoading = false;

  List<DrawerData> pages = [
    DrawerData(id: 0, title: "Dashboard", widget: const DashboardPage()),
    DrawerData(id: 1, title: "History", widget: const HistoryPage()),
    DrawerData(id: 2, title: "Laporan", widget: SalesReportPage()),
    DrawerData(id: 3, title: "Setting", widget: const DashboardPage()),
    DrawerData(id: 4, title: "Logout", widget: const DashboardPage()),
  ];

  Future<void> handleLogout() async {
    setState(() {
      isLoading = true;
    });
    try {
      await ApiService().post(AppConstants.apiLogout);
      setState(() {
        isLoading = false;
      });
      await SharedPrefsHelper.clear();
      if (!mounted) return;
      context.pushAndRemoveUntil(AppRouting.login);
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      if (!mounted) return;
      context.showSnackBar('Error during logout: $e');
    }
  }

  Future<void> showLogoutDialog(
    BuildContext context, {
    required VoidCallback onLogout,
  }) async {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text('Apakah kamu yakin ingin logout?'),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(context);
                onLogout();
              },
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pages[selectedIndexPage].title ?? 'My POS'),
        centerTitle: false,
        // title: InkWell(
        //   onTap: () {
        //     showSearch(context: context, delegate: ProductSearchDelegate());
        //   },
        //   child: Container(
        //     height: 40.h,
        //     width: double.infinity,
        //     decoration: BoxDecoration(
        //       color: Colors.grey,
        //       borderRadius: BorderRadius.circular(8),
        //     ),
        //     child: Text(
        //       "Search Products",
        //       style: context.textRegular.copyWith(color: Colors.white),
        //     ),
        //   ),
        // ),
      ),
      body: Builder(
        builder: (context) {
          if (isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          return pages[selectedIndexPage].widget;
        },
      ),
      drawer: AppDrawer(
        widgets: pages,
        onTap: (id) {
          Navigator.pop(context);
          if (id == 4) {
            showLogoutDialog(context, onLogout: handleLogout);
            return;
          }
          setState(() {
            selectedIndexPage = id;
          });
        },
      ),
    );
  }
}
