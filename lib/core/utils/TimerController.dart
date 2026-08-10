import 'dart:async';
import 'package:get/get.dart'; // get_x را به get تغییر دادم چون پکیج اصلی همین است

class TimerController extends GetxController {
  final RxInt initialSeconds = 60.obs;

  final RxInt secondsRemaining = 60.obs;
  final RxBool isTimerRunning = false.obs;

  Timer? timer; // بهتر است تایمر private باشد

  void startTimer() {
    // اگر تایمر در حال اجراست، کاری نکن
    if (isTimerRunning.value) return;

    isTimerRunning.value = true;

    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (secondsRemaining.value == 0) {
        // وقتی زمان صفر شد، تایمر را متوقف کن
        stopTimer();
        // می‌توانید اینجا رویداد دیگری را صدا بزنید یا وضعیت را تغییر دهید
        // نمایش اسنک‌بار را به جایی منتقل کنید که این تابع صدا زده می‌شود
        Get.snackbar(
          "تایمر شما به پایان رسید",
          "پایان زمان",
        ); // یا هر پیام دیگری
      } else {
        secondsRemaining.value--;
      }
    });
  }

  void stopTimer() {
    isTimerRunning.value = false;
    timer?.cancel(); // استفاده از _timer
    timer = null; // بهتر است تایمر را null کنیم بعد از کنسل شدن
  }

  // نام تابع اصلاح شد
  void resetTimer() {
    stopTimer(); // ابتدا متوقف کن
    secondsRemaining.value =
        initialSeconds.value; // زمان را به مقدار اولیه برگردان
  }

  // نام تابع اصلاح شد و از $ استفاده شد
  String formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, "0");
    final secs = (seconds % 60).toString().padLeft(2, "0");
    return '$minutes:$secs';
  }

  void reSendCode() {
    resetTimer();
    startTimer();
  }

  @override
  void onClose() {
    // هنگام بستن صفحه، تایمر را لغو کن
    timer?.cancel();
    super.onClose();
  }
}
