// ignore_for_file: file_names
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:techblog/features/ListArticles/ListArticlesController/ListArticlesController.dart';
import 'package:techblog/features/ListPodcast/ListPodcastController/ListPadcastController.dart';
import 'package:techblog/features/writing/widget/BottomNavigationBarWidget.dart';
import 'package:techblog/features/writing/widget/HeaderWritingPage.dart';
import 'package:techblog/features/writing/widget/ListNewArticlesPage.dart';
import 'package:techblog/features/writing/widget/ListNewPodcastsPage.dart';
import 'package:techblog/features/writing/widget/NotFindList.dart';
import 'package:techblog/features/writing/writingController/WritingController.dart';

// ignore: camel_case_types, must_be_immutable
class WritingPage extends StatelessWidget {
  WritingPage({super.key});
  final WritingController controller = Get.find();
  final listpadcastcontroller = Get.find<ListpadcastController>();
  final listarticlescontroller = Get.find<ListarticlesController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        // mainAxisAlignment: MainAxisAlignment.start,
        children: [
          HeaderWritingPage(), //header page
          Obx(() {
            if (!controller.islogidng.value) {
              return const Expanded(
                child: Center(child: CircularProgressIndicator()),
              );
            }
            if (controller.data["type"] == "Articles") {
              // ignore: invalid_use_of_protected_member
              if (controller.dataArticles.isEmpty) {
                return NotFindList();
              }
              return Expanded(child: ListNewArticlesPage());
            }
            if (controller.data["type"] == "Padcasts") {
              if (controller.dataPadcasts.isEmpty) {
                return NotFindList();
              }
              return Expanded(child: ListNewPodcastsPage());
            }
            return NotFindList();
          }),
        ],
      ),
      bottomNavigationBar: BottomNavigationBarWidget(),
    );
  }
}
