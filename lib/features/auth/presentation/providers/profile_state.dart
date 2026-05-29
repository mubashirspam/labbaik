import 'package:labbaik/features/auth/domain/entities/country.dart';

import '../../../../core/network/api_response.dart';
import '../../domain/entities/entities.dart';

class ProfileState {
  final User? currentUser;
  final ApiResponse<User> profileUpdateResponse;
  final String? firstName;
  final String? lastName;
  final String? dob;
  final String? phone;
  final String? gender;
  final bool receiveOffers;
  final bool isLoading;


  final Country selectedCountry;
  final List<Country>? allCountries;

  const ProfileState({
    this.currentUser,
    required this.profileUpdateResponse,
    this.firstName,
    this.lastName,
    this.dob,
    this.phone,
    this.gender,
    required this.receiveOffers,
    required this.isLoading,
    required this.selectedCountry,
    this.allCountries,
  });

  factory ProfileState.initial() {
    return ProfileState(
      currentUser: null,
      profileUpdateResponse: ApiResponse.initial(),
      firstName: '',
      lastName: '',
      dob: '',
      phone: '',
      gender: null,
      receiveOffers: false,
      isLoading: false,
      selectedCountry: Country(name: 'Oman', code: 'OM', dialCode: '+968', flag: '\u{1F1F4}\u{1F1F2}'),
      allCountries: allCountriesData,
    );
  }

  ProfileState copyWith({
    User? currentUser,
    bool clearUser = false,
    ApiResponse<User>? profileUpdateResponse,
    String? firstName,
    String? lastName,
    String? dob,
    String? phone,
    String? gender,
    bool? receiveOffers,
    bool? isLoading,
    Country? selectedCountry,
    List<Country>? allCountries,
  }) {
    return ProfileState(
      currentUser: clearUser ? null : (currentUser ?? this.currentUser),
      profileUpdateResponse:
          profileUpdateResponse ?? this.profileUpdateResponse,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      dob: dob ?? this.dob,
      phone: phone ?? this.phone,
      gender: gender ?? this.gender,
      receiveOffers: receiveOffers ?? this.receiveOffers,
      isLoading: isLoading ?? this.isLoading,
      selectedCountry: selectedCountry ?? this.selectedCountry,
      allCountries: allCountries ?? this.allCountries,
    );
  }
}
