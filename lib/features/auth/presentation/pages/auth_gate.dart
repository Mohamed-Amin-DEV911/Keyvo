import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:keyvo/features/home/presentation/pages/home_page.dart';
import 'package:keyvo/features/onboarding/presentation/pages/onboarding_page_view.dart';

import '../bloc/auth_bloc.dart';
import '../bloc/auth_state.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is AuthLoading) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.black),
          );
        }

        if (state is AuthInitial) {
          return const _SplashView();
        }

        if (state is AuthAuthenticated) {
          return const HomePage();
        }

        return const OnboardingPageView();
      },
    );
  }
}

class _SplashView extends StatelessWidget {
  const _SplashView();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
