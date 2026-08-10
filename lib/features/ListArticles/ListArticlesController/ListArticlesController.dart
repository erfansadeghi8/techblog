// ignore_for_file: avoid_print

import 'package:get/get.dart';
import 'package:techblog/core/network/Dio_cilent.dart';
import 'package:techblog/model/model.dart';

class ListarticlesController extends GetxController {
  RxList<ListArticlesModal> listArticles = <ListArticlesModal>[].obs;

  @override
  void onInit() {
    super.onInit();
    GetArticles();
  }

  // ignore: non_constant_identifier_names
  Future<void> GetArticles() async {
    try {
      listArticles.clear();

      // ignore: unused_local_variable
      final response = await DioCilent().getServer("/Articles");

      if (response.data != null && response.statusCode == 200) {
        print("Home Items Articles loaded successfully");
        // ignore: unused_local_variable
        final data = response.data;
        if (data is List) {
          // ignore: unused_local_variable
          for (var elemnt in data) {
            listArticles.add(ListArticlesModal.formJson(elemnt));
          }
        }
      }
    } catch (e) {
      print("Error loading Home Items Articles :$e");
    }
  }

  Future<void> refreshData() async {
    await GetArticles();
  }
}
