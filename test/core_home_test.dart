import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_project_auth_ui_app/app.dart';
import 'package:mini_project_auth_ui_app/data/models/app_user.dart';
import 'package:mini_project_auth_ui_app/data/repositories/auth_repository.dart';
import 'package:mini_project_auth_ui_app/data/repositories/fake_auth_repository.dart';
import 'package:mini_project_auth_ui_app/screens/home_screen.dart';
import 'package:mini_project_auth_ui_app/state/auth_provider.dart';
import 'package:provider/provider.dart';

class _InstantFakeAuthRepository extends FakeAuthRepository {
  @override
  Future<void> logout() async {}
}

void main() {
  group('AppUser.initials', () {
    test('extracts up to two uppercase initials', () {
      expect(
        const AppUser(name: 'Demo User', email: 'demo@example.com').initials,
        'DU',
      );
      expect(
        const AppUser(name: '  Choub   Khunrithy  ', email: 'a@b.c').initials,
        'CK',
      );
      expect(
        const AppUser(name: 'Choub Khunrithy Extra', email: 'a@b.c').initials,
        'CK',
      );
      expect(
        const AppUser(name: 'Single', email: 'a@b.c').initials,
        'S',
      );
      expect(
        const AppUser(name: '   ', email: 'a@b.c').initials,
        '',
      );
    });

    test('handles Khmer names safely', () {
      expect(
        const AppUser(name: 'ជួប ឃុនឫទ្ធី', email: 'a@b.c').initials,
        'ជួប',
      );
    });
  });

  group('FakeAuthRepository', () {
    late FakeAuthRepository repo;

    setUp(() {
      repo = FakeAuthRepository();
    });

    test('logs in with demo account (case-insensitive email)', () async {
      final user = await repo.login('  DEMO@example.com ', 'Password123');
      expect(user.name, 'Demo User');
      expect(user.email, 'demo@example.com');
    });

    test('throws AuthException on wrong password or unknown email', () async {
      await expectLater(
        repo.login('demo@example.com', 'WrongPass1'),
        throwsA(isA<AuthException>()),
      );
      await expectLater(
        repo.login('unknown@example.com', 'Password123'),
        throwsA(isA<AuthException>()),
      );
    });

    test('registers new user and rejects duplicate email', () async {
      final user = await repo.register(
        'Khunrithy',
        'new@example.com',
        'Pass1234',
      );
      expect(user.name, 'Khunrithy');
      expect(user.email, 'new@example.com');

      await expectLater(
        repo.register('Dup', 'NEW@example.com', 'Pass1234'),
        throwsA(isA<AuthException>()),
      );
    });

    test('password reset flow updates password after code verification', () async {
      await expectLater(
        repo.sendCode('missing@example.com'),
        throwsA(isA<AuthException>()),
      );

      await repo.sendCode('demo@example.com');

      await expectLater(
        repo.verifyCode('demo@example.com', '000000'),
        throwsA(isA<AuthException>()),
      );

      await expectLater(
        repo.resetPassword('demo@example.com', 'NewPass123'),
        throwsA(isA<AuthException>()),
      );

      await repo.verifyCode('demo@example.com', FakeAuthRepository.demoCode);
      await repo.resetPassword('demo@example.com', 'NewPass123');

      await expectLater(
        repo.login('demo@example.com', 'Password123'),
        throwsA(isA<AuthException>()),
      );
      final user = await repo.login('demo@example.com', 'NewPass123');
      expect(user.email, 'demo@example.com');
    });
  });

  group('AuthProvider', () {
    test('updates user and loading state on login and logout', () async {
      final provider = AuthProvider(FakeAuthRepository());
      expect(provider.user, isNull);
      expect(provider.isLoading, isFalse);

      final loginFuture = provider.login('demo@example.com', 'Password123');
      expect(provider.isLoading, isTrue);

      // Concurrent action should be blocked while loading.
      final concurrent = await provider.login('demo@example.com', 'Password123');
      expect(concurrent, 'Please wait');

      final error = await loginFuture;
      expect(error, isNull);
      expect(provider.isLoading, isFalse);
      expect(provider.user?.name, 'Demo User');

      final logoutError = await provider.logout();
      expect(logoutError, isNull);
      expect(provider.user, isNull);
    });

    test('returns error message when repository throws AuthException', () async {
      final provider = AuthProvider(FakeAuthRepository());
      final error = await provider.login('demo@example.com', 'wrong');
      expect(error, 'Wrong email or password');
      expect(provider.user, isNull);
      expect(provider.isLoading, isFalse);
    });
  });

  group('HomeScreen', () {
    testWidgets('displays user initials, name, email and clears stack on logout',
        (tester) async {
      final provider = AuthProvider(_InstantFakeAuthRepository())
        ..user = const AppUser(name: 'Demo User', email: 'demo@example.com');

      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: provider,
          child: MaterialApp(
            initialRoute: Routes.home,
            routes: {
              Routes.login: (_) => const Scaffold(body: Text('Login Placeholder')),
              Routes.home: (_) => const HomeScreen(),
            },
          ),
        ),
      );

      expect(find.text('DU'), findsOneWidget);
      expect(find.text('Hello, Demo User'), findsOneWidget);
      expect(find.text('demo@example.com'), findsOneWidget);

      await tester.tap(find.text('Log out'));
      await tester.pumpAndSettle();

      expect(find.text('Login Placeholder'), findsOneWidget);
      expect(provider.user, isNull);

      // Back navigation should not return to HomeScreen because stack was cleared.
      final navigator = tester.state<NavigatorState>(find.byType(Navigator));
      expect(navigator.canPop(), isFalse);
    });
  });
}
