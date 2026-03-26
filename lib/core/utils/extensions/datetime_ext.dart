import 'package:intl/intl.dart';

extension DateTimeExt on DateTime {
  String get formatted => DateFormat('dd MMM yyyy').format(this);
  String get formattedWithTime => DateFormat('dd MMM yyyy, HH:mm').format(this);
  String get isoDate => DateFormat('yyyy-MM-dd').format(this);
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }
  bool get isPast => isBefore(DateTime.now());
}

extension NullableDateTimeExt on DateTime? {
  String get formattedOrEmpty =>
      this == null ? '—' : DateFormat('dd MMM yyyy').format(this!);
}
