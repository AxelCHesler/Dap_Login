import 'package:flutter_application_1/screens/home_screen.dart';
import 'package:flutter_application_1/screens/login_screen.dart'; //me mandabe un error raro, lo hice con IA
import 'package:flutter_application_1/entities/producto.dart';
import 'package:go_router/go_router.dart';

final GoRouter router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const LoginScreen()),
    GoRoute(
      path: '/home_screen',
      builder: (context, state) {
        final productos = state.extra as Product;
        return HomeScreen(productos: productos);
      },
    ),
  ],
);
