import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:keyvo/core/utils/onboarding_storage.dart';
import 'package:keyvo/features/onboarding/presentation/pages/onboarding_page_view.dart';
import '../../features/auth/presentation/pages/auth_gate.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (_, __) => const OnboardingDecider()),
      GoRoute(path: '/auth', builder: (_, __) => const AuthGate()),
    ],
  );
}

class OnboardingDecider extends StatelessWidget {
  const OnboardingDecider({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: OnboardingStorage.isCompleted(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return snapshot.data! ? const AuthGate() : const OnboardingPageView();
      },
    );
  }
}
