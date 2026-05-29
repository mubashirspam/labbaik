import '../../domain/entities/update_profile_payload.dart';

class UpdateProfileRequestModel extends UpdateProfilePayload {
  const UpdateProfileRequestModel({
    required super.userId,
    required super.firstName,
    required super.lastName,
    required super.dob,
    required super.gender,
    required super.phone,
    required super.isReceiveOffers,
    required super.email,
  });

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'first_name': firstName,
      'last_name': lastName,
      'dob': dob,
      'gender': gender,
      'phone': phone,
      'is_receive_offers': isReceiveOffers,
      'email': email,
    };
  }
}
