import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mypos/app/app_constants.dart';
import 'package:mypos/app/app_routing.dart';
import 'package:mypos/data/api_response.dart';
import 'package:mypos/data/api_service.dart';
import 'package:mypos/helpers/extension_helper.dart';
import 'package:mypos/helpers/shared_prefs_helper.dart';
import '../app/app_size.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _userNameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool isLoading = false;

  @override
  void dispose() {
    _userNameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() async {
    if (_userNameController.text.isEmpty || _passwordController.text.isEmpty) {
      context.showSnackBar('Please enter both username and password');
    }

    setState(() {
      isLoading = true;
    });
    try {
      ApiResponse response = await ApiService().post(
        AppConstants.apiLogin,
        data: {
          'username': _userNameController.text,
          'password': _passwordController.text,
        },
      );

      setState(() {
        isLoading = false;
      });
      if (response.data != null) {
        await SharedPrefsHelper.setString("token", "${response.data}");
        if (!mounted) return;
        context.pushReplacement(AppRouting.home);
      } else {
        if (!mounted) return;
        context.showSnackBar('Login failed: ${response.message}');
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      context.showSnackBar('Login failed: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: isLoading
            ? Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: EdgeInsets.all(AppSize.size24.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: AppSize.size48.h),
                    // Header
                    Center(
                      child: Icon(
                        Icons.shopping_cart,
                        size: AppSize.size64.w,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    SizedBox(height: AppSize.size24.h),
                    Text(
                      'MyPOS',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: AppSize.textSize24,
                          ),
                    ),
                    SizedBox(height: AppSize.size8.h),
                    Text(
                      'Login to your account',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey,
                        fontSize: AppSize.textSize14,
                      ),
                    ),
                    SizedBox(height: AppSize.size48.h),
                    // Email Field
                    TextField(
                      controller: _userNameController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: 'Username',
                        hintText: 'Enter your username',
                        prefixIcon: const Icon(Icons.person),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    SizedBox(height: AppSize.size16.h),
                    // Password Field
                    TextField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        hintText: 'Enter your password',
                        prefixIcon: const Icon(Icons.lock),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    SizedBox(height: AppSize.size24.h),
                    // Login Button
                    ElevatedButton(
                      onPressed: _login,
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          vertical: AppSize.size16.r,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        'Login',
                        style: TextStyle(
                          fontSize: AppSize.textSize16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(height: AppSize.size16.h),
                    // Register Link
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Don't have an account? "),
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).pushNamed('/register');
                            },
                            child: Text(
                              'Register',
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
