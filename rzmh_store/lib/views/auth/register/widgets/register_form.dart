// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import 'confirm_password_field.dart';
import 'full_name_field.dart';
import 'register_button.dart';
import '../../login/widgets/email_field.dart';
import '../../login/widgets/password_field.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final formKey = GlobalKey<FormState>();

  final fullNameController = TextEditingController();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  final confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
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
          const SizedBox(height: 20),

          CircleAvatar(
            radius: 50,
            backgroundColor: theme.colorScheme.primary.withOpacity(.1),
            child: Icon(
              Icons.person_add_alt_1,
              size: 50,
              color: theme.colorScheme.primary,
            ),
          ),

          const SizedBox(height: 25),

          Text(
            "Create Account",
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            "Create your new account",
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),

          const SizedBox(height: 35),

          FullNameField(controller: fullNameController),

          const SizedBox(height: 20),

          EmailField(controller: emailController),

          const SizedBox(height: 20),

          PasswordField(controller: passwordController),

          const SizedBox(height: 20),

          ConfirmPasswordField(
            passwordController: passwordController,
            confirmController: confirmPasswordController,
          ),

          const SizedBox(height: 30),

          RegisterButton(
            formKey: formKey,
            fullNameController: fullNameController,
            emailController: emailController,
            passwordController: passwordController,
          ),

          const SizedBox(height: 25),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Already have an account?"),

              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Login"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
