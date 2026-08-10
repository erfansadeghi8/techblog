// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:file_picker/file_picker.dart';
import 'package:techblog/core/network/Dio_cilent.dart';
import 'package:techblog/core/Storage/storageService.dart';
import 'package:techblog/model/model.dart';

class WritingArticlesPageController extends GetxController {
  Rxn<PlatformFile> selectedImage = Rxn<PlatformFile>();
  RxString articleTitle = "اینجا عنوان مقاله قرار میگیرد ".obs;
  RxString articlesDescriptionOne = """اینجا متن اول مقاله قرار میگیرد """.obs;
  RxList<ListCategorysucsesModal> listcategort =
      <ListCategorysucsesModal>[].obs;
  RxList<ListCategorysucsesModal> listcategortSelect =
      <ListCategorysucsesModal>[].obs;

  TextEditingController editArticlesTitle = TextEditingController();
  final formkeytypeArticles = GlobalKey<FormState>();
  RxnString selectedTypeArticles = RxnString();
  // ignore: non_constant_identifier_names
  List<ListArticlesModal> listNewArticles = [];
  final storageUser = StorageService().getUser();
  String imagePath = "assets/images/add-to-writings-articles.jpg";

  Future<void> addImage() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
    );
    if (result != null) {
      // ignore: unused_local_variable
      selectedImage.value = result.files.first;
    }
  }

  void newListArticles() {
    if (selectedImage.value != null && selectedImage.value!.path!.isNotEmpty) {
      imagePath = selectedImage.value!.path!;
    }
    listNewArticles.add(
      ListArticlesModal.formJson({
        "imageArticles": imagePath,
        "titleArticles": articleTitle.value,
        // ignore: prefer_interpolation_to_compose_strings
        "userNameArticles": storageUser["name"] + " " + storageUser["family"],
        "visitArticles": 0,
        "articleType": selectedTypeArticles.value,
        "imageUserArticle": storageUser["urlImageProfile"],
        "articleDescriptionOne": articlesDescriptionOne.value,
        "idUser": storageUser["id"],
      }),
    );
  }

  Future<void> getCategory() async {
    try {
      listcategort.clear();
      final response = await DioCilent().getServer("/getCategory");
      if (response.statusCode == 200) {
        print("get Category success");
        final data = response.data["data"];
        for (var i in data) {
          listcategort.add(ListCategorysucsesModal.formJson(i));
        }
      }
    } catch (e) {
      print("Error not connect in the server to get Category => $e");
      Get.snackbar(
        "خطا",
        "خطا در اتصال به سرورو",
        backgroundColor: const Color.fromARGB(255, 247, 164, 12),
        snackPosition: SnackPosition.TOP,
      );
    }
  }

  Future<void> postListArticlesNew() async {
    listNewArticles.clear();
    newListArticles();
    try {
      final response = await DioCilent().postServer("/postarticlesnew", {
        "listNewArticles": listNewArticles.toList(),
        // ignore: invalid_use_of_protected_member
        "listNewCategory": listcategortSelect.value
            .map((e) => e.toJsonlist())
            .toList(),
      });
      if (response.statusCode == 200 || response.statusCode == 201) {
        print("connect is a server ");
        Get.back();
        Get.snackbar(
          "موفق",
          response.data['message'],
          backgroundColor: Colors.lightGreenAccent,
          snackPosition: SnackPosition.TOP,
        );
      } else if (response.statusCode == 400) {
        Get.snackbar(
          "خطا",
          response.data['message'],
          backgroundColor: const Color.fromARGB(255, 156, 3, 3),
          snackPosition: SnackPosition.TOP,
        );
      } else if (response.statusCode == 404) {
        Get.snackbar(
          "خطا",
          response.data['message'],
          backgroundColor: const Color.fromARGB(255, 247, 164, 12),
          snackPosition: SnackPosition.TOP,
        );
      }
    } catch (e, stackTrace) {
      print(e);
      print(stackTrace);
      Get.snackbar(
        "خطا",
        "خطا در اتصال به سرورو",
        backgroundColor: const Color.fromARGB(255, 247, 164, 12),
        snackPosition: SnackPosition.TOP,
      );
    }
  }

  @override
  void onInit() {
    super.onInit();
    getCategory();
  }
}
