// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// import 'app.dart';
// import 'data/models/app_user.dart';
// import 'data/repositories/fake_auth_repository.dart';
// import 'screens/home_screen.dart';
// import 'screens/login_screen.dart';
// import 'state/auth_provider.dart';

// void main() {
//   final provider = AuthProvider(FakeAuthRepository())
//     ..user = const AppUser(name: 'Demo User', email: 'demo@example.com');

//   runApp(
//     ChangeNotifierProvider.value(
//       value: provider,
//       child: MaterialApp(
//         title: 'HomeScreen Preview',
//         debugShowCheckedModeBanner: false,
//         initialRoute: Routes.home,
//         routes: {
//           Routes.login: (_) => const LoginScreen(),
//           Routes.home: (_) => const HomeScreen(),
//         },
//       ),
//     ),
//   );
// }
