// ignore_for_file: avoid_print, unused_field

import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:techblog/core/network/Dio_cilent.dart';

class Searchscreencontroller extends GetxController {
  final formSearchScreen = GlobalKey<FormState>();

  final TextEditingController controlerSearchScreenText =
      TextEditingController();

  Timer? _timerSearch;

  final Rx<TextAlign> searchAlign = TextAlign.right.obs;
  final Rx<TextDirection> searchtextDirection = TextDirection.rtl.obs;

  var searchdata = <Map<String, dynamic>>[].obs;
  @override
  void onClose() {
    _timerSearch?.cancel();
    controlerSearchScreenText.dispose();
    super.onClose();
  }

  void onSearchChanged(String query) {
    if (_timerSearch?.isActive ?? false) _timerSearch!.cancel();
    if (query.isNotEmpty) {
      if (query.codeUnitAt(0) > 128) {
        searchAlign.value = TextAlign.right;
        searchtextDirection.value = TextDirection.rtl;
      } else {
        searchAlign.value = TextAlign.left;
        searchtextDirection.value = TextDirection.ltr;
      }
    } else {
      searchAlign.value = TextAlign.right;
      searchtextDirection.value = TextDirection.rtl;
    }
    _timerSearch = Timer(const Duration(seconds: 1), () {
      sumitSearch();
    });
  }

  Future<void> sumitSearch() async {
    try {
      final response = await DioCilent().postServer("/searchScreenText", {
        "searchText": controlerSearchScreenText.text,
      });

      if (response.statusCode == 200 || response.statusCode == 201) {
        print("جستجو موفقیت آمیز بود");
        if (response.data['success'] == true) {
          searchdata.clear();
          List<dynamic> data = response.data['data'];
          searchdata.addAll(List<Map<String, dynamic>>.from(data));
        }
      } else {
        print("خطا در ارتباط با سرور: ${response.statusCode}");
      }
    } catch (e) {
      print("Error Searching For server: $e");
    }
  }
}
