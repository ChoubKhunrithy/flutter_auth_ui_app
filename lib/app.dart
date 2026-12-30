import 'package:flutter/material.dart';

import 'screens/create_account_screen.dart';
import 'screens/enter_code_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/new_password_screen.dart';

class Routes {
  static const login = '/';
  static const register = '/register';
  static const home = '/home';
  static const forgot = '/forgot';
  static const code = '/code';
  static const newPassword = '/new-password';
}

class AuthApp extends StatelessWidget {
  const AuthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Auth UI App',
      debugShowCheckedModeBanner: false,
      // Rosa: ប្ដូរទៅ buildTheme() ពេល theme.dart រួចរាល់
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      routes: {
        Routes.login: (_) => const LoginScreen(),
        Routes.register: (_) => const CreateAccountScreen(),
        Routes.home: (_) => const HomeScreen(),
        Routes.forgot: (_) => const ForgotPasswordScreen(),
        Routes.code: (_) => const EnterCodeScreen(),
        Routes.newPassword: (_) => const NewPasswordScreen(),
      },
    );
  }
}