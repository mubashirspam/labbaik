class UpdateProfilePayload {
  final String userId;
  final String firstName;
  final String lastName;
  final String dob;
  final String? gender;
  final String phone;
  final bool isReceiveOffers;
  final String email;

  const UpdateProfilePayload({
    required this.userId,
    required this.firstName,
    required this.lastName,
    required this.dob,
     this.gender,
    required this.phone,
    required this.isReceiveOffers,
    required this.email,
  });
}
