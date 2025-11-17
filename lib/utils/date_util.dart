class DateUtil {
  DateUtil._();

  /// 格式化日期为 yyyy-MM-dd
  static String formatDate(DateTime date) {
    return '${date.year}-${_twoDigits(date.month)}-${_twoDigits(date.day)}';
  }

  /// 格式化时间为 HH:mm:ss
  static String formatTime(DateTime date) {
    return '${_twoDigits(date.hour)}:${_twoDigits(date.minute)}:${_twoDigits(date.second)}';
  }

  /// 格式化日期时间为 yyyy-MM-dd HH:mm:ss
  static String formatDateTime(DateTime date) {
    return '${formatDate(date)} ${formatTime(date)}';
  }

  static String _twoDigits(int n) {
    return n.toString().padLeft(2, '0');
  }
}
