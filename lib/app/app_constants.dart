class AppConstants {
  static const String appName = 'MyPos';
  // static const String apiBaseUrl = 'https://node-pos-coral.vercel.app/';
  static const String apiBaseUrl = 'http://10.0.2.2:22931/';
  static const int apiTimeout = 15000; // in milliseconds

  // Add other constants as needed
  static const String apiLogin = '/api/auth/login';
  static const String apiRegister = '/api/auth/register';
  static const String apiLogout = '/api/auth/logout';
  static const String apiProducts = '/api/product';
  static const String apiOutlets = '/api/outlet';
  static const String apiTransactionPreview = '/api/transactions/preview';
  static const String apiTransactionPay = '/api/transactions';
  static const String apiSalesReport = '/api/sales-report';
}
