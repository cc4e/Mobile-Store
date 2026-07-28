// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import 'email_field.dart';
import 'login_button.dart';
import 'password_field.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 30),

          CircleAvatar(
            radius: 50,
            backgroundColor: theme.colorScheme.primary.withOpacity(.1),
            child: Icon(
              Icons.shopping_bag_outlined,
              size: 50,
              color: theme.colorScheme.primary,
            ),
          ),

          const SizedBox(height: 24),

          Text(
            'Welcome Back',
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            'Sign in to continue shopping',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),

          const SizedBox(height: 40),

          EmailField(controller: emailController),

          const SizedBox(height: 20),

          PasswordField(controller: passwordController),

          const SizedBox(height: 8),

          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {},
              child: const Text("Forgot Password?"),
            ),
          ),

          const SizedBox(height: 15),

          LoginButton(
            formKey: formKey,
            emailController: emailController,
            passwordController: passwordController,
          ),

          const SizedBox(height: 30),

          Row(
            children: const [
              Expanded(child: Divider()),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: Text("OR"),
              ),

              Expanded(child: Divider()),
            ],
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Don't have an account?"),

              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/register');
                },
                child: const Text("Sign Up"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
