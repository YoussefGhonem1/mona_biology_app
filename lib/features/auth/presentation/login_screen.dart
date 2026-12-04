import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:mona_biology_app/features/auth/presentation/login_cubit.dart';
import 'package:mona_biology_app/features/auth/presentation/login_page.dart';

class LoginScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.I<LoginCubit>(),
      child: const LoginPage(),
    );
  }
}
