// ignore_for_file: avoid_print

import 'package:get/state_manager.dart';
import 'package:techblog/core/network/Dio_cilent.dart';
import 'package:techblog/model/model.dart';

class PostLinkListController extends GetxController {
  RxList<ItemImageListModal> itemImageListModal = <ItemImageListModal>[].obs;

  @override
  void onInit() {
    super.onInit();
    ListItemPost();
  }

  // ignore: non_constant_identifier_names
  Future<void> ListItemPost() async {
    try {
      itemImageListModal.clear();
      final response = await DioCilent().getServer("/itemListImage");
      if (response.data != null && response.statusCode == 200) {
        print("Home => postLinkList Loaded Successfully");
        final data = response.data;
        if (data is List) {
          for (var element in data) {
            itemImageListModal.add(ItemImageListModal.formJson(element));
          }
        }
      }
    } catch (e) {
      print("Error loading Home Items category: $e");
    }
  }
}
