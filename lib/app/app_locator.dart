import 'package:get_it/get_it.dart';
import '../data/api_service.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  // Register ApiService as singleton
  getIt.registerSingleton<ApiService>(ApiService());
}
