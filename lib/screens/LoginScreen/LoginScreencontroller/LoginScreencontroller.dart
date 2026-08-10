// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:techblog/core/network/Dio_cilent.dart';
import 'package:techblog/core/Storage/storageService.dart';
import 'package:techblog/core/router/app_routes.dart';

class Loginscreencontroller extends GetxController {
  final formLogin = GlobalKey<FormState>();
  final TextEditingController cotrollerEmail = TextEditingController();
  final TextEditingController controllerPassword = TextEditingController();
  RxBool isLogin = false.obs;

  final FocusNode emailFocus = FocusNode();
  final FocusNode passwordFocus = FocusNode();

  late String token;

  final storage = StorageService();
  RxString passwordError = "".obs;
  RxBool hascappercas = false.obs;
  RxBool hasNumber = false.obs;
  RxBool hasSymbol = false.obs;
  bool? showError;
  RxBool isLookPassword = true.obs;

  @override
  void dispose() {
    super.dispose();
    emailFocus.dispose();
    passwordFocus.dispose();
    FocusManager.instance.primaryFocus?.unfocus();
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return "لطفا ایمیل خود را وارد کنید";
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (value.length > 254) {
      return "ایمیل طولانی است";
    }

    if (!emailRegex.hasMatch(value)) {
      return "ایمیل معتبر نیست (مثال: name@domain.com)";
    }

    return null;
  }

  void validatepassword(String? value) {
    if (value == null || value.isEmpty) {
      hascappercas.value = false;
      hasNumber.value = false;
      hasSymbol.value = false;
      passwordError.value = "لطفا رمز خود را وارد کنید ";
      return;
    }
    hascappercas.value = value.contains(RegExp(r"[A-Z]"));
    hasNumber.value = value.contains(RegExp(r"[0-9]"));
    hasSymbol.value = value.contains(RegExp(r"[._%+*-]"));

    if (!hascappercas.value) {
      passwordError.value = "باید از حروف بزرگ استفاده کنید ";
    } else if (!hasNumber.value) {
      passwordError.value = "باید از اعداد استفاده کنید";
    } else if (!hasSymbol.value) {
      passwordError.value = "باید از علامت هایی مثل ._%*+- استفاده کنید ";
    } else {
      passwordError.value = "";
    }
  }

  String? validatorFinal(String? value) {
    validatepassword(value);
    return passwordError.value.isEmpty ? null : passwordError.value;
  }

  List listFormLogin = [];

  void funListFormLoginAdd() {
    listFormLogin = [cotrollerEmail.value.text, controllerPassword.value.text];
  }

  Future<void> postFormListLoginFun() async {
    try {
      // ignore: unused_local_variable
      final response = await DioCilent().postServer("/postLoginForm", {
        "formLogin": listFormLogin,
      });

      if (response.statusCode == 200) {
        print("Success Post Login Form");
        Get.snackbar(
          "موفق",
          "با موفقیت فرم ارسال شد ",
          backgroundColor: Colors.lightGreenAccent,
          snackPosition: SnackPosition.TOP,
        );
        isLogin.value = true;

        token = response.data["token"];

        storage.saveToken(token);
        Get.offAllNamed(AppRoutes.mainscreen);
      } else if (response.statusCode == 401) {
        print("error to information  geting ");
        Get.snackbar(
          "خطا",
          response.data["message"],
          backgroundColor: Colors.redAccent,
        );
      } else if (response.statusCode == 403) {
        print("Not find to email");
        Get.snackbar(
          "موجود نبودن اطلاعات ",
          response.data["message"],
          backgroundColor: Colors.amber,
        );
      } else if (response.statusCode == 404) {
        print("The Password is incorrect");
        Get.snackbar(
          "نادارست بودن پسورد ",
          response.data["message"],
          backgroundColor: Colors.orangeAccent,
        );
      }
    } catch (e) {
      print("Error : $e");
      Get.snackbar(
        "خطا",
        "ارتباط با سرور قطع شده است ",
        backgroundColor: Colors.redAccent,
        snackPosition: SnackPosition.TOP,
      );
      isLogin.value = false;
    }
  }
}
