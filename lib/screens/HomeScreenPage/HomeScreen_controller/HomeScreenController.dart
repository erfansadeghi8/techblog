// ignore_for_file: avoid_print, file_names
import 'package:get/get.dart';
import 'package:techblog/core/network/Dio_cilent.dart';
import 'package:techblog/features/ListPodcast/ListPodcastController/ListPadcastController.dart';
import 'package:techblog/features/PostLinkList/PostLinkListController/PostLinkListController.dart';
import 'package:techblog/model/model.dart';

// ignore: unused_field
class Homescreencontroller extends GetxController {
  RxList<PostsImageModal> listPostsHomeScreen = <PostsImageModal>[].obs;
  RxList<CategoryModalHome> categoryItemHome = <CategoryModalHome>[].obs;
  var postlinlistkcontroller = Get.put(PostLinkListController());
  var listpadcastcontroller = Get.put(ListpadcastController());

  @override
  onInit() {
    super.onInit();
    getItemPoster();
    getItemCategory();
  }

  Future<void> getItemPoster() async {
    try {
      listPostsHomeScreen.clear();

      final response = await DioCilent().getServer("/posts");

      if (response.statusCode == 200 && response.data != null) {
        print("Home => poster loaded successfully");
        final data = response.data;
        if (data is List) {
          for (var element in data) {
            listPostsHomeScreen.add(PostsImageModal.formJson(element));
          }
        }
      }
    } catch (e) {
      print("Error loading Home Items poster : $e");
    }
  }

  Future<void> getItemCategory() async {
    try {
      categoryItemHome.clear();
      final respones = await DioCilent().getServer("/category");
      if (respones.statusCode == 200 && respones.data != null) {
        print("Home => category loaded successfully");
        final data = respones.data;
        if (data is List) {
          for (var element in data) {
            categoryItemHome.add(CategoryModalHome.formJson(element));
          }
        }
      }
    } catch (e) {
      print("Error loading Home Items category: $e");
    }
  }

  Future<void> refreshData() async {
    await getItemPoster();
    await getItemCategory();
    await postlinlistkcontroller.ListItemPost();
    await listpadcastcontroller.GetListPadcasts();
  }

  // ignore: non_constant_identifier_names
}
