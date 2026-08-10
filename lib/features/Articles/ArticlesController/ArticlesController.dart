import 'package:flutter/material.dart';
import 'package:techblog/core/Storage/storageService.dart';
import 'package:techblog/core/network/Dio_cilent.dart';
import 'package:get/get.dart';
import 'package:techblog/model/model.dart';

class Articlescontroller extends GetxController {
  RxList<listItemArticlesModal> listItemArticles =
      <listItemArticlesModal>[].obs;

  RxList listCategory = [].obs;
  RxBool iconDeleted = false.obs;
  var storage = StorageService();

  // ignore: strict_top_level_inference

  @override
  void onInit() {
    super.onInit();
    getItemListArticles();
  }

  Future<void> getItemListArticles() async {
    try {
      listItemArticles.clear();
      final response = await DioCilent().getServer("/listItemArticles");
      if (response.data != null && response.statusCode == 200) {
        print("Page Articles loaded successfully");
        final data = response.data;
        if (data is List) {
          for (var element in data) {
            // ignore: invalid_use_of_protected_member
            listItemArticles.value.add(listItemArticlesModal.formJson(element));
          }
        }
      }
    } catch (err) {
      print("Error loading Home Items Articles :$err");
    }
  }

  // ignore: strict_top_level_inference, unused_local_variable
  Future<void> getCategoryArticles(postId) async {
    listCategory.clear();
    try {
      final response = await DioCilent().postServer("/listcategoryArticles", {
        "listcategoryarticle": postId,
      });
      if (response.statusCode == 200) {
        print("success is post id article categiry");
        // ignore: unused_local_variable
        final data = response.data["list"];
        for (var a in data) {
          listCategory.add(a);
        }
      }
    } catch (e) {
      // ignore: avoid_print
      print("---------Error-----------");
      // ignore: avoid_print
      print(e);
    }
  }

  void iconDeletedfFun() {
    if (storage.isLoggedIn()) {
      iconDeleted.value = !iconDeleted.value;
    } else {
      Get.snackbar(
        "خطا",
        "برای حذف مقاله باید وارد حساب کاربری خود شوید",
        backgroundColor: Colors.redAccent,
        snackPosition: SnackPosition.TOP,
      );
    }
  }

  // ignore: strict_top_level_inference
  Future<void> deleteArticles(postId, userid) async {
    try {
      if (userid != storage.getUser()["id"]) {
        Get.snackbar(
          "خطا",
          "شما مجاز به حذف این مقاله نیستید",
          snackPosition: SnackPosition.BOTTOM,
          colorText: Colors.white,
          snackStyle: SnackStyle.FLOATING,
          backgroundColor: const Color.fromARGB(255, 250, 234, 10),
        );
        return;
      } else {
        final response = await DioCilent().postServer("/deleteArticles", {
          "deleteArticles": postId,
        });

        if (response.statusCode == 200) {
          // ignore: avoid_print
          print("success is delete article");
          Get.back();

          Get.back();

          Get.snackbar(
            "موفق",
            "مقاله با موفقیت حذف شد",
            snackStyle: SnackStyle.FLOATING,
            backgroundColor: Colors.green,
          );
        }
      }
      // ignore: unused_local_variable
    } catch (e) {
      print("---------Error-----------");
      print(e);
    }
  }
}
