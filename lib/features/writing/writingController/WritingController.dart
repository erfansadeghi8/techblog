// ignore_for_file: avoid_print

import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_rx/src/rx_workers/rx_workers.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:techblog/core/Storage/storageService.dart';
import 'package:techblog/features/ListArticles/ListArticlesController/ListArticlesController.dart';
import 'package:techblog/features/ListPodcast/ListPodcastController/ListPadcastController.dart';

class WritingController extends GetxController {
  final listarticlescontroller = Get.find<ListarticlesController>();
  final listpadcastcontroller = Get.find<ListpadcastController>();

  var data = {}.obs;
  var dataArticles = [].obs;
  var dataPadcasts = [].obs;
  RxBool islogidng = false.obs;

  void findArticlesNew() {
    islogidng.value = true;
    dataArticles.value = listarticlescontroller.listArticles
        .where((item) => item.idUser == StorageService().getUser()["id"])
        .toList();
  }

  void findPodcastNew() {
    islogidng.value = true;
    dataPadcasts.value = listpadcastcontroller.padcastList
        .where((item) => item.userId == StorageService().getUser()["id"])
        .toList();
  }

  @override
  void onInit() {
    super.onInit();
    data.value = Get.arguments ?? {};
    ever(listpadcastcontroller.padcastList, (_) => findPodcastNew());
    ever(listarticlescontroller.listArticles, (_) => findArticlesNew());
    findPodcastNew();
    findArticlesNew();
    print(dataPadcasts);
  }

  @override
  void onClose() {
    super.onClose();
    islogidng.value = false;
  }

  Future<void> refreshWritingArticleNewPage() async {
    await listarticlescontroller.refreshData();
    findArticlesNew();
  }

  Future<void> refreshWritingPodcastsNewPage() async {
    await listpadcastcontroller.refreshListPodcastData();
    findPodcastNew();
  }
}
