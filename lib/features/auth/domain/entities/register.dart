class Register {
  final String id;
  final String email;
  final String userType;

  // Optional
  final bool? isOtpVerified;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Register({
    required this.id,
    required this.email,
    required this.userType,
    this.isOtpVerified,
    this.createdAt,
    this.updatedAt,
  });
}
