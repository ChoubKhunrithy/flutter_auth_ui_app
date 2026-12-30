import 'package:flutter_test/flutter_test.dart';
import 'package:mini_project_auth_ui_app/app.dart';
import 'package:mini_project_auth_ui_app/data/repositories/fake_auth_repository.dart';
import 'package:mini_project_auth_ui_app/state/auth_provider.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('AuthApp renders LoginScreen on startup',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AuthProvider(FakeAuthRepository()),
        child: const AuthApp(),
      ),
    );

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Log in'), findsOneWidget);
  });
}
