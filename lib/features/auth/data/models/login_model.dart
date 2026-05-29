import 'package:labbaik/features/auth/domain/entities/login.dart';

class LoginModel {
  final String? message;
  final int? statuscode;
  final bool? success;
  final LoginResponses? responses;

  LoginModel({this.message, this.statuscode, this.success, this.responses});

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
    message: json['message'] as String?,
    statuscode: json['statuscode'] as int?,
    success: json['success'] as bool?,
    responses: json['responses'] == null
        ? null
        : LoginResponses.fromJson(json['responses'] as Map<String, dynamic>),
  );
}

class LoginResponses {
  final String? userId;
  final String? email;
  final String? userType;
  final String? token;
  final String? firstName;
  final String? lastName;
  final String? phone;
  final String? gender;
  final String? isReceiveOffers;

  LoginResponses({
    this.userId,
    this.email,
    this.userType,
    this.token,
    this.firstName,
    this.lastName,
    this.phone,
    this.gender,
    this.isReceiveOffers,
  });

  factory LoginResponses.fromJson(Map<String, dynamic> json) => LoginResponses(
    userId: json['user_id'] as String?,
    email: json['email'] as String?,
    userType: json['user_type'] as String?,
    token: json['token'] as String?,
    firstName: json['first_name'] as String?,
    lastName: json['last_name'] as String?,
    phone: json['phone'] as String?,
    gender: json['gender'] as String?,
    isReceiveOffers: json['is_receive_offers'] as String?,
  );

  Login toEntity() {
    _requireField(userId, 'user_id');
    _requireField(email, 'email');
    _requireField(userType, 'user_type');
    _requireField(token, 'token');

    return Login(
      userId: userId!.trim(),
      email: email!.trim(),
      userType: userType!.trim(),
      token: token!.trim(),
      firstName: _optional(firstName),
      lastName: _optional(lastName),
      phone: _optional(phone),
      gender: _optional(gender),
      isReceiveOffers: isReceiveOffers == null ? null : isReceiveOffers == 'true',
    );
  }


  static void _requireField(String? value, String field) {
    if (value == null || value.trim().isEmpty) {
      throw Exception('Missing required login field: $field');
    }
  }

  static String? _optional(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    return value.trim();
  }
}
