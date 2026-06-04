import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_response.dart';
import '../../data/repositories/auth_repository_impl.dart';
import 'auth_provider.dart';

/// Countdown timer for OTP resend. State is the remaining seconds.
/// Auto-disposed when OTP screen is popped.
class OtpTimerNotifier extends Notifier<int> {
  static const int _initialSeconds = 60;
  Timer? _timer;

  @override
  int build() {
    ref.onDispose(() => _timer?.cancel());
    _startTimer(_initialSeconds);
    return _initialSeconds;
  }

  bool get canResend => state == 0;

  void start() => _startTimer(_initialSeconds);

  void reset() => _startTimer(_initialSeconds);

  void _startTimer(int seconds) {
    _timer?.cancel();
    state = seconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (state > 0) {
        state--;
      } else {
        _timer?.cancel();
      }
    });
  }
}

/// Auto-disposed so timer cleans up when OTP screen is popped.
final otpTimerProvider =
    NotifierProvider.autoDispose<OtpTimerNotifier, int>(OtpTimerNotifier.new);

// ── OTP verification state ──────────────────────────────────────────────────

class OtpState {
  final String otp;
  final String email;
  final String flow;
  final String userId;
  final ApiResponse<bool> verifyResponse;
  final ApiResponse<void> resendResponse;

  OtpState({
    this.otp = '',
    this.email = '',
    this.flow = 'verify',
    this.userId = '',
    ApiResponse<bool>? verifyResponse,
    ApiResponse<void>? resendResponse,
  })  : verifyResponse = verifyResponse ?? ApiResponse.initial(),
        resendResponse = resendResponse ?? ApiResponse.initial();

  OtpState copyWith({
    String? otp,
    String? email,
    String? flow,
    String? userId,
    ApiResponse<bool>? verifyResponse,
    ApiResponse<void>? resendResponse,
  }) {
    return OtpState(
      otp: otp ?? this.otp,
      email: email ?? this.email,
      flow: flow ?? this.flow,
      userId: userId ?? this.userId,
      verifyResponse: verifyResponse ?? this.verifyResponse,
      resendResponse: resendResponse ?? this.resendResponse,
    );
  }

  bool get canVerify => otp.length == 4;
}

class OtpNotifier extends Notifier<OtpState> {
  @override
  OtpState build() => OtpState();

  void init(String email, String flow, {String userId = ''}) {
    state = state.copyWith(email: email, flow: flow, userId: userId);
  }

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

    if (state.flow == 'forgot') {
      final response = await ref
          .read(authNotifierProvider.notifier)
          .forgotPassword(state.email);
      state = state.copyWith(
        resendResponse: ApiResponse.completed(null),
        userId: response.data ?? state.userId,
      );
      if (response.isError) {
        state = state.copyWith(
          resendResponse: ApiResponse.error(response.error!),
        );
      }
    } else {
      final response = await ref
          .read(authRepositoryProvider)
          .resendVerificationEmail();
      state = state.copyWith(resendResponse: response);
    }
  }
}

final otpProvider = NotifierProvider<OtpNotifier, OtpState>(
  OtpNotifier.new,
);
