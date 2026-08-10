// ignore_for_file: avoid_print, unused_field, unused_element

import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:techblog/core/Storage/storageService.dart';
import 'package:techblog/core/network/Dio_cilent.dart';
import 'package:techblog/core/network/url.dart';
import 'package:techblog/model/model.dart';

class Padcastpagecontroller extends GetxController
    with GetTickerProviderStateMixin {
  RxList<PlayListPadcastModal> playlistpadcast = <PlayListPadcastModal>[].obs;
  RxList<PlayListPadcastModal> currentPlaylist = <PlayListPadcastModal>[].obs;
  var storage = StorageService();

  var isPlaying = false.obs;
  var currentPosition = Duration.zero.obs;
  var totalPosition = Duration.zero.obs;
  var currentIndex = Rxn<int>();
  var currentsAudio = RxnString();

  late AnimationController container;
  bool siRotated = false;

  final AudioPlayer audiPlayer = AudioPlayer();

  void _initPlayer() {
    audiPlayer.onPositionChanged.listen((pos) {
      currentPosition.value = pos;
    });

    audiPlayer.onDurationChanged.listen((dur) {
      totalPosition.value = dur;
    });
  }

  List<PlayListPadcastModal> getListPalyer(int postid) {
    return playlistpadcast.where((item) => item.idPadcast == postid).toList();
  }

  // ignore: strict_top_level_inference
  onItemTop(String audiopath, int index) async {
    await audiPlayer.stop();
    await playAudio(audiopath);
    currentIndex.value = index;
    currentsAudio.value = audiopath;
    isPlaying.value = true;
  }

  // ignore: non_constant_identifier_names
  void NextPadcast() async {
    if (currentIndex.value == null || currentPlaylist.isEmpty) return;

    if (currentIndex.value! < currentPlaylist.length - 1) {
      currentIndex.value = currentIndex.value! + 1;
    } else {
      currentIndex.value = 0;
    }
    currentsAudio.value = currentPlaylist[currentIndex.value!].padcastFileList;
    await audiPlayer.stop();
    await playAudio(currentsAudio.value!);
    isPlaying.value = true;
  }

  // ignore: non_constant_identifier_names
  void BackPadcast() async {
    if (currentIndex.value == null || currentPlaylist.isEmpty) return;
    if (currentIndex.value! > 0) {
      currentIndex.value = currentIndex.value! - 1;
    }
    currentsAudio.value = currentPlaylist[currentIndex.value!].padcastFileList;
    await audiPlayer.pause();
    await playAudio(currentsAudio.value!);
    isPlaying.value = true;
  }

  void rotateicon() {
    if (siRotated) {
      container.reverse();
    } else {
      container.forward();
    }
    siRotated = !siRotated;
  }

  String formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = d.inHours;
    final minutes = twoDigits(d.inMinutes.remainder(60));
    final seconds = twoDigits(d.inSeconds.remainder(60));

    return hours > 0 ? "$hours:$minutes:$seconds" : '$minutes:$seconds';
  }

  Future<void> playAudio(String? path) async {
    if (path == null || path.trim().isEmpty) return;
    String cleanPath = path.trim();
    // ۱. اگر آدرس نسبی است، آن را تبدیل به لینک کامل سرور می‌کنیم
    if (!cleanPath.startsWith("http://") &&
        !cleanPath.startsWith("https://") &&
        !cleanPath.startsWith("assets/") &&
        !cleanPath.startsWith("/") &&
        !cleanPath.contains(":\\")) {
      cleanPath = cleanPath.startsWith("/")
          ? "${UrlTest().url}/$cleanPath}"
          : "${UrlTest().url}/$cleanPath";
    }

    // ۲. پخش فایل از روی سرور (Network / UrlSource)
    if (cleanPath.startsWith("http://") || cleanPath.startsWith("https://")) {
      await audiPlayer.play(UrlSource(cleanPath));
    }
    // ۳. پخش فایل از روی حافظه محلی گوشی
    else if (File(cleanPath).existsSync()) {
      await audiPlayer.play(DeviceFileSource(cleanPath));
    }
    // ۴. پخش فایل از Assets پروژه
    else {
      // اگر کلمه assets/ در ابتدای مسیر بود آن را پاک می‌کنیم چون AssetSource خودش آن را اضافه می‌کند
      final assetPath = cleanPath.replaceFirst("assets/", "");
      await audiPlayer.play(AssetSource(assetPath));
    }
  }

  // ignore: non_constant_identifier_names
  Future<void> GetPlayListPadcast() async {
    try {
      playlistpadcast.clear();
      // ignore: unused_local_variable
      final response = await DioCilent().getServer("/playListPadcasts");
      if (response.data != null && response.statusCode == 200) {
        print("Item playListPadcastPage Loaded Successfully");
        // ignore: unused_local_variable
        final data = response.data;
        // print(data);
        if (data is List) {
          for (var element in data) {
            playlistpadcast.add(PlayListPadcastModal.formJson(element));
          }
        }
      }
    } catch (e) {
      print("Error loading playListPadcastPage  : $e");
    }
  }

  @override
  void onInit() {
    super.onInit();
    GetPlayListPadcast();
    _initPlayer();
    container = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 500),
    );
    audiPlayer.onPlayerComplete.listen((_) async {
      NextPadcast();
    });
  }

  @override
  void onClose() {
    audiPlayer.stop();
    audiPlayer.dispose();
    container.dispose();
    super.onClose();
  }

  // ignore: strict_top_level_inference
  Future<void> deletePodcast(postId, userId) async {
    try {
      if (userId != storage.getUser()["id"]) {
        Get.snackbar(
          "خطا",
          "شما مجاز به حذف این پادکست نیستید",
          snackPosition: SnackPosition.BOTTOM,
          colorText: Colors.white,
          snackStyle: SnackStyle.FLOATING,
          backgroundColor: Colors.green,
        );
        return;
      } else {
        final response = await DioCilent().postServer("/deletedPodcasts", {
          "idPodcasts": postId,
        });

        if (response.statusCode == 200) {
          print("success is delete podcast");
          Get.back();
          Get.back();

          Get.snackbar(
            "موفق",
            "پادکست با موفقیت حذف شد",
            snackPosition: SnackPosition.BOTTOM,
            colorText: Colors.white,
            snackStyle: SnackStyle.FLOATING,
            backgroundColor: const Color.fromARGB(255, 255, 251, 15),
          );
        }
      }
    } catch (e) {
      print("Error deleting podcast: $e");
    }
  }
}
