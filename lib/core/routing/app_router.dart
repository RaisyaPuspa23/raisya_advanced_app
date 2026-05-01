import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/product/presentation/pages/product_page.dart';
import '../../features/product/presentation/pages/detail_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/product/presentation/pages/crypto_page.dart';
import '../../features/todo/presentation/pages/todo_page.dart';
import '../../features/native/presentation/pages/native_page.dart';

// Di dalam routes: [...], tambahkan blok ini:


class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) =>
            const ProductPage(),
      ),
      GoRoute(
        path: '/detail/:id',
        builder: (context, state) {
          final productId =
              state.pathParameters['id'] ?? '';

          return DetailPage(
            productId: productId,
          );
        },
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) =>
         const ProfilePage(),
      ),

      GoRoute(
        path: '/crypto',
        builder: (
          context,
          state,
        ) =>
            const CryptoPage(),
      ),

      GoRoute(
        path: '/todo',
        builder: (
          context,
          state,
        ) =>
            const TodoPage(),
      ),

      GoRoute(
          path: '/native',
          builder: (context, state) => const NativePage(),
        ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(
        title: const Text('Error 404'),
      ),
      body: const Center(
        child: Text(
          'Halaman tidak ditemukan!',
        ),
      ),
    ),
  );
}
