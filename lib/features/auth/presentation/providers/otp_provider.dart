import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
