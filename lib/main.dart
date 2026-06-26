import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'features/splash/splash_screen.dart';
import 'features/auth/login_screen.dart';
import 'features/home/home_screen.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Primly',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Poppins',
      ),
      home: const AppWrapper(),
    );
  }
}

class AppWrapper extends ConsumerStatefulWidget {
  const AppWrapper({super.key});

  @override
  ConsumerState<AppWrapper> createState() => _AppWrapperState();
}

class _AppWrapperState extends ConsumerState<AppWrapper> {
  bool _showLogin = false;
  bool _showHome = false;

  void _onSplashComplete() {
    setState(() {
      _showLogin = true;
    });
  }

  void _onLoginSuccess() {
    setState(() {
      _showHome = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_showHome) {
      return const HomeScreen();
    }
    
    if (_showLogin) {
      return LoginScreen(
        onLoginSuccess: _onLoginSuccess,
      );
    }

    return SplashScreen(
      onNavigateToLogin: _onSplashComplete,
    );
  }
}