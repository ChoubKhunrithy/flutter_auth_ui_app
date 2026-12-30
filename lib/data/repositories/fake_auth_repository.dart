import '../models/app_user.dart';
import 'auth_repository.dart';

// Backend ក្លែងក្លាយ៖ ទិន្នន័យនៅក្នុង memory ប៉ុណ្ណោះ
class FakeAuthRepository implements AuthRepository {
  static const demoCode = '123456';

  final _users = <String, AppUser>{
    'demo@example.com':
        const AppUser(name: 'Demo User', email: 'demo@example.com'),
  };
  final _passwords = <String, String>{'demo@example.com': 'Password123'};
  final _verified = <String>{};

  Future<void> _delay() => Future.delayed(const Duration(seconds: 1));
  String _key(String email) => email.trim().toLowerCase();

  @override
  Future<AppUser> login(String email, String password) async {
    await _delay();
    final key = _key(email);
    final user = _users[key];
    if (user == null || _passwords[key] != password) {
      throw const AuthException('Wrong email or password');
    }
    return user;
  }

  @override
  Future<AppUser> register(String name, String email, String password) async {
    await _delay();
    final key = _key(email);
    if (_users.containsKey(key)) {
      throw const AuthException('This email already has an account');
    }
    _passwords[key] = password;
    return _users[key] = AppUser(name: name.trim(), email: key);
  }

  @override
  Future<void> sendCode(String email) async {
    await _delay();
    if (!_users.containsKey(_key(email))) {
      throw const AuthException('No account found for this email');
    }
    _verified.remove(_key(email));
  }

  @override
  Future<void> verifyCode(String email, String code) async {
    await _delay();
    if (code.trim() != demoCode) {
      throw const AuthException('Wrong code. Try again');
    }
    _verified.add(_key(email));
  }

  @override
  Future<void> resetPassword(String email, String newPassword) async {
    await _delay();
    // ត្រូវផ្ទៀងផ្ទាត់កូដជាមុនសិន
    if (!_verified.remove(_key(email))) {
      throw const AuthException('Verify your code first');
    }
    _passwords[_key(email)] = newPassword;
  }

  @override
  Future<void> logout() => _delay();
}