import 'package:flutter/material.dart';
import 'package:mypos/models/transaction_argument.dart';
import 'package:mypos/pages/cart_page.dart';
import 'package:mypos/pages/success_page.dart';
import 'package:mypos/pages/transaction_page.dart';
import '../pages/splash_screen.dart';
import '../pages/login_page.dart';
import '../pages/register_page.dart';
import '../pages/home_page.dart';

class AppRouting {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String cart = '/cart';
  static const String transaction = '/transaction';
  static const String success = '/success';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterPage());
      case home:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case success:
        return MaterialPageRoute(builder: (_) => const SuccessPage());
      case cart:
        final args = settings.arguments as TransactionArgument;
        return MaterialPageRoute(
          builder: (_) => CartPage(transactionArgument: args),
        );
      case transaction:
        final args = settings.arguments as TransactionArgument;
        return MaterialPageRoute(
          builder: (_) => TransactionPage(transactionArgument: args),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
