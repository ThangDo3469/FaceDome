import 'package:face/features/auth/presentation/screens/user_registration_screen.dart';
import 'package:face/features/face/presentation/screens/face_enrollment_screen.dart';
import 'package:face/features/home/presentation/screens/home_shell_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  return GoRouter(
    initialLocation: HomeShellScreen.routePath,
    routes: <RouteBase>[
      GoRoute(
        path: HomeShellScreen.routePath,
        builder: (BuildContext context, GoRouterState state) {
          return const HomeShellScreen();
        },
      ),
      GoRoute(
        path: UserRegistrationScreen.routePath,
        builder: (BuildContext context, GoRouterState state) {
          return const UserRegistrationScreen();
        },
      ),
      GoRoute(
        path: '${FaceEnrollmentScreen.routePath}/:userId',
        builder: (BuildContext context, GoRouterState state) {
          final userId = state.pathParameters['userId'] ?? '';
          return FaceEnrollmentScreen(userId: userId);
        },
      ),
    ],
    errorBuilder: (BuildContext context, GoRouterState state) {
      return Scaffold(
        appBar: AppBar(title: const Text('Không tìm thấy trang')),
        body: Center(child: Text('Route lỗi: ${state.uri.toString()}')),
      );
    },
  );
}
