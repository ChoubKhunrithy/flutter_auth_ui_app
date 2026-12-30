import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'data/repositories/fake_auth_repository.dart';
import 'state/auth_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AuthProvider(FakeAuthRepository()),
      child: const AuthApp(),
    ),
  );
}