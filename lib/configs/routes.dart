import 'package:get/get.dart';
import '../views/landing_screen.dart';
import '../views/auth_screen.dart';
import '../views/home_screen.dart';

var routes = [
  GetPage(name: "/", page: () => LandingScreen()),
  GetPage(name: "/auth", page: () => AuthScreen()),
  GetPage(name: "/home", page: () => HomeScreen()),
];
