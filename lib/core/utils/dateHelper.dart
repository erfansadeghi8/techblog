// ignore_for_file: file_names

String timeAgo(DateTime date) {
  final diff = DateTime.now().difference(date);

  if (diff.inDays >= 365) {
    return "${(diff.inDays / 365).floor()} سال پیش";
  } else if (diff.inDays >= 30) {
    return "${(diff.inDays / 30).floor()} ماه پیش";
  } else if (diff.inDays > 0) {
    return "${diff.inDays} روز پیش";
  } else if (diff.inHours > 0) {
    return "${diff.inHours} ساعت پیش";
  } else if (diff.inMinutes > 0) {
    return "${diff.inMinutes} دقیقه پیش";
  } else {
    return "لحظه‌ای پیش";
  }
}
