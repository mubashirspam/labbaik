import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:labbaik/features/auth/domain/entities/country.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/storage/token_storage.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/entities/update_profile_payload.dart';
import 'profile_state.dart';

class ProfileNotifier extends Notifier<ProfileState> {
  AuthRepository get _authRepository => ref.read(authRepositoryProvider);
  TokenStorage get _tokenStorage => ref.read(tokenStorageProvider);

  TextEditingController? _firstNameCtrl;
  TextEditingController? _lastNameCtrl;
  TextEditingController? _dobCtrl;
  TextEditingController? _phoneCtrl;
  GlobalKey<FormState>? _formKey;

  TextEditingController get firstNameCtrl {
    _firstNameCtrl ??= TextEditingController()
      ..addListener(
        () => state = state.copyWith(firstName: _firstNameCtrl!.text),
      );
    return _firstNameCtrl!;
  }

  TextEditingController get lastNameCtrl {
    _lastNameCtrl ??= TextEditingController()
      ..addListener(
        () => state = state.copyWith(lastName: _lastNameCtrl!.text),
      );
    return _lastNameCtrl!;
  }

  TextEditingController get dobCtrl {
    _dobCtrl ??= TextEditingController()
      ..addListener(() => state = state.copyWith(dob: _dobCtrl!.text));
    return _dobCtrl!;
  }

  TextEditingController get phoneCtrl {
    _phoneCtrl ??= TextEditingController()
      ..addListener(() => state = state.copyWith(phone: _phoneCtrl!.text));
    return _phoneCtrl!;
  }

  GlobalKey<FormState> get formKey {
    _formKey ??= GlobalKey<FormState>();
    return _formKey!;
  }

  @override
  ProfileState build() {
    ref.onDispose(() {
      _firstNameCtrl?.dispose();
      _lastNameCtrl?.dispose();
      _dobCtrl?.dispose();
      _phoneCtrl?.dispose();
    });
    Future.microtask(refreshUser);
    return ProfileState.initial();
  }

  Future<void> refreshUser() async {
    final response = await _authRepository.getCurrentUser();
    if (response.isCompleted && response.data != null) {
      state = state.copyWith(currentUser: response.data);
    } else {
      state = state.copyWith(clearUser: true);
    }
  }

  Future<void> updateProfile(UpdateProfilePayload payload) async {
    state = state.copyWith(profileUpdateResponse: ApiResponse.loading());

    final response = await _authRepository.updateProfile(payload);

    state = state.copyWith(
      currentUser: response.data,
      clearUser: response.isError && response.error?.isUnauthorized == true,
      profileUpdateResponse: response,
    );
  }

  void setDob(String date) {
    dobCtrl.text = date;
  }

  void setGender(String? gender) {
    state = state.copyWith(gender: gender);
  }

  void setReceiveOffers(bool? value) {
    state = state.copyWith(receiveOffers: value ?? false);
  }

  void setLoading(bool loading) {
    state = state.copyWith(isLoading: loading);
  }

  void setCountry(Country country) {
    state = state.copyWith(selectedCountry: country);
  }

  void search(String query) {
    if (query.isEmpty) {
      state = state.copyWith(allCountries: allCountriesData);
    } else {
      state = state.copyWith(
        allCountries: allCountriesData
            .where(
              (country) =>
                  country.name.toLowerCase().contains(query.toLowerCase()) ||
                  country.dialCode.contains(query),
            )
            .toList(),
      );
    }
  }

  Future<void> submit(String email) async {
    if (!(formKey.currentState?.validate() ?? false)) return;

    setLoading(true);

    final userId = await _tokenStorage.getUserId();


    if (userId == null ) {
      setLoading(false);
      return;
    }

    final payload = UpdateProfilePayload(
      userId: userId,
      firstName: state.firstName?.trim() ?? '',
      lastName: state.lastName?.trim() ?? '',
      dob: state.dob ?? '',
      gender: state.gender,
      phone: state.phone?.trim() ?? '',
      isReceiveOffers: state.receiveOffers,
      email: email,
    );

    await updateProfile(payload);

    setLoading(false);
  }
}

final profileNotifierProvider = NotifierProvider<ProfileNotifier, ProfileState>(
  ProfileNotifier.new,
);
