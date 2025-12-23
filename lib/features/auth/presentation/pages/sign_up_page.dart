import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:keyvo/core/widgets/buttons/app_primary_button.dart';
import 'package:keyvo/core/widgets/inputs/app_input.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text(
                'Sign Up',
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
              PrimaryButton(
                text: 'Sign up',
                onPressed: () async {
                  await Supabase.instance.client.auth.signUp(
                    email: emailController.text,
                    password: passwordController.text,
                  );
                  context.go('/verify');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
