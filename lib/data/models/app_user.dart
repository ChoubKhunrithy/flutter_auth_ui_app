import 'package:flutter/widgets.dart';

class AppUser {
  const AppUser({required this.name, required this.email});

  final String name;
  final String email;

  // អក្សរកាត់ឈ្មោះ ឧ. Demo User -> DU
  String get initials => name
      .trim()
      .split(RegExp(r'\s+'))
      .where((part) => part.isNotEmpty)
      .take(2)
      .map((part) => part.characters.first.toUpperCase())
      .join();
}