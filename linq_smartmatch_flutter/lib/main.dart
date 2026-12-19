// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import 'client.dart';
import 'screens/match_screen.dart';
import 'screens/sign_in_screen.dart';

const _demoMode = bool.fromEnvironment(
  'SMARTMATCH_DEMO',
  defaultValue: false,
);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // The public demo uses local rider/matching data and must not wait for the
  // development Serverpod URL from assets/config.json.
  if (!_demoMode) {
    await initializeClient();
  }
  runApp(const LinqApp());
}

class LinqApp extends StatelessWidget {
  const LinqApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF146B58);
    return MaterialApp(
      title: 'LinQ SmartMatch',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.light,
          surface: const Color(0xFFF5F7F3),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F7F3),
        cardTheme: const CardThemeData(
          elevation: 0,
          margin: EdgeInsets.zero,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(22)),
            side: BorderSide(color: Color(0xFFE7EBE5)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF7F9F6),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE1E6DF)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE1E6DF)),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 14,
          ),
        ),
      ),
      home: Scaffold(
        body: SafeArea(
          child: _demoMode
              ? const MatchScreen()
              : SignInScreen(
                  child: MatchScreen(
                    onSignOut: () => client.auth.signOutDevice(),
                  ),
                ),
        ),
      ),
    );
  }
}
