import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rzmh_store/controllers/cubits/auth/auth_cubit.dart';
import 'package:rzmh_store/controllers/cubits/auth/auth_state.dart';

class RegisterButton extends StatelessWidget {
  final GlobalKey<FormState> formKey;

  final TextEditingController fullNameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;

  const RegisterButton({
    super.key,
    required this.formKey,
    required this.fullNameController,
    required this.emailController,
    required this.passwordController,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        final loading = state is AuthLoading;

        return SizedBox(
          height: 52,
          child: ElevatedButton(
            onPressed: loading
                ? null
                : () {
                    if (!formKey.currentState!.validate()) {
                      return;
                    }

                    context.read<AuthCubit>().register(
                      fullName: fullNameController.text.trim(),
                      email: emailController.text.trim(),
                      password: passwordController.text,
                    );
                  },
            child: loading
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text(
                    'Create Account',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
          ),
        );
      },
    );
  }
}
