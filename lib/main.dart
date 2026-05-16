import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mentecart_mobile/core/api/api_client.dart';
import 'package:mentecart_mobile/features/auth/bloc/auth_bloc.dart';
import 'package:mentecart_mobile/features/auth/bloc/auth_event.dart';
import 'package:mentecart_mobile/features/auth/bloc/auth_state.dart';
import 'package:mentecart_mobile/features/auth/presentation/login_screen.dart';
import 'package:mentecart_mobile/features/services/presentation/services_screen.dart';

void main() {
  ApiClient().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AuthBloc>(
      create: (_) => AuthBloc()..add(CheckAuthStatus()),
      child: MaterialApp(
        title: 'MenteCart',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state is AuthAuthenticated) return const ServicesScreen();
            return const LoginScreen();
          },
        ),
      ),
    );
  }
}
