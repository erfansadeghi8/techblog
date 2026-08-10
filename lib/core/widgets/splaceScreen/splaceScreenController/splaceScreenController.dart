// ignore_for_file: avoid_print

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:techblog/core/Storage/storageService.dart';
import 'package:techblog/core/network/Dio_cilent.dart';
import 'package:techblog/core/router/app_routes.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    goToMainScreen();
  }

  void goToMainScreen() {
    checkingTheValidatyOfToken();
    Future.delayed(Duration(seconds: 4), () {
      Get.offNamed(AppRoutes.mainscreen);
    });
  }

  Future<void> checkingTheValidatyOfToken() async {
    try {
      // ignore: unused_local_variable
      final response = await DioCilent().postServer(
        "/checkistruetoken",
        {},
        options: Options(
          headers: {'Authorization': 'Bearer ${StorageService().getToken()}'},
        ),
      );
      print("ok to ckecking token");
      print("token => ${StorageService().getToken()}");
      if (response.statusCode == 200) {
        print("login is a true");
        Get.snackbar(
          "موفق",
          "اطلاعات دریافت شد",
          backgroundColor: Colors.greenAccent.shade700,
          snackPosition: SnackPosition.TOP,
        );
      }
      if (response.statusCode == 401) {
        print("this token is a varyfi");
        StorageService().logout();
      }
    } catch (error) {
      print("problem is to the post is a information");
      Get.snackbar(
        "خطا",
        "خطا در دریافت توکن ",
        backgroundColor: Colors.red,
        snackPosition: SnackPosition.TOP,
      );
    }
  }
}
