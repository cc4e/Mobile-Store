import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../controllers/cubits/auth/auth_cubit.dart';
import '../../controllers/cubits/auth/auth_state.dart';
import 'product_grid.dart';
import 'widgets/category_section.dart';
import 'widgets/home_app_bar.dart';
import 'widgets/home_bottom_navigation.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is Unauthenticated) {
          Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
        }
      },
      child: const Scaffold(
        backgroundColor: Color(0xFFF8F8F8),
        bottomNavigationBar: HomeBottomNavigation(),
        body: SafeArea(
          child: Column(
            children: [
              HomeAppBar(),

              SizedBox(height: 20),

              CategorySection(),

              SizedBox(height: 20),

              Expanded(child: ProductGrid()),
            ],
          ),
        ),
      ),
    );
  }
}
