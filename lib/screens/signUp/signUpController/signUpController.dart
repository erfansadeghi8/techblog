// ignore_for_file: avoid_print, prefer_typing_uninitialized_variables

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:techblog/core/network/Dio_cilent.dart';
import 'package:techblog/core/router/app_routes.dart';
import 'package:techblog/core/utils/TimerController.dart';

class Signupcontroller extends GetxController {
  Rx<bool> textIsEmpty = true.obs;

  final formKeyPhoneNumber = GlobalKey<FormState>();
  final formKeyCode = GlobalKey<FormState>();

  final TextEditingController controllerTextPhoneNumber =
      TextEditingController();
  final TextEditingController controllernumberCode = TextEditingController();

  final TimerController timerControoler = Get.put(TimerController());

  final FocusNode phoneNumberFocus = FocusNode();
  final FocusNode codeFocus = FocusNode();

  var stepForm = 1.obs;

  Rx<bool> codeSuccess = false.obs;

  var tempToken = ''.obs;

  RxBool isLoding = false.obs;

  RxString phoneNumberError = "".obs;

  late String token;
  late String messgae;

  // ignore: strict_top_level_inference

  // RegExp emailRegex = RegExp(r'^[\w-\.]+@gmail\.com$');
  @override
  void onInit() {
    super.onInit();
    ever(stepForm, (callback) {
      if (callback == 2) {
        timerControoler.startTimer();
      } else {
        timerControoler.resetTimer();
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    phoneNumberFocus.dispose();
    codeFocus.dispose();
    FocusManager.instance.primaryFocus?.unfocus();
  }

  @override
  void onClose() {
    // پاک کردن کنترلرها هنگام بستن
    controllerTextPhoneNumber.dispose();
    controllernumberCode.dispose();
    timerControoler.resetTimer();
    super.onClose();
  }

  String normalPhoneNUmber(String phoneNumber) {
    String cleaned = phoneNumber.replaceAll(RegExp("r[^d]"), "");

    if (cleaned.startsWith("0")) {
      cleaned = cleaned.substring(1);
    }

    if (cleaned.startsWith("+98")) {
      cleaned = cleaned.substring(2);
    }

    return "+98$cleaned";
  }

  Future<bool> submitPhonenumer() async {
    isLoding.value = true;

    String normalizedPhone = normalPhoneNUmber(controllerTextPhoneNumber.text);
    try {
      final response = await DioCilent().postServer("/signupPhoneNumber", {
        "phoneNumber": normalizedPhone,
      });

      if (response.statusCode == 200) {
        isLoding.value = false;
        print("ارسال شماره  موفقیت آمیز بود :) ");
        tempToken.value = response.data["token"];
        Get.snackbar(
          "موفق",
          "کد تایید برای شما ارسال شد",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green,
        );
        return true;
      } else if (response.statusCode == 401) {
        phoneNumberError.value = "شماره تلفن تکراری میباشد";
        isLoding.value = false;
        Get.snackbar(
          "خطا",
          phoneNumberError.value,
          backgroundColor: Colors.red,
        );

        return false;
      } else {
        isLoding.value = false;
        print("خطا در  ارتباط با سرور ${response.statusCode}");
        Get.snackbar(
          "خطا",
          response.data['message'],
          backgroundColor: const Color.fromARGB(255, 251, 255, 10),
        );
        return false;
      }
    } catch (e) {
      print("ٍError Sendong phoneNumber for Server: $e");
      return false;
    }
  }

  Future<void> sendCOdeNew() async {
    try {
      // ignore: unused_local_variable
      final response = await DioCilent().postServer(
        "/send-verification",
        {},
        options: Options(
          headers: {'Authorization': 'Bearer ${tempToken.value}'},
        ),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        print("ارسال کد مجدد موفقیت آمیز بود ");
        Get.snackbar(
          "موفق",
          "کد مجدد برای شما ارسال شد",
          snackPosition: SnackPosition.TOP,
        );
      } else {
        print("2خطا در  ارتباط با سرور ${response.statusCode}");
        Get.snackbar("خطا", "مشکل در ارتباط با سرور");
      }
    } catch (e) {
      print("ٍError Sendong phoneNumber for Server: $e");
    }
  }

  Future<void> verifyCode() async {
    try {
      // ignore: unused_local_variable
      final response = await DioCilent().postServer(
        "/verifyCode",
        {"code": controllernumberCode.text},
        options: Options(
          headers: {'Authorization': 'Bearer ${tempToken.value}'},
        ),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        if (response.data["success"] == true) {
          final finalToken = response.data["token"];
          print("کد تایید شد");
          print("توکن نهایی: $finalToken");
          Get.snackbar(
            "موفق",
            "کد با موفقیت تایید شد",
            snackPosition: SnackPosition.TOP,
          );
          Get.offAllNamed(
            AppRoutes.sucssecesignuppage,
            arguments: {
              "message": "ثبت نام شما با موفقیت انجام شد",
              "token": finalToken,
            },
          );
        } else {
          Get.snackbar("خطا", response.data["message"]);
        }
      } else if (response.statusCode == 400) {
        print("خطای 400: ${response.data}");
        Get.snackbar(
          "خطا",
          response.data["message"] ?? "اطلاعات ارسالی نامعتبر است",
        );
      } else if (response.statusCode == 401) {
        print("توکن نامعتبر یا منقضی شده");
        Get.snackbar("خطا", "نشست شما منقضی شده است. لطفاً دوباره وارد شوید.");
        // می‌تونی کاربر رو به صفحه لاگین هدایت کنی
      } else {
        print("خطا در ارتباط با سرور: ${response.statusCode}");
        Get.snackbar("خطا", "مشکل در ارتباط با سرور (${response.statusCode})");
      }
    } catch (e) {
      print("Error: $e");
      codeSuccess.value = false;
      Get.snackbar("خطا", "مشکل در تایید کد");
    }
  }
}
