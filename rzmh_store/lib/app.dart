import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rzmh_store/views/product/home_page.dart';

import 'controllers/cubits/auth/auth_cubit.dart';
import 'controllers/cubits/cart/cart_cubit.dart';
import 'controllers/cubits/product/product_cubit.dart';
import 'di/injection.dart';
import 'views/auth/splash/splash_page.dart';

import 'views/auth/login/login_page.dart';
import 'views/auth/register/register_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(create: (_) => sl<AuthCubit>()),

        BlocProvider<ProductCubit>(
          create: (_) => sl<ProductCubit>()..syncProducts(),
        ),

        BlocProvider<CartCubit>(create: (_) => sl<CartCubit>()..loadCart()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'RZMH Store',

        home: const SplashPage(),

        routes: {
          '/login': (_) => const LoginPage(),
          '/register': (_) => const RegisterPage(),
          '/home': (_) => const HomePage(),
        },
      ),
    );
  }
}
