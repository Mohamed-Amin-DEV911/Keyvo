import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:keyvo/features/auth/presentation/pages/sign_up_page.dart';
import 'package:keyvo/features/auth/presentation/pages/verify_email_page.dart';
import 'package:keyvo/features/onboarding/presentation/pages/onboarding_page_view.dart';
import '../../features/auth/presentation/pages/login_page.dart';

CustomTransitionPage slide(Widget child) {
  return CustomTransitionPage(
    child: child,
    transitionsBuilder: (context, animation, _, child) {
      return SlideTransition(
        position: Tween(
          begin: const Offset(1, 0),
          end: Offset.zero,
        ).animate(animation),
        child: child,
      );
    },
  );
}

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        pageBuilder: (_, __) => slide(const OnboardingPageView()),
      ),
      GoRoute(path: '/login', pageBuilder: (_, __) => slide(const LoginPage())),
      GoRoute(
        path: '/signup',
        pageBuilder: (_, __) => slide(const SignupPage()),
      ),
      GoRoute(
        path: '/verify',
        pageBuilder: (_, __) => slide(const VerifyEmailPage()),
      ),
    ],
  );
}
