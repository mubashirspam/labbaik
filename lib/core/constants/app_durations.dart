abstract class AppDurations {
  static const connectTimeout  = Duration(seconds: 30);
  static const receiveTimeout  = Duration(seconds: 30);
  static const debounce        = Duration(milliseconds: 400);
  static const animShort       = Duration(milliseconds: 200);
  static const animMedium      = Duration(milliseconds: 350);
  static const animLong        = Duration(milliseconds: 500);
  static const shimmerCycle    = Duration(milliseconds: 1500);
  static const syncRetryDelay  = Duration(seconds: 10);
  static const tokenRefreshBuf = Duration(minutes: 5);
}
