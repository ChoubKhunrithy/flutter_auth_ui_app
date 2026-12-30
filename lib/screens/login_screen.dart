import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../app.dart';
import '../state/auth_provider.dart';

// TODO(Sivngech): ជំនួសដោយ UI Login ពិត
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  Future<void> _demoLogin(BuildContext context) async {
    final error = await context
        .read<AuthProvider>()
        .login('demo@example.com', 'Password123');
    if (!context.mounted || error != null) return;
    Navigator.pushNamedAndRemoveUntil(context, Routes.home, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final loading = context.watch<AuthProvider>().isLoading;
    return Scaffold(
      appBar: AppBar(title: const Text('LoginScreen')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton(
              onPressed: loading ? null : () => _demoLogin(context),
              child: const Text('Demo log in'),
            ),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, Routes.register),
              child: const Text('Create account'),
            ),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, Routes.forgot),
              child: const Text('Forgot password?'),
            ),
          ],
        ),
      ),
    );
  }
}