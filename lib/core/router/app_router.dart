import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:keyvo/features/auth/presentation/pages/email_verification_page.dart';
import 'package:keyvo/features/auth/presentation/pages/forget_password_page.dart';
import 'package:keyvo/features/auth/presentation/pages/login_page.dart';
import 'package:keyvo/features/auth/presentation/pages/signup_page.dart';
import 'package:keyvo/features/onboarding/presentation/pages/onboarding_page_view.dart';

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
      GoRoute(path: '/login', pageBuilder: (_, __) => slide(const LogInPage())),
      GoRoute(
        path: '/signup',
        pageBuilder: (_, __) => slide(const SignUpPage()),
      ),
      GoRoute(
        path: '/verify',
        pageBuilder: (_, __) => slide(const EmailVerificationPage()),
      ),
      GoRoute(
        path: '/forgetPassword',
        pageBuilder: (_, __) => slide(const ForgetPasswordPage()),
      ),
    ],
  );
}
