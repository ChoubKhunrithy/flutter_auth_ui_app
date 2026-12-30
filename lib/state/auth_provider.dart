import 'package:flutter/foundation.dart';

import '../data/models/app_user.dart';
import '../data/repositories/auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider(this._repo);

  final AuthRepository _repo;
  AppUser? user;
  bool isLoading = false;
  String resetEmail = '';

  // ត្រឡប់ null បើជោគជ័យ បើមិនដូច្នោះទេ ត្រឡប់សារកំហុស
  Future<String?> _run(Future<void> Function() action) async {
    if (isLoading) return 'Please wait';
    isLoading = true;
    notifyListeners();
    try {
      await action();
      return null;
    } on AuthException catch (e) {
      return e.message;
    } catch (_) {
      return 'Something went wrong. Try again';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> login(String email, String password) =>
      _run(() async => user = await _repo.login(email, password));

  Future<String?> register(String name, String email, String password) =>
      _run(() async => user = await _repo.register(name, email, password));

  Future<String?> sendCode(String email) => _run(() async {
        await _repo.sendCode(email);
        resetEmail = email.trim();
      });

  Future<String?> verifyCode(String code) =>
      _run(() => _repo.verifyCode(resetEmail, code));

  Future<String?> resetPassword(String password) =>
      _run(() => _repo.resetPassword(resetEmail, password));

  Future<String?> logout() => _run(() async {
        await _repo.logout();
        user = null;
      });
}