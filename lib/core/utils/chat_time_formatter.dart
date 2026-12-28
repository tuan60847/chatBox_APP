import 'date_formatter.dart';

String formatTime(DateTime date) {
  final d = date.toLocal();
  return '${d.hour.toString().padLeft(2, '0')}:'
      '${d.minute.toString().padLeft(2, '0')}';
}

int _daysAgo(DateTime date) {
  final d = date.toLocal();
  final now = DateTime.now();
  return DateTime.utc(now.year, now.month, now.day)
      .difference(DateTime.utc(d.year, d.month, d.day))
      .inDays;
}

/// Nhãn phân cách ngày trong phòng chat.
String formatDayLabel(DateTime date) => switch (_daysAgo(date)) {
  0 => 'Hôm nay',
  1 => 'Hôm qua',
  _ => formatDate(date),
};

/// Thời gian trên danh sách trò chuyện.
String formatListTime(DateTime? date) {
  if (date == null) return '';
  return _daysAgo(date) == 0 ? formatTime(date) : formatDayLabel(date);
}
