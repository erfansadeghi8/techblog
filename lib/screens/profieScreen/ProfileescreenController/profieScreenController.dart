// ignore_for_file: avoid_print

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:techblog/core/network/Dio_cilent.dart';
import 'package:techblog/core/Storage/storageService.dart';
import 'package:techblog/model/model.dart';

class Profiescreencontroller extends GetxController {
  final storageGet = StorageService();
  RxList<profaileTokenLoginModal> listUser = <profaileTokenLoginModal>[].obs;

  // var tokenform = Storageservice().getToken();

  Future<void> getTokenProfile() async {
    try {
      listUser.value = [];
      // ignore: unused_local_variable
      final response = await DioCilent().postServer(
        "/tokenprofile",
        {},
        options: Options(
          headers: {'Authorization': 'Bearer ${StorageService().getToken()}'},
        ),
      );
      print("ok");
      if (response.statusCode == 200 || response.statusCode == 201) {
        print("Post Token in to server Success ");

        // ignore: unused_local_variable
        final data = response.data["token"];

        print("data = $data");
        listUser.value = [profaileTokenLoginModal.formJson(data)];
        // ignore: invalid_use_of_protected_member
        StorageService().saveUser(data);
      }
      // if (response.statusCode == 400) {
      //   Get.snackbar("خطا", response.data["message"], borderColor: Colors.red);
      //   print("error 400");
      // }
      if (response.statusCode == 401) {
        Get.snackbar("خطا", response.data["message"], borderColor: Colors.red);
        print("error 401");
      }
    } catch (e) {
      print("Error loading Home Items Articles :$e");
    }
  }

  @override
  void onInit() {
    super.onInit();
    getTokenProfile();
    print("ok init ");
  }

  // @override
  @override
  void dispose() {
    super.dispose();
    FocusManager.instance.primaryFocus?.unfocus();
  }
}
