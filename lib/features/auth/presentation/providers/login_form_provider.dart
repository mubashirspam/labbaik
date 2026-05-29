import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/storage/token_storage.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/entities/entities.dart';
import 'auth_provider.dart';

class LoginFormState {
  final String email;
  final String password;
  final bool obscurePassword;
  final bool rememberMe;
  final ApiResponse<Login> loginResponse;

  LoginFormState({
    this.email = '',
    this.password = '',
    this.obscurePassword = true,
    this.rememberMe = false,
    ApiResponse<Login>? loginResponse,
  }) : loginResponse = loginResponse ?? ApiResponse.initial();

  LoginFormState copyWith({
    String? email,
    String? password,
    bool? obscurePassword,
    bool? rememberMe,
    ApiResponse<Login>? loginResponse,
  }) {
    return LoginFormState(
      email: email ?? this.email,
      password: password ?? this.password,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      rememberMe: rememberMe ?? this.rememberMe,
      loginResponse: loginResponse ?? this.loginResponse,
    );
  }

  bool get canSubmit => email.isNotEmpty && password.isNotEmpty;
}

class LoginFormNotifier extends Notifier<LoginFormState> {
  TextEditingController? _emailController;
  TextEditingController? _passwordController;
  GlobalKey<FormState>? _formKey;

  TextEditingController get emailController {
    _emailController ??= TextEditingController()
      ..addListener(
        () => state = state.copyWith(email: _emailController!.text),
      );
    return _emailController!;
  }

  TextEditingController get passwordController {
    _passwordController ??= TextEditingController()
      ..addListener(
        () => state = state.copyWith(password: _passwordController!.text),
      );
    return _passwordController!;
  }

  GlobalKey<FormState> get formKey {
    _formKey ??= GlobalKey<FormState>();
    return _formKey!;
  }

  @override
  LoginFormState build() {
    ref.onDispose(() {
      _emailController?.dispose();
      _passwordController?.dispose();
    });
    return LoginFormState();
  }

  void togglePasswordVisibility() {
    state = state.copyWith(obscurePassword: !state.obscurePassword);
  }

  void toggleRememberMe() {
    state = state.copyWith(rememberMe: !state.rememberMe);
  }

  void loadCredentials(String email, String password) {
    emailController.text = email;
    passwordController.text = password;
    state = state.copyWith(email: email, password: password, rememberMe: true);
  }

  void reset() {
    emailController.clear();
    passwordController.clear();
    state = LoginFormState();
  }

  Future<void> login({
    required String email,
    required String password,
    bool rememberMe = false,
  }) async {
    state = state.copyWith(loginResponse: ApiResponse.loading());

    final response = await ref.read(authRepositoryProvider).login(
      email: email,
      password: password,
    );

    if (response.isCompleted && response.data != null) {
      final tokenStorage = ref.read(tokenStorageProvider);
      if (rememberMe) {
        await tokenStorage.saveRememberMe(email, password);
      } else {
        await tokenStorage.deleteRememberMe();
      }
      ref.read(authNotifierProvider.notifier).setLoggedIn(true);
      state = state.copyWith(loginResponse: response, rememberMe: rememberMe);
    } else {
      state = state.copyWith(loginResponse: response);
    }
  }
}

final loginFormProvider = NotifierProvider<LoginFormNotifier, LoginFormState>(
  LoginFormNotifier.new,
);
