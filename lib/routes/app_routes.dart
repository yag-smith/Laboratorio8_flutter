import 'package:flutter/cupertino.dart';
import '../screens/login_screen.dart';
import '../screens/menu_screen.dart';
import '../screens/registrar_screen.dart';
import '../screens/listar_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/logout_screen.dart';

class AppRoutes {
  static const String login = '/';
  static const String menu = '/menu';
  static const String registrar = '/registrar';
  static const String listar = '/listar';
  static const String profile = '/profile';
  static const String logout = '/logout';

  static Map<String, WidgetBuilder> routes = {
    login: (context) => const LoginScreen(),
    menu: (context) => const MenuScreen(),
    registrar: (context) => const RegistrarScreen(),
    listar: (context) => const ListarScreen(),
    profile: (context) => const ProfileScreen(),
    logout: (context) => const LogoutScreen(),
  };
}