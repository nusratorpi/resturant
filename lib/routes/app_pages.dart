import 'package:get/get.dart';
import '../screens/onboarding_screen.dart';
import '../screens/home_screen.dart';
import '../screens/detail_screen.dart';
import '../screens/order_screen.dart';
import '../screens/delivery_screen.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.onboarding, page: () => OnboardingScreen()),
    GetPage(name: AppRoutes.home, page: () =>  HomeScreen()),
    GetPage(name: AppRoutes.detail, page: () => DetailScreen()),
    GetPage(name: AppRoutes.order, page: () => OrderScreen()),
    GetPage(name: AppRoutes.delivery, page: () => DeliveryScreen()),
  ];
}
