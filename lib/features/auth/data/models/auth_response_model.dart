import '../../domain/entities/auth_tokens.dart';
import '../../domain/entities/user.dart';
import 'user_model.dart';

class AuthResponseModel {
  final UserModel user;
  final AuthTokens tokens;

  const AuthResponseModel({
    required this.user,
    required this.tokens,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>? ?? {}),
      tokens: AuthTokens.fromJson(json['tokens'] as Map<String, dynamic>? ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user.toJson(),
      'tokens': tokens.toJson(),
    };
  }

  (User, AuthTokens) toEntities() {
    return (user.toEntity(), tokens);
  }
}
