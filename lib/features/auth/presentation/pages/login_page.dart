import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:keyvo/core/widgets/buttons/app_primary_button.dart';
import 'package:keyvo/core/widgets/buttons/secondary_outline_button.dart';
import 'package:keyvo/core/widgets/inputs/app_input.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Welcome Back\nReady to hit the road.',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 24),
              AppInput(hint: 'Email Address', controller: emailController),
              const SizedBox(height: 12),
              AppInput(
                hint: 'Password',
                isPassword: true,
                controller: passwordController,
              ),
              const SizedBox(height: 24),
              PrimaryButton(text: 'Login', onPressed: () {}),
              const SizedBox(height: 12),
              SecondaryOutlineButton(
                label: 'Sign up',
                onPressed: () => context.push('/signup'),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
