import 'package:labbaik/features/auth/domain/entities/user.dart';

class UserModel {
  String? message;
  int? statuscode;
  bool? success;
  UserResponses? responses;

  UserModel({this.message, this.statuscode, this.success, this.responses});

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    message: json["message"],
    statuscode: json["statuscode"],
    success: json["success"],
    responses: json["responses"] == null
        ? null
        : UserResponses.fromJson(json["responses"]),
  );
}

class UserResponses {
  String? id;
  String? firstName;
  String? lastName;
  String? dob;
  String? password;
  String? gender;
  String? userType;
  bool? isOtpVerified;
  String? email;
  String? phone;
  String? profileImage;
  String? lat;
  String? lng;
  bool? profileVerifiedByAdmin;
  bool? isActive;
  dynamic lastActive;
  List<dynamic>? favourites;
  dynamic category;
  String? uid;
  String? state;
  String? city;
  String? pincode;
  bool? isReceiveOffers;
  List<dynamic>? addresses;
  List<dynamic>? rating;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  UserResponses({
    this.id,
    this.firstName,
    this.lastName,
    this.dob,
    this.password,
    this.gender,
    this.userType,
    this.isOtpVerified,
    this.email,
    this.phone,
    this.profileImage,
    this.lat,
    this.lng,
    this.profileVerifiedByAdmin,
    this.isActive,
    this.lastActive,
    this.favourites,
    this.category,
    this.uid,
    this.state,
    this.city,
    this.pincode,
    this.isReceiveOffers,
    this.addresses,
    this.rating,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory UserResponses.fromJson(Map<String, dynamic> json) => UserResponses(
    id: json["_id"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    dob: json["dob"],
    password: json["password"],
    gender: json["gender"],
    userType: json["user_type"],
    isOtpVerified: json["is_otp_verified"],
    email: json["email"],
    phone: json["phone"],
    profileImage: json["profile_image"],
    lat: json["lat"],
    lng: json["lng"],
    profileVerifiedByAdmin: json["profile_verified_by_admin"],
    isActive: json["isActive"],
    lastActive: json["lastActive"],
    favourites: json["favourites"] == null
        ? []
        : List<dynamic>.from(json["favourites"]!.map((x) => x)),
    category: json["category"],
    uid: json["uid"],
    state: json["state"],
    city: json["city"],
    pincode: json["pincode"],
    isReceiveOffers: json["is_receive_offers"],
    addresses: json["addresses"] == null
        ? []
        : List<dynamic>.from(json["addresses"]!.map((x) => x)),
    rating: json["rating"] == null
        ? []
        : List<dynamic>.from(json["rating"]!.map((x) => x)),
    createdAt: json["createdAt"] == null
        ? null
        : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null
        ? null
        : DateTime.parse(json["updatedAt"]),
    v: json["__v"],
  );

  User toEntity() {
    _requireField(id, 'id');
    _requireField(email, 'email');

    return User(
      id: id!.trim(),
      email: email!.trim(),
      firstName: firstName,
      lastName: lastName,
      phone: phone,
      avatar: null,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  static void _requireField(String? value, String field) {
    if (value == null || value.trim().isEmpty) {
      throw Exception('Missing required login field: $field');
    }
  }
}
