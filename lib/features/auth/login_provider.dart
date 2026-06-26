import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginState {
  final bool isLoading;
  final String email;
  final String password;
  final bool isEmailValid;
  final bool isPasswordValid;
  final String? errorMessage;

  const LoginState({
    this.isLoading = false,
    this.email = '',
    this.password = '',
    this.isEmailValid = true,
    this.isPasswordValid = true,
    this.errorMessage,
  });

  LoginState copyWith({
    bool? isLoading,
    String? email,
    String? password,
    bool? isEmailValid,
    bool? isPasswordValid,
    String? errorMessage,
  }) {
    return LoginState(
      isLoading: isLoading ?? this.isLoading,
      email: email ?? this.email,
      password: password ?? this.password,
      isEmailValid: isEmailValid ?? this.isEmailValid,
      isPasswordValid: isPasswordValid ?? this.isPasswordValid,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class LoginProvider extends StateNotifier<LoginState> {
  final VoidCallback? _onLoginSuccess;

  LoginProvider({this._onLoginSuccess}) 
      : super(const LoginState());

  void updateEmail(String value) {
    state = state.copyWith(email: value, isEmailValid: _isValidEmail(value));
  }

  void updatePassword(String value) {
    state = state.copyWith(password: value, isPasswordValid: value.length >= 6);
  }

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    return emailRegex.hasMatch(email);
  }

  Future<void> login() async {
    if (!state.isEmailValid || !state.isPasswordValid) {
      state = state.copyWith(errorMessage: 'Please fix the errors above.');
      return;
    }

    state = state.copyWith(isLoading: true, errorMessage: null);

    // ✅ Simulate a 3-second network request
    await Future.delayed(const Duration(seconds: 3));

    // Mock authentication (Any credentials work for this assessment)
    if (state.email.isNotEmpty && state.password.isNotEmpty) {
      state = state.copyWith(isLoading: false);
      
      // ✅ Trigger navigation to Home
      if (_onLoginSuccess != null) {
        _onLoginSuccess();
      }
    } else {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Please enter both email and password.',
      );
    }
  }
}

// 
final loginProvider = StateNotifierProvider.family<LoginProvider, LoginState, VoidCallback>((ref, onLoginSuccess) {
  return LoginProvider(onLoginSuccess: onLoginSuccess);
});