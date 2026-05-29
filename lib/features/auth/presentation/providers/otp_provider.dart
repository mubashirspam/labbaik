import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_response.dart';
import '../../data/repositories/auth_repository_impl.dart';
import 'auth_provider.dart';

/// Manages the OTP resend countdown timer.
/// Lives in the OTP screen and is auto-disposed when the screen is popped.
class OtpTimerNotifier extends ChangeNotifier {
  static const int _initialSeconds = 60;

  Timer? _timer;
  int _seconds = _initialSeconds;

  int get seconds => _seconds;
  bool get canResend => _seconds == 0;

  void start() {
    _timer?.cancel();
    _seconds = _initialSeconds;
    notifyListeners();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_seconds > 0) {
        _seconds--;
        notifyListeners();
      } else {
        _timer?.cancel();
      }
    });
  }

  void reset() => start();

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

/// Auto-disposed so timer cleans up when OTP screen is popped.
final otpTimerProvider = Provider.autoDispose<OtpTimerNotifier>((ref) {
  final notifier = OtpTimerNotifier();
  notifier.start();
  ref.onDispose(notifier.dispose);
  return notifier;
});

// ── OTP verification state ──────────────────────────────────────────────────

class OtpState {
  final String otp;
  final ApiResponse<bool> verifyResponse;
  final ApiResponse<void> resendResponse;

  OtpState({
    this.otp = '',
    ApiResponse<bool>? verifyResponse,
    ApiResponse<void>? resendResponse,
  })  : verifyResponse = verifyResponse ?? ApiResponse.initial(),
        resendResponse = resendResponse ?? ApiResponse.initial();

  OtpState copyWith({
    String? otp,
    ApiResponse<bool>? verifyResponse,
    ApiResponse<void>? resendResponse,
  }) {
    return OtpState(
      otp: otp ?? this.otp,
      verifyResponse: verifyResponse ?? this.verifyResponse,
      resendResponse: resendResponse ?? this.resendResponse,
    );
  }

  bool get canVerify => otp.length == 4;
}

class OtpNotifier extends Notifier<OtpState> {
  @override
  OtpState build() => OtpState();

  void setOtp(String value) {
    state = state.copyWith(otp: value);
  }

  Future<void> verify() async {
    if (!state.canVerify) return;
    state = state.copyWith(verifyResponse: ApiResponse.loading());

    final response = await ref
        .read(authRepositoryProvider)
        .verifyEmail(state.otp);

    if (response.isCompleted && response.data == true) {
      ref.read(authNotifierProvider.notifier);
    }

    state = state.copyWith(verifyResponse: response);
  }

  Future<void> resend() async {
    state = state.copyWith(resendResponse: ApiResponse.loading());
    final response =
        await ref.read(authRepositoryProvider).resendVerificationEmail();
    state = state.copyWith(resendResponse: response);
  }
}

final otpProvider = NotifierProvider<OtpNotifier, OtpState>(
  OtpNotifier.new,
);
