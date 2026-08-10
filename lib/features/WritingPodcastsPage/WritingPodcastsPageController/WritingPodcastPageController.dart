import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:file_picker/file_picker.dart';
import 'package:get/route_manager.dart';
import 'package:techblog/core/Storage/storageService.dart';
import 'package:techblog/core/network/Dio_cilent.dart';
import 'package:techblog/model/model.dart';

class WritingPodcastsPageController extends GetxController {
  Rxn<PlatformFile> selectedImage = Rxn<PlatformFile>();
  Rxn<PlatformFile> selectedFilePodcast = Rxn<PlatformFile>();
  RxString podcastTitle = "اینجا عنوان مقاله قرار میگیرد ".obs;
  TextEditingController editPodcastTitle = TextEditingController();
  final TextEditingController namePodcastepisode = TextEditingController();
  RxList<PlayListPadcastModal> playListPodcast = <PlayListPadcastModal>[].obs;
  RxList<padcastListModel> podcatNewList = <padcastListModel>[].obs;
  final storageUser = StorageService().getUser();
  Rx<TextDirection> textdirectionality = TextDirection.rtl.obs;
  Rx<TextAlign> textalign = TextAlign.right.obs;

  RxInt house = 0.obs;
  RxInt minute = 0.obs;
  RxInt secend = 0.obs;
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

  Future<void> addFilePodcasts() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.audio,
    );

    if (result != null) {
      selectedFilePodcast.value = result.files.first;
    }
  }

  // ignore: strict_top_level_inference
  void funTextNameEpisodePodcast(String value) {
    if (value.isNotEmpty) {
      if (value.contains(RegExp(r"[\u0600-\u06FF]"))) {
        textalign.value = TextAlign.right;
        textdirectionality.value = TextDirection.rtl;
      }
    } else if (value.contains(RegExp(r"[a-zA-Z]"))) {
      textalign.value = TextAlign.left;
      textdirectionality.value = TextDirection.ltr;
    } else {
      textalign.value = TextAlign.right;
      textdirectionality.value = TextDirection.rtl;
    }
  }

  String format(int value) => value.toString().padLeft(2, '0');
  void postListPodcastFIle() {
    playListPodcast.add(
      PlayListPadcastModal.formJson({
        "padcastFileList": selectedFilePodcast.value?.path,
        "padcastFileNameList": namePodcastepisode.text,
        "choseTimeListPodcast":
            "${format(house.value)}:${format(minute.value)}:${format(secend.value)}",
      }),
    );
    selectedFilePodcast.value = null;
    namePodcastepisode.clear();
    house.value = 0;
    minute.value = 0;
    secend.value = 0;
  }

  void podcastNew() {
    podcatNewList.add(
      padcastListModel.formJson({
        "namePadcast": editPodcastTitle.text,
        "imageUrlPadcast": selectedImage.value?.path,
        // ignore: prefer_interpolation_to_compose_strings
        "nameUserPadcast": storageUser["name"] + " " + storageUser["family"],
        "imageUrlUserName": storageUser["urlImageProfile"],
        "userId": storageUser["id"],
      }),
    );
  }

  Future<void> postNewPodcasts() async {
    podcastNew();
    try {
      final response = await DioCilent().postServer("/postpodcastnew", {
        // ignore: invalid_use_of_protected_member
        "listPlayPodcast": playListPodcast().map((e) => e.json()).toList(),
        "podcastNew": podcatNewList.map((e) => e.toJson()).toList(),
      });
      if (response.statusCode == 200) {}
    } catch (e) {
      // ignore: avoid_print
      print("error in postNewPodcasts $e");
      Get.snackbar("خطا", "خطا در ارسال پادکست");
    }
  }
}
