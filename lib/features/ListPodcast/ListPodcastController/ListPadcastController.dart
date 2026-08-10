// ignore_for_file: avoid_print, file_names
import 'package:get/get.dart';
import 'package:techblog/core/network/Dio_cilent.dart';
import 'package:techblog/model/model.dart';

class ListpadcastController extends GetxController {
  RxList<padcastListModel> padcastList = <padcastListModel>[].obs;

  // ignore: non_constant_identifier_names
  Future<void> GetListPadcasts() async {
    try {
      padcastList.clear();
      // ignore: unused_local_variable
      final response = await DioCilent().getServer("/padcastsList");
      if (response.data != null && response.statusCode == 200) {
        // ignore: unused_local_variable
        print("Home Item padcastList Loaded Successfully");
        final data = response.data;
        for (var element in data) {
          padcastList.add(padcastListModel.formJson(element));
        }
      }
    } catch (e) {
      print("Error loading Home Items category: $e");
    }
  }

  @override
  onInit() {
    super.onInit();
    GetListPadcasts();
  }

  Future<void> refreshListPodcastData() async {
    await GetListPadcasts();
  }
}
