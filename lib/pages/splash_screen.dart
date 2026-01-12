import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mypos/app/app_routing.dart';
import 'package:mypos/helpers/extension_helper.dart';
import 'package:mypos/helpers/shared_prefs_helper.dart';
import '../app/app_size.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  void _navigateToHome() async {
    final token = SharedPrefsHelper.getString('token');
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;
    if (token.isNotEmpty) {
      context.pushReplacement(AppRouting.home);
    } else {
      context.pushReplacement(AppRouting.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo atau Icon
            Icon(
              Icons.shopping_cart,
              size: AppSize.size60.w,
              color: Colors.white,
            ),
            // SizedBox(height: AppSize.size40.h),
            // App Name
            Text(
              'MyPOS',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: AppSize.textSize32,
              ),
            ),
            SizedBox(height: AppSize.size8.h),
            Text(
              'Point of Sale System',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Colors.white.withValues(alpha: 0.8),
                fontSize: AppSize.textSize16,
              ),
            ),
            SizedBox(height: AppSize.size48.h),
            // Loading indicator
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
