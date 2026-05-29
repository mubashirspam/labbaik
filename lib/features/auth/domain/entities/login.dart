class Login {
  final String userId;
  final String email;
  final String userType;
  final String token;

  // Optional — may come as empty string from API; stored as null when empty
  final String? firstName;
  final String? lastName;
  final String? phone;
  final String? gender;
  final bool? isReceiveOffers;

  Login({
    required this.userId,
    required this.email,
    required this.userType,
    required this.token,
    this.firstName,
    this.lastName,
    this.phone,
    this.gender,
    this.isReceiveOffers,
  });
}
