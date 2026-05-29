import 'package:labbaik/features/auth/domain/entities/register.dart';

class RegisterModel {
  final String? message;
  final int? statuscode;
  final bool? success;
  final RegisterResponses? responses;

  RegisterModel({this.message, this.statuscode, this.success, this.responses});

  factory RegisterModel.fromJson(Map<String, dynamic> json) => RegisterModel(
    message: json['message'] as String?,
    statuscode: json['statuscode'] as int?,
    success: json['success'] as bool?,
    responses: json['responses'] == null
        ? null
        : RegisterResponses.fromJson(json['responses'] as Map<String, dynamic>),
  );
}

class RegisterResponses {
  final String? id;
  final String? email;
  final String? userType;
  final bool? isOtpVerified;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  RegisterResponses({
    this.id,
    this.email,
    this.userType,
    this.isOtpVerified,
    this.createdAt,
    this.updatedAt,
  });

  factory RegisterResponses.fromJson(Map<String, dynamic> json) =>
      RegisterResponses(
        id: json['_id'] as String?,
        email: json['email'] as String?,
        userType: json['user_type'] as String?,
        isOtpVerified: json['is_otp_verified'] as bool?,
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.tryParse(json['createdAt'] as String),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.tryParse(json['updatedAt'] as String),
      );

  Register toEntity() {
    _requireField(id, '_id');
    _requireField(email, 'email');
    _requireField(userType, 'user_type');

    return Register(
      id: id!.trim(),
      email: email!.trim(),
      userType: userType!.trim(),
      isOtpVerified: isOtpVerified,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  static void _requireField(String? value, String field) {
    if (value == null || value.trim().isEmpty) {
      throw Exception('Missing required register field: $field');
    }
  }
}
