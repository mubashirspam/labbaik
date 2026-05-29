import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_response.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/entities/entities.dart';

class RegisterFormState {
  final String email;
  final String password;
  final bool obscurePassword;
  final bool isAgreed;
  final ApiResponse<Register> registerResponse;

  RegisterFormState({
    this.email = '',
    this.password = '',
    this.obscurePassword = true,
    this.isAgreed = false,
    ApiResponse<Register>? registerResponse,
  }) : registerResponse = registerResponse ?? ApiResponse.initial();

  RegisterFormState copyWith({
    String? email,
    String? password,
    bool? obscurePassword,
    bool? isAgreed,
    ApiResponse<Register>? registerResponse,
  }) {
    return RegisterFormState(
      email: email ?? this.email,
      password: password ?? this.password,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      isAgreed: isAgreed ?? this.isAgreed,
      registerResponse: registerResponse ?? this.registerResponse,
    );
  }

  bool get canSubmit => email.isNotEmpty && password.isNotEmpty;
}

class RegisterFormNotifier extends Notifier<RegisterFormState> {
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
  RegisterFormState build() {
    ref.onDispose(() {
      _emailController?.dispose();
      _passwordController?.dispose();
    });
    return RegisterFormState();
  }

  void togglePasswordVisibility() {
    state = state.copyWith(obscurePassword: !state.obscurePassword);
  }

  void toggleAgreementCheckBox(bool? value) {
    state = state.copyWith(isAgreed: value);
  }

  void reset() {
    _emailController?.clear();
    _passwordController?.clear();
    state = RegisterFormState();
  }

  Future<void> register({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(registerResponse: ApiResponse.loading());

    final response = await ref.read(authRepositoryProvider).register(
      email: email,
      password: password,
    );

    state = state.copyWith(registerResponse: response);
  }
}

final registerFormProvider =
    NotifierProvider<RegisterFormNotifier, RegisterFormState>(
      RegisterFormNotifier.new,
    );
