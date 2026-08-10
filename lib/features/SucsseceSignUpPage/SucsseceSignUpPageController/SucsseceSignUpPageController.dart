// ignore_for_file: avoid_print

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:techblog/core/network/Dio_cilent.dart';
import 'package:techblog/core/Storage/storageService.dart';
import 'package:techblog/core/router/app_routes.dart';

class SucsseceSignUpPageController extends GetxController {
  final formSignUp = GlobalKey<FormState>();
  final TextEditingController controllerTextName = TextEditingController();
  final TextEditingController controllerTextFamily = TextEditingController();
  final TextEditingController controllerTextEmail = TextEditingController();
  final TextEditingController controllerTextPassword = TextEditingController();
  final storage = StorageService();

  final Rx<TextAlign> fiedlTextAlignName = TextAlign.right.obs;
  final Rx<TextDirection> fiedlTextDirectionName = TextDirection.rtl.obs;
  final Rx<TextAlign> fiedlTextAlignFamily = TextAlign.right.obs;
  final Rx<TextDirection> fiedlTextDirectionFamily = TextDirection.rtl.obs;
  final Rx<TextAlign> fiedlTextAlignEmail = TextAlign.right.obs;
  final Rx<TextDirection> fiedlTextDirectionEmail = TextDirection.rtl.obs;
  final Rx<TextAlign> fiedlTextAlignPassword = TextAlign.right.obs;
  final Rx<TextDirection> fiedlTextDirectionPassword = TextDirection.rtl.obs;
  final listdatafild = [].obs;

  final FocusNode nameFocus = FocusNode();
  final FocusNode familyFocus = FocusNode();
  final FocusNode emailFocus = FocusNode();
  final FocusNode passwordFocus = FocusNode();

  RxString passwordError = "".obs;
  RxBool hascappercas = false.obs;
  RxBool hasNumber = false.obs;
  RxBool hasSymbol = false.obs;
  bool? showError;

  RxBool isLoding = false.obs;
  RxBool isLookPassword = true.obs;

  @override
  void dispose() {
    super.dispose();
    nameFocus.dispose();
    familyFocus.dispose();
    emailFocus.dispose();
    passwordFocus.dispose();
    FocusManager.instance.primaryFocus?.unfocus();
  }

  void onValueChangedName(String query) {
    if (query.isNotEmpty) {
      if (query.contains(RegExp(r"[\u0600-\u06FF]"))) {
        fiedlTextAlignName.value = TextAlign.right;
        fiedlTextDirectionName.value = TextDirection.rtl;
      } else if (query.contains(RegExp(r"[a-zA-Z]"))) {
        fiedlTextAlignName.value = TextAlign.left;
        fiedlTextDirectionName.value = TextDirection.ltr;
      }
    } else {
      fiedlTextAlignName.value = TextAlign.right;
      fiedlTextDirectionName.value = TextDirection.rtl;
    }
  }

  void onValueChangedFamitly(String query) {
    if (query.isNotEmpty) {
      if (query.contains(RegExp(r"[\u0600-\u06FF]"))) {
        fiedlTextAlignFamily.value = TextAlign.right;
        fiedlTextDirectionFamily.value = TextDirection.rtl;
      } else if (query.contains(RegExp(r"[a-zA-Z]"))) {
        fiedlTextAlignFamily.value = TextAlign.left;
        fiedlTextDirectionFamily.value = TextDirection.ltr;
      }
    } else {
      fiedlTextAlignFamily.value = TextAlign.right;
      fiedlTextDirectionFamily.value = TextDirection.rtl;
    }
  }

  void onValueChangedEmail(String query) {
    if (query.isNotEmpty) {
      if (query.contains(RegExp(r"[\u0600-\u06FF]"))) {
        fiedlTextAlignEmail.value = TextAlign.right;
        fiedlTextDirectionEmail.value = TextDirection.rtl;
      } else if (query.contains(RegExp(r"[a-zA-Z]"))) {
        fiedlTextAlignEmail.value = TextAlign.left;
        fiedlTextDirectionEmail.value = TextDirection.ltr;
      }
    } else {
      fiedlTextAlignEmail.value = TextAlign.right;
      fiedlTextDirectionEmail.value = TextDirection.rtl;
    }
  }

  void onValueChangedPassword(String query) {
    if (query.isNotEmpty) {
      if (query.contains(RegExp(r"[\u0600-\u06FF]"))) {
        fiedlTextAlignPassword.value = TextAlign.right;
        fiedlTextDirectionPassword.value = TextDirection.rtl;
      } else if (query.contains(RegExp(r"[a-zA-Z]"))) {
        fiedlTextAlignPassword.value = TextAlign.left;
        fiedlTextDirectionPassword.value = TextDirection.ltr;
      }
    } else {
      fiedlTextAlignPassword.value = TextAlign.right;
      fiedlTextDirectionPassword.value = TextDirection.rtl;
    }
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

  void listDataFild() {
    listdatafild.value = [
      controllerTextName.value.text,
      controllerTextFamily.value.text,
      controllerTextEmail.value.text,
      controllerTextPassword.value.text,
    ];
  }

  // ignore: strict_top_level_inference
  Future<void> postSignupForm(token) async {
    isLoding.value = true;
    try {
      final response = await DioCilent().postServer("/formSignup", {
        // ignore: invalid_use_of_protected_member
        "formSignup": listdatafild.value,
      }, options: Options(headers: {'Authorization': 'Bearer $token'}));

      if (response.statusCode == 200 || response.statusCode == 201) {
        print("seccess Send form signup :)");
        Get.snackbar(
          "موفق",
          "ثبت نام موفقیت آمیز بود ",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green,
        );
        storage.saveToken(response.data["token"]);
        Get.offAndToNamed(AppRoutes.mainscreen);
      } else if (response.statusCode == 400) {
        Get.snackbar(
          "خطا",
          "شماره یا ایمیل تکراری میباشد ",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
        );
      }
    } catch (err) {
      print("Error = $err");
      Get.snackbar("خطا ", "مشکل در ارسال دیتا ");
    } finally {
      isLoding.value = false;
    }
  }
}
