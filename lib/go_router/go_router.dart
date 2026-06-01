import 'package:go_router/go_router.dart';
import 'package:flutter_application_1/screens/home_screen.dart';
import 'package:flutter_application_1/screens/login_screen.dart';
import 'package:flutter_application_1/screens/inicio_screen.dart';
import 'package:flutter_application_1/entities/producto.dart';

final GoRouter router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const InicioScreen()),
    GoRoute(
      path: '/home_screen',
      builder: (context, state) {
        final productos = state.extra as Product;
        return HomeScreen(productos: productos);
      },
    ),
    GoRoute(
      path: '/inicio_screen',
      builder: (context, state) => const InicioScreen(),
    ),
    GoRoute(
      path: '/login_screen',
      builder: (context, state) => const LoginScreen(),
    ),
  ],
);
