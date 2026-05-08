import 'package:flutter/material.dart';

import '../screens/add_product_screen.dart';
import '../screens/home_screen.dart';
import '../screens/login_screen.dart';
import '../screens/splash_screen.dart';

class AppRoutes {

  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String addProduct = '/add-product';

  static Map<String, WidgetBuilder> routes = {

    splash: (context) => const SplashScreen(),

    login: (context) => const LoginScreen(),

    home: (context) => const HomeScreen(),

    addProduct: (context) => const AddProductScreen(),
  };
}